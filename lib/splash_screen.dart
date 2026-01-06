import 'dart:async';
import 'package:flutter/material.dart';
import 'package:restvendorapp/loginpage.dart';
import 'package:restvendorapp/Homepage.dart';
import 'package:restvendorapp/session/session_manager.dart';

class SplashScreen
    extends
        StatefulWidget {
  const SplashScreen({
    super.key,
  });

  @override
  State<
    SplashScreen
  >
  createState() => _SplashScreenState();
}

class _SplashScreenState
    extends
        State<
          SplashScreen
        > {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<
    void
  >
  _start() async {
    // Wait a short time to show the splash
    await Future.delayed(
      const Duration(
        milliseconds: 3000,
      ),
    );

    // Check if user is logged in and navigate accordingly
    final loggedIn = await SessionManager.isLoggedIn();

    if (!mounted) return;

    if (loggedIn) {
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
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (
                context,
              ) => const LoginPage(),
        ),
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: SizedBox(
        child: Center(
          child: Image.asset(
            'assets/images/vendorapplogo.png',
          ),
        ),
      ),
    );
  }
}
