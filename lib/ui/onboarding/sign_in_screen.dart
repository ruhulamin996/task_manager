import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/ui/controller/login_provider.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/snackbar_massage.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  bool _showPassword = true;
  final LoginProvider _loginProvider = LoginProvider();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LoginProvider(),
      child: Scaffold(
        appBar: AppBar(title: Text('Task Manager')),
        body: ScreenBackground(
          child: SingleChildScrollView(
            child: Center(
              child: Container(
                padding: EdgeInsets.all(10),
                width: 500,
                child: Form(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      SizedBox(height: 50),
                      Text(
                        'Get Started With',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      TextFormField(
                        controller: _emailController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(hintText: 'Email'),
                        validator: (String? value) {
                          String inputText = value ?? '';
                          if (EmailValidator.validate(inputText) == false) {
                            return 'Enter a valid email';
                          } else {
                            return null;
                          }
                        },
                      ),
                      TextFormField(
                        controller: _passwordController,
                        textInputAction: TextInputAction.done,
                        obscureText: _showPassword,
                        decoration: InputDecoration(
                          hintText: 'Password',
                        suffixIcon: IconButton(
                          icon: Icon(_showPassword ? Icons.visibility_off : Icons.visibility),
                          onPressed: () {
                            setState(() {
                              _showPassword = !_showPassword;
                            });
                          },
                        ),
                        ),
                        validator: (String? value) {
                          if ((value?.length ?? 0) <= 5) {
                            return 'Enter your password more than 6 letters';
                          } else {
                            return null;
                          }
                        },
                      ),
                      Consumer<LoginProvider>(
                        builder: (context, LoginProvider, child) {
                          return Visibility(
                            visible: LoginProvider.loginProgress == false,
                            replacement: Center(
                              child: CircularProgressIndicator(),
                            ),
                            child: FilledButton(
                              onPressed: _onTapLoginButton,
                              child: Icon(Icons.arrow_circle_right_outlined),
                            ),
                          );
                        }
                      ),
                      SizedBox(height: 30),

                      Center(
                        child: Column(
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/email-verify');
                              },
                              child: Text(
                                'Forgot Password?',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                text: 'Don\'t have an account?',
                                style: Theme.of(context).textTheme.titleMedium,
                                children: [
                                  TextSpan(
                                    text: ' Sign Up',
                                    style: TextStyle(
                                      color: Colors.blue,
                                      fontSize: 16,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.pushNamed(context, '/signup');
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
      ),
    );
  }

  void _onTapLoginButton() {
    if (_formKey.currentState!.validate()) {
      _login();
    }
  }

  Future<void> _login() async {
    final bool isSuccess = await _loginProvider.login(
      _emailController.text.trim(),
      _passwordController.text,
    );


    if (isSuccess) {
      Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
      showSnackBarMassage(context, _loginProvider.errorMessage!);
    } else {
      showSnackBarMassage(context, _loginProvider.errorMessage!);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
