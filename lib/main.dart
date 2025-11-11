import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/ui/controller/task_provider.dart';
import 'package:task_manager/ui/screens/add_new_screen.dart';
import 'package:task_manager/ui/screens/bottom_nab_bar_screen.dart';
import 'package:task_manager/ui/onboarding/email_verify_screen.dart';
import 'package:task_manager/ui/onboarding/sign_in_screen.dart';
import 'package:task_manager/ui/onboarding/pin_verify_screen.dart';
import 'package:task_manager/ui/onboarding/set_password_screen.dart';
import 'package:task_manager/ui/onboarding/signup_screen.dart';
import 'package:task_manager/ui/onboarding/splash_screen.dart';
import 'package:task_manager/ui/screens/update_profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => TaskProvider()),
      ],
      child: MaterialApp(
        navigatorKey: navigator,

        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,

        theme: ThemeData(
            scaffoldBackgroundColor: Colors.grey[100],
            primarySwatch: Colors.blue,
            fontFamily: 'Poppins',

            appBarTheme: AppBarTheme(
                backgroundColor: Colors.lightBlue,
                foregroundColor: Colors.white,
                centerTitle: true,
                elevation: 0,

              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: Colors.lightBlue,
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.dark,
              ),

                titleTextStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold
                ),
            ),

            textTheme: TextTheme(
                titleLarge: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600
                ),
                titleMedium: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600
                )
            ),

            inputDecorationTheme: InputDecorationTheme(
                fillColor: Colors.white,
                filled: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none
                ),
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                )
            ),

            filledButtonTheme: FilledButtonThemeData(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  fixedSize: Size.fromWidth(double.maxFinite),
                  padding: EdgeInsets.symmetric(vertical: 12),
                )
            ),

            cardTheme: CardThemeData(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5)
                ),
                shadowColor: Colors.black87
            )

        ),

        initialRoute: '/',
        routes: {
          '/' : (context) => SplashScreen(),
          '/login' : (context) => SignInScreen(),
          '/signup' : (context) => SignupScreen(),
          '/dashboard' : (context) => BottomNabBarScreen(),
          '/add-new' : (context) => AddNewScreen(),
          '/update-profile' : (context) => UpdateProfileScreen(),
          '/email-verify' : (context) => EmailVerifyScreen(),
          '/pin-verify' : (context) => PinVerifyScreen(),
          '/password' : (context) => SetPasswordScreen(),
        },
      ),
    );
  }
}