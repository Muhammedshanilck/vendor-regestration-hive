import 'package:flutter/material.dart';
import 'package:restvendorapp/models/vendor_model.dart';
import 'package:restvendorapp/services/vendor_service.dart';
import 'package:restvendorapp/session/session_manager.dart';
import 'package:restvendorapp/loginpage.dart';
import 'package:restvendorapp/Homepage.dart';
import 'package:restvendorapp/cart_screen.dart';

class ProfileScreen
    extends
        StatefulWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  State<
    ProfileScreen
  >
  createState() => _ProfileScreenState();
}

class _ProfileScreenState
    extends
        State<
          ProfileScreen
        > {
  int _currentIndex = 2;
  VendorModel? _vendor;
  bool _isLoading = true;
  bool _isEditing = false;

  final _formKey =
      GlobalKey<
        FormState
      >();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadVendorData();
  }

  Future<
    void
  >
  _loadVendorData() async {
    setState(
      () {
        _isLoading = true;
      },
    );

    try {
      final userId = await SessionManager.getLoggedInUserId();
      if (userId !=
          null) {
        final vendor = VendorService.getVendorByKey(
          int.parse(
            userId,
          ),
        );
        if (vendor !=
            null) {
          setState(
            () {
              _vendor = vendor;
              _firstNameController.text =
                  vendor.firstName ??
                  '';
              _lastNameController.text =
                  vendor.lastName ??
                  '';
              _emailController.text =
                  vendor.email ??
                  '';
              _mobileController.text =
                  vendor.mobile ??
                  '';
              _usernameController.text =
                  vendor.username ??
                  '';
            },
          );
        }
      }
    } catch (
      e
    ) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          SnackBar(
            content: Text(
              'Error loading profile: $e',
            ),
          ),
        );
      }
    } finally {
      setState(
        () {
          _isLoading = false;
        },
      );
    }
  }

  Future<
    void
  >
  _saveProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_vendor ==
        null)
      return;

    try {
      _vendor!.firstName = _firstNameController.text.trim();
      _vendor!.lastName = _lastNameController.text.trim();
      _vendor!.email = _emailController.text.trim();
      _vendor!.mobile = _mobileController.text.trim();
      _vendor!.username = _usernameController.text.trim();

      await VendorService.updateVendor(
        _vendor!.key
            as int,
        _vendor!,
      );

      setState(
        () {
          _isEditing = false;
        },
      );

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          const SnackBar(
            content: Text(
              'Profile updated successfully',
            ),
          ),
        );
      }
    } catch (
      e
    ) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          SnackBar(
            content: Text(
              'Error updating profile: $e',
            ),
          ),
        );
      }
    }
  }

  Future<
    void
  >
  _logout() async {
    final confirm =
        await showDialog<
          bool
        >(
          context: context,
          builder:
              (
                context,
              ) => AlertDialog(
                surfaceTintColor: Color(
                  0xff013783,
                ),
                title: const Text(
                  'Logout',
                ),
                content: const Text(
                  'Are you sure you want to logout?',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(
                      context,
                      false,
                    ),
                    child: const Text(
                      'Cancel',
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(
                      context,
                      true,
                    ),
                    child: const Text(
                      'Logout',
                    ),
                  ),
                ],
              ),
        );

    if (confirm ==
        true) {
      await SessionManager.clearSession();
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder:
                (
                  context,
                ) => const LoginPage(),
          ),
          (
            route,
          ) => false,
        );
      }
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Color(
          0xff013783,
        ),
        title: const Text(
          'Profile',
        ),
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(
                Icons.edit_square,
              ),
              onPressed: () {
                setState(
                  () {
                    _isEditing = true;
                  },
                );
              },
            )
          else
            IconButton(
              icon: const Icon(
                Icons.check,
              ),
              onPressed: _saveProfile,
            ),
          if (_isEditing)
            IconButton(
              icon: const Icon(
                Icons.close,
              ),
              onPressed: () {
                setState(
                  () {
                    _isEditing = false;
                    _loadVendorData();
                  },
                );
              },
            ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : _vendor ==
                null
          ? const Center(
              child: Text(
                'No profile data found',
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(
                16,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      child: Icon(
                        Icons.person,
                        size: 50,
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    _customTextFeild(
                      controller: _firstNameController,
                      label: 'First Name',
                      enabled: _isEditing,
                      validator:
                          (
                            value,
                          ) {
                            if (value ==
                                    null ||
                                value.isEmpty) {
                              return 'Please enter first name';
                            }
                            return null;
                          },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    _customTextFeild(
                      controller: _lastNameController,
                      label: 'Last Name',
                      enabled: _isEditing,
                      validator:
                          (
                            value,
                          ) {
                            if (value ==
                                    null ||
                                value.isEmpty) {
                              return 'Please enter last name';
                            }
                            return null;
                          },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    _customTextFeild(
                      controller: _usernameController,
                      label: 'Username',
                      enabled: _isEditing,
                      validator:
                          (
                            value,
                          ) {
                            if (value ==
                                    null ||
                                value.isEmpty) {
                              return 'Please enter username';
                            }
                            return null;
                          },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    _customTextFeild(
                      controller: _emailController,
                      label: 'Email',
                      enabled: _isEditing,
                      keyboardType: TextInputType.emailAddress,
                      validator:
                          (
                            value,
                          ) {
                            if (value ==
                                    null ||
                                value.isEmpty) {
                              return 'Please enter email';
                            }
                            if (!value.endsWith(
                              '@gmail.com',
                            )) {
                              return 'Enter a valid email address';
                            }
                            return null;
                          },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    _customTextFeild(
                      controller: _mobileController,
                      label: 'Mobile Number',
                      enabled: _isEditing,
                      keyboardType: TextInputType.phone,
                      validator:
                          (
                            value,
                          ) {
                            if (value ==
                                    null ||
                                value.isEmpty) {
                              return 'Please enter mobile number';
                            }
                            if (value.length !=
                                10) {
                              return 'Mobile number should be exact 10 digits';
                            }
                            return null;
                          },
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    ElevatedButton.icon(
                      onPressed: _logout,
                      icon: const Icon(
                        Icons.logout,
                      ),
                      label: const Text(
                        'Logout',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(
                          0xff013783,
                        ),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap:
            (
              index,
            ) {
              setState(
                () {
                  _currentIndex = index;
                },
              );
              if (index ==
                  0) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) => const Homepage(),
                  ),
                );
              } else if (index ==
                  1) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) => const CartScreen(),
                  ),
                );
              }
            },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_cart,
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _customTextFeild({
    required TextEditingController controller,
    required String label,
    required bool enabled,
    TextInputType? keyboardType,
    String? Function(
      String?,
    )?
    validator,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            20,
          ),
        ),
        filled: !enabled,
        fillColor: enabled
            ? null
            : Colors.grey[200],
      ),
    );
  }
}
