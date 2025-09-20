import 'package:flutter/material.dart';
import 'package:medical_booking_app/controller/auth/c_auth.dart';
import 'package:medical_booking_app/screens/auth/login_screen.dart';
import 'package:medical_booking_app/screens/v_home_page.dart';
import 'package:medical_booking_app/services/new_auth_service.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../../constants/colors.dart';
import 'dart:developer' as dev;

import '../../widgets/text_field/w_auth_btn.dart';
import '../../widgets/text_field/w_text_field.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
  static final GlobalKey<FormState> _keySignUp = GlobalKey<FormState>();
  // final _nameController = TextEditingController();
  // final _emailController = TextEditingController();
  // final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // AuthService authService = AuthService();
    ControllerAuth controllerAuth = ControllerAuth();
    SizedBox _sizeV = SizedBox(height: 15);
    return Scaffold(
      appBar: AppBar(
        title: Text('إنشاء حساب جديد', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primary,
      ),
      body: Form(
        key: _keySignUp,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/doctorcare.png', height: 150),
                // SizedBox(height: 20),
                // CustomTextField(
                //   label: 'الاسم الكامل',
                //   prefixIcon: Icons.person,
                //   onsaved: (value) {
                //     controllerAuth.dataUser.setUserName(value);
                //   },
                // ),
                // SizedBox(height: 15),
                // CustomTextField(
                //   label: 'البريد الإلكتروني',
                //   prefixIcon: Icons.email,
                //   keyboardType: TextInputType.emailAddress,
                //   onsaved: (value) {
                //     controllerAuth.dataUser.setEmail(value);
                //     dev.log('$value');
                //   },
                // ),
                // SizedBox(height: 15),
                // CustomTextField(
                //   label: 'كلمة المرور',
                //   isPassword: true,
                //   prefixIcon: Icons.lock,
                //   onsaved: (value) {
                //     controllerAuth.dataUser.setPass(value);
                //     dev.log('$value');
                //   },
                // ),
                // SizedBox(height: 25),
                // PrimaryButton(

                //   onPressed: () async {
                //     _keySignUp.currentState!.save();
                //     if (await controllerAuth.register(
                //         context, controllerAuth.dataUser)) {
                //       dev.log('DONE');
                //       MaterialPageRoute route =
                //           MaterialPageRoute(builder: (context) => HomePage());

                //       Navigator.push(context, route);
                //     } else {
                //       dev.log('ERROR');
                //     }
                //   },
                //    text: 'إنشاء حساب'
                // ),
                _sizeV,
                CustomTextField(
                  label: 'الأسم الكامل ',
                  prefixIcon: Icons.person,
                  onsaved: (value) {
                    controllerAuth.dataUser.setUserName(value);
                    dev.log('$value');
                  },
                ),
                _sizeV,
                CustomTextField(
                  keyboardType: TextInputType.emailAddress,
                  label: 'البريد الألكتروني ',
                  prefixIcon: Icons.mail,
                  onsaved: (value) {
                    controllerAuth.dataUser.setEmail(value);
                    dev.log('$value');
                  },
                ),
                _sizeV,
                CustomTextField(
                  label: 'كلمة المرور ',
                  isPassword: true,
                  prefixIcon: Icons.lock,
                  onsaved: (value) {
                    controllerAuth.dataUser.setPass(value);
                    dev.log('$value');
                  },
                ),
                _sizeV, _sizeV,

                //button
                PrimaryButton(
                  text: "Register",
                  onPressed: () async {
                    _keySignUp.currentState!.save();
                    if (await controllerAuth.register(
                        context, controllerAuth.dataUser)) {
                      dev.log('DONE');
                      MaterialPageRoute route =
                          MaterialPageRoute(builder: (context) => HomePage());

                      Navigator.push(context, route);
                    } else {
                      dev.log('ERROR');
                    }
                  },
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: Text('لديك حساب بالفعل؟ سجل الدخول',
                      style: TextStyle(color: AppColors.primary)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
