import 'package:flutter/material.dart';
import 'package:task5/signin.dart';

import 'package:task5/my_texts.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/images/Group 15.png', fit: .cover),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  SizedBox(height: 134),
                  MyText(
                    title: 'Welcome',
                    size: 42,
                    weight: .bold,
                    color: Color(0xFF4280EF),
                  ),

                  SizedBox(height: 17),
                  MyText(
                    title: 'Lets get started',
                    size: 16,
                    weight: .w600,
                    color: Colors.black,
                  ),

                  SizedBox(height: 170),
                  MyText(
                    title: 'Existing customer / Get started',
                    size: 16,
                    weight: .w600,
                    color: Colors.black,
                  ),

                  SizedBox(height: 20),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (BuildContext context) {
                            return SigninPage();
                          },
                        ),
                      );
                    },
                    child: Container(
                      alignment: .center,
                      width: .infinity,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: .rectangle,
                        borderRadius: .circular(8),
                        color: Color(0xFF4280EF),
                      ),
                      child: MyText(
                        title: 'Sign in',
                        size: 16,
                        weight: .w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: .w600,
                        fontFamily: 'PlusJakartaSans',
                      ),
                      children: [
                        TextSpan(
                          text: 'New customer? ',
                          style: TextStyle(color: Colors.black),
                        ),
                        TextSpan(
                          text: 'Create new account',
                          style: TextStyle(color: Color(0xFF4280EF)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
