import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/onboarding/sign_in_screen.dart';
import 'package:task_manager/ui/onboarding/pin_verify_screen.dart';
import 'package:task_manager/ui/onboarding/signup_screen.dart';
import 'package:task_manager/ui/widget/screen_background.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _paswordController = TextEditingController();
  final TextEditingController _confirmPaswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager')),
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              padding: EdgeInsets.all(10),
              width: 500,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    SizedBox(height: 50),
                    Text(
                      'Ser Password',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text('Minimum length password 8 character with Letter and number combination'),
                    TextFormField(
                      controller: _paswordController,
                      decoration: InputDecoration(hintText: 'Password'),
                    ),
                    TextFormField(
                      controller: _confirmPaswordController,
                      decoration: InputDecoration(hintText: 'Confirm Password'),
                    ),
                    FilledButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child: Icon(Icons.arrow_circle_right_outlined),
                    ),
                    SizedBox(height: 30),
            
                    Center(
                      child: Column(
                        children: [
                          RichText(
                            text: TextSpan(
                              text: 'Already have an account?',
                              style: Theme.of(context).textTheme.titleMedium,
                              children: [
                                TextSpan(
                                  text: ' Sign in',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 16,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.pushNamedAndRemoveUntil(
                                        context, '/login',
                                            (protected) => false,
                                      );
                                    },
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
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _paswordController.dispose();
    _confirmPaswordController.dispose();
    super.dispose();
  }
}
