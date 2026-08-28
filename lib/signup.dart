import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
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
                'Sign up',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: .bold,
                  color: Color(0xFF4280EF),
                  fontFamily: 'PlusJakartaSans',
                ),
              ),
              SizedBox(height: 18),
              Text(
                'Please create a new account',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: .w600,
                  fontFamily: 'PlusJakartaSans',
                ),
              ),
              SizedBox(height: 25),
              Form(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Username is required';
                    }
                    return null;
                  },
                  textInputAction: .next,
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
                    label: Text('Name'),
                    hintText: 'Type something longer here',
                  ),
                ),
              ),
              SizedBox(height: 10),
              Form(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    return null;
                  },
                  textInputAction: .next,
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
                    hintText: 'Enter email',
                  ),
                ),
              ),
              SizedBox(height: 10),
              Form(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'password is required';
                    }
                    return null;
                  },
                  textInputAction: .next,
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
                    label: Text('Password'),
                    hintText: 'Enter password',
                  ),
                ),
              ),

              /// Agree the terms of use and privacy policy
              SizedBox(height: 10),
              InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return SignUpPage();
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
                    'Sign up',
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
