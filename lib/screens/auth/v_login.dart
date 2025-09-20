import 'package:medical_booking_app/widgets/text_field/w_auth_btn.dart';
import 'package:medical_booking_app/widgets/text_field/w_text_field.dart';

import '/controller/auth/c_auth.dart';


import '/screens/v_home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:developer' as dev;

class ViewLogin extends StatelessWidget {
  const ViewLogin({super.key});
  static final GlobalKey<FormState> _keyLogin = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ControllerAuth controllerAuth = ControllerAuth();
    SizedBox _size = SizedBox(height: 15);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'LOGIN',
          style: GoogleFonts.aBeeZee(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _keyLogin,
            child: Column(
              children: [
                _size,
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(7),
                    child: Image(
                      image: AssetImage('assets/cnn.png'),
                      height: 120,
                      width: 120,
                    ),
                  ),
                ),
                _size,
                WidgetTextField(
                  labelT: 'Email',
                  icon: Icons.mail,
                  onSaved: (value) {
                    controllerAuth.dataUser.setEmail(value);
                    dev.log('$value');
                  },
                ),
                _size,
                WidgetTextField(
                    labelT: 'PAssword',
                    icon: Icons.remove_red_eye,
                    isPass: true,
                    onSaved: (value) {
                      controllerAuth.dataUser.setPass(value);
                      dev.log('$value');
                    }),
                _size,
                _size,
                WidgetAuthBtn(
                  nameBtn: 'LOGIN',
                  onTap: () async {
                    _keyLogin.currentState!.save();
                    if (await controllerAuth.login(
                        context, controllerAuth.dataUser)) {
                      dev.log('DONE');
                    //   MaterialPageRoute route =
                    //       MaterialPageRoute(builder: (context) => HomePage());

                    //   Navigator.push(context, route);
                    //
                     }
                  },
                ),
                 TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/forgot-password');
                },
                child: Text(
                  'نسيت كلمة المرور؟',
                  style: TextStyle(color:Colors.deepOrangeAccent),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ليس لديك حساب؟',
                      style: TextStyle(color: Colors.red)),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/signup');
                    },
                    child: Text('أنشئ حساب جديد',
                        style: TextStyle(color: Colors.red)),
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
