import 'package:flutter/material.dart';
import 'package:restvendorapp/loginpage.dart';
import 'package:restvendorapp/models/vendor_model.dart';
import 'package:restvendorapp/services/vendor_service.dart';

class Registration
    extends
        StatefulWidget {
  const Registration({
    super.key,
  });

  @override
  State<
    Registration
  >
  createState() => _RegistrationState();
}

class _RegistrationState
    extends
        State<
          Registration
        > {
  final _formKey =
      GlobalKey<
        FormState
      >();
  final TextEditingController fnameController = TextEditingController();
  final TextEditingController lnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(
            16.0,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 130,
                    width: 130,
                    child: Image.asset(
                      "assets/images/vendorapplogo.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  Center(
                    child: Text(
                      textAlign: TextAlign.center,
                      'Hey there 👋\nStart Selling With Us',
                      style: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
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
                    controller: fnameController,
                    decoration: InputDecoration(
                      labelText: 'Enter First Name',
                      labelStyle: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextFormField(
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
                    controller: lnameController,
                    decoration: InputDecoration(
                      labelText: 'Enter Last Name',
                      labelStyle: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextFormField(
                    validator:
                        (
                          value,
                        ) {
                          if (value ==
                                  null ||
                              value.isEmpty) {
                            return 'Please enter email id';
                          } else if (!value.endsWith(
                            '@gmail.com',
                          )) {
                            return 'Enter a valid email address';
                          }

                          return null;
                        },
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Enter Email Id',
                      labelStyle: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextFormField(
                    validator:
                        (
                          value,
                        ) {
                          if (value ==
                                  null ||
                              value.isEmpty) {
                            return 'Please enter mobile number';
                          } else if (value.length !=
                              10) {
                            return 'Mobile number shoulld be exact 10 digits';
                          }

                          return null;
                        },
                    controller: mobileController,
                    decoration: InputDecoration(
                      labelText: 'Enter Mobile Number',
                      labelStyle: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextFormField(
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
                    controller: usernameController,
                    decoration: InputDecoration(
                      labelText: 'Enter Username',
                      labelStyle: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextFormField(
                    validator:
                        (
                          value,
                        ) {
                          if (value ==
                                  null ||
                              value.isEmpty) {
                            return 'Please enter password';
                          } else if (value.length <
                              8) {
                            return 'Password must be at least 8 characters';
                          } else if (!RegExp(
                            r'^(?=.*[!@#\$%^&*(),.?":{}|<>]).{8,}$',
                          ).hasMatch(
                            value,
                          )) {
                            return 'Password must include at least one special character';
                          }
                          return null;
                        },
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: 'Create a password',
                      labelStyle: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextFormField(
                    validator:
                        (
                          value,
                        ) {
                          if (value ==
                                  null ||
                              value.isEmpty) {
                            return 'Please enter confirm password';
                          } else if (value !=
                              passwordController.text) {
                            return 'Password is not the same';
                          }
                          return null;
                        },
                    controller: confirmpasswordController,
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      labelStyle: TextStyle(
                        color: Color(
                          0xff013783,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Color(
                        0xff013783,
                      ),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final vendor = VendorModel(
                          firstName: fnameController.text.trim(),
                          lastName: lnameController.text.trim(),
                          email: emailController.text.trim(),
                          mobile: mobileController.text.trim(),
                          password: passwordController.text.trim(),
                          username: usernameController.text.trim(),
                        );
                        await VendorService.addVendor(
                          vendor,
                        );
                        if (!mounted) return;
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Account created successfully',
                            ),
                          ),
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (
                                  context,
                                ) => LoginPage(),
                          ),
                        );
                      }
                    },
                    child: Text(
                      'Submit',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
