import 'package:flutter/material.dart';
import 'package:task5/my_field.dart';
import 'package:task5/signup.dart';
import 'package:task5/password_forfgotten.dart';
import 'package:task5/my_texts.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    GlobalKey<FormState> formKey2 = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back_ios_new, size: 14),
        ),
        title: MyText(
          title: 'Back',
          size: 14,
          weight: .w600,
          color: Colors.black,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 50),
              MyText(
                title: 'Sign in',
                size: 42,
                weight: .bold,
                color: Color(0xFF4280EF),
              ),

              SizedBox(height: 15),
              MyText(
                title: 'Please log in into your account',
                size: 16,
                weight: .w600,
                color: Colors.black,
              ),

              SizedBox(height: 20),
              MyField(label: 'Email', action: .next, icon: Icons.check),
              SizedBox(height: 8),
              MyField(label: 'Password', action: .go, key: formKey2),

              SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return ForgotPassword();
                    },
                  ),
                ),
                child: Center(
                  child: MyText(
                    title: 'Forgot password',
                    size: 14,
                    weight: .w600,
                    color: Color(0xFFF78720),
                  ),
                ),
              ),
              SizedBox(height: 8),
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
                    'Sign in',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: .w600,
                      fontFamily: 'PlusJakartaSans',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 50),
              Padding(
                padding: .fromLTRB(0, 0, 0, 10),
                child: InkWell(
                  onTap: () {},
                  child: Container(
                    padding: .symmetric(vertical: 15),
                    alignment: .center,
                    width: .infinity,
                    decoration: BoxDecoration(
                      borderRadius: .circular(8),
                      border: BoxBorder.all(width: 1, color: Color(0xFF4280EF)),
                    ),
                    child: Row(
                      mainAxisAlignment: .center,
                      children: [
                        CircleAvatar(
                          radius: 10,
                          backgroundImage: AssetImage(
                            'assets/images/google-logo.webp',
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Sign in with Google',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w600,
                            color: Color(0xFF4280Ef),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: .fromLTRB(0, 0, 0, 10),
                child: InkWell(
                  onTap: () {},
                  child: Container(
                    padding: .symmetric(vertical: 15),
                    alignment: .center,
                    width: .infinity,
                    decoration: BoxDecoration(
                      borderRadius: .circular(8),
                      border: BoxBorder.all(width: 1, color: Color(0xFF4280EF)),
                    ),
                    child: Row(
                      mainAxisAlignment: .center,
                      children: [
                        CircleAvatar(
                          radius: 10,
                          backgroundImage: AssetImage(
                            'assets/images/facebook.png',
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Sign in with Facebook',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w600,
                            color: Color(0xFF4280Ef),
                          ),
                        ),
                      ],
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
