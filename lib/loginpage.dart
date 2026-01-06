import 'package:flutter/material.dart';
import 'package:restvendorapp/Homepage.dart';
import 'package:restvendorapp/registration.dart';
import 'package:restvendorapp/services/vendor_service.dart';
import 'package:restvendorapp/session/session_manager.dart';

class LoginPage
    extends
        StatefulWidget {
  const LoginPage({
    super.key,
  });

  @override
  State<
    LoginPage
  >
  createState() => _LoginPageState();
}

class _LoginPageState
    extends
        State<
          LoginPage
        > {
  final _formKey =
      GlobalKey<
        FormState
      >();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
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
                    'Welcome Back! \nPlease login to continue',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Color(
                        0xff013783,
                      ),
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
                          return 'Please enter email id';
                        }
                        return null;
                      },
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: 'Email ',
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
                        }
                        return null;
                      },
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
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
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Color(
                      0xff013783,
                    ),
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      try {
                        final vendor = VendorService.getVendorByEmail(
                          emailController.text.trim(),
                        );

                        if (vendor !=
                                null &&
                            vendor.password ==
                                passwordController.text.trim()) {
                          final saved = await SessionManager.saveLoginSession(
                            useremail: vendor.email!,
                            userId: vendor.key.toString(),
                          );

                          if (!mounted) return;

                          if (!saved) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Could not create session, try again',
                                ),
                              ),
                            );
                            return;
                          }

                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Login successful!',
                              ),
                            ),
                          );

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (
                                    context,
                                  ) => const Homepage(),
                            ),
                          );
                        } else {
                          if (!mounted) return;

                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Invalid email or password',
                              ),
                            ),
                          );
                        }
                      } catch (
                        e
                      ) {
                        if (!mounted) return;

                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Error during login: $e',
                            ),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (
                              context,
                            ) => Registration(),
                      ),
                    );
                  },
                  child: Text(
                    'Are you new? Register here',
                    style: TextStyle(
                      color: Color(
                        0xff013783,
                      ),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
