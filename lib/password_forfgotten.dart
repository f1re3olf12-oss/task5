import 'package:flutter/material.dart';

import 'package:task5/entercode.dart';

class ForgotPassword extends StatefulWidget {
  const new({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back_ios_new, size: 14),
        ),
        title: Text(
          'Back',
          style: TextStyle(
            fontSize: 14,
            fontWeight: .w600,
            fontFamily: 'PlusJakartaSans',
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 100),
              Text(
                'Forgot\npassword?',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: .bold,
                  color: Color(0xFF4280EF),
                  fontFamily: 'PlusJakartaSans',
                ),
              ),
              SizedBox(height: 15),
              Text(
                'Enter your email for the verification process,we will send code to your email',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: .w600,
                  color: Colors.black,
                  fontFamily: 'PlusJakartaSans',
                ),
              ),
              Form(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    return null;
                  },
                  textInputAction: .go,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(123, 158, 158, 158),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(123, 158, 158, 158),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(123, 158, 158, 158),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    fillColor: Colors.grey,
                    label: Text('Email'),
                    hintText: 'Enter your Email',
                  ),
                ),
              ),
              SizedBox(height: 75),
              InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return EnterCode();
                    },
                  ),
                ),
                child: Container(
                  padding: .symmetric(vertical: 15),
                  alignment: .center,
                  width: .infinity,
                  decoration: BoxDecoration(
                    shape: .rectangle,
                    borderRadius: .circular(8),
                    color: Color(0xFF4280EF),
                  ),
                  child: Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: .w600,
                      fontFamily: 'PlusJakartaSans',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
