import 'package:flutter/material.dart';
import 'package:medical_booking_app/controller/auth/c_auth.dart';
import 'package:medical_booking_app/screens/home_screen.dart';
import 'package:medical_booking_app/screens/search_screen.dart';
import 'package:medical_booking_app/screens/v_home_page.dart';
import 'package:medical_booking_app/services/new_auth_service.dart'; // Import AuthService
import 'package:medical_booking_app/widgets/text_field/w_auth_btn.dart';
import 'package:medical_booking_app/widgets/text_field/w_text_field.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../../constants/colors.dart';
import 'dart:developer' as dev;

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static final GlobalKey<FormState> _keyLogin = GlobalKey<FormState>();

  // final _emailController = TextEditingController();
  // final _passwordController = TextEditingController();

  // Future<void> _login(BuildContext context) async {
  //   try {
  //     // Call the signIn method from AuthService
  //     final user = await AuthService().signIn(
  //       _emailController.text,
  //       _passwordController.text,
  //       context,
  //     );

  //     // If login is successful, navigate to the home screen
  //     if (user != null) {
  //       Navigator.pushReplacement(
  //         context,
  //         PageRouteBuilder(
  //           transitionDuration: Duration(milliseconds: 500),
  //           pageBuilder: (_, __, ___) => HomePage(), // Replace with your home screen
  //           transitionsBuilder: (_, animation, __, child) {
  //             return FadeTransition(
  //               opacity: animation,
  //               child: ScaleTransition(
  //                 scale: Tween<double>(begin: 0.9, end: 1.0).animate(
  //                   CurvedAnimation(parent: animation, curve: Curves.easeOut),
  //                 ),
  //                 child: child,
  //               ),
  //             );
  //           },
  //         ),
  //       );
  //     }
  //   } catch (e) {
  //     // Handle any errors during login
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('حدث خطأ أثناء تسجيل الدخول: $e'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    ControllerAuth controllerAuth = ControllerAuth();
    SizedBox _size = SizedBox(height: 15);
    bool sucsses;

    return Scaffold(
      appBar: AppBar(
        title: Text('تسجيل الدخول', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primary,
      ),
      body: Form(
        key: _keyLogin,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/doctorcare.png', height: 150),
                _size,
                CustomTextField(
                  label: 'البريد الألكتروني ',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.mail,
                  onsaved: (value) {
                    controllerAuth.dataUser.setEmail(value);
                    dev.log('$value');
                  },
                ),
                _size,
                CustomTextField(
                    label: 'كلمة المرور ',
                    prefixIcon: Icons.lock,
                    isPassword: true,
                    onsaved: (value) {
                      controllerAuth.dataUser.setPass(value);
                      dev.log('$value');
                    }),
                _size,
                _size,
                PrimaryButton(
                    text: 'تسجيل',
                    // onTap: () async {
                    //   _keyLogin.currentState!.save();
                    //   sucsses = await controllerAuth.login(
                    //       context, controllerAuth.dataUser);
                    //   if (sucsses) {
                    //     dev.log('DONE');

                    //     await Navigator.pushReplacement(
                    //         context,
                    //         MaterialPageRoute(
                    //             builder: (context) => SearchScreen()));
                    //   }
                    // }),

                    onPressed: () async {
                      _keyLogin.currentState!.save();
                      if (await controllerAuth.login(
                          context, controllerAuth.dataUser)) {
                        //dev.log('DONE');
                        await Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomeScreen()));
                      }
                    }),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/home');
                  },
                  child: Text(
                    'نسيت كلمة المرور؟',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('ليس لديك حساب؟',
                        style: TextStyle(color: AppColors.textLight)),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/signup');
                      },
                      child: Text('أنشئ حساب جديد',
                          style: TextStyle(color: AppColors.primary)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
