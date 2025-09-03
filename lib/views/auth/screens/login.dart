import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/constants/color_constants.dart';
import 'package:freideapos_mobile/viewmodels/auth/auth_view_model.dart';
import 'package:freideapos_mobile/views/auth/screens/sign_up.dart';
import 'package:freideapos_mobile/views/auth/widgets/button.dart';
import 'package:freideapos_mobile/views/auth/widgets/text_button.dart';
import 'package:freideapos_mobile/views/auth/widgets/text_form_field.dart';
import 'package:freideapos_mobile/views/auth/widgets/text_form_filed_name.dart';
import 'package:freideapos_mobile/views/dashboard/screens/dashboard.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

final GlobalKey<FormState> formKey = GlobalKey<FormState>();

final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

clear(){
  emailController.clear();
  passwordController.clear();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<AuthViewModel>(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 38, right: 38),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: const Text(
                'Sign In',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 60),
            Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Email Text Form Field
                  TextFormFiledName(name: 'Email'),
                  CustomTextFormField(
                    controller: emailController,
                    labelText: 'Email',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                        return 'Enter a valid email address';
                      }
                  
                    },
                  ),
                  SizedBox(height: 30),

                  // Password Text Form Field
                  TextFormFiledName(name: 'Password'),
                  CustomTextFormField(
                    controller: passwordController,
                    labelText: 'Password',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter your Password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                     
                    },
                  ),
                  LogInButton(
                    callback: () async {
                      bool success = await viewModel.signIn(
                        emailController.text,
                        passwordController.text,
                      );
                      if (formKey.currentState!.validate() && success) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Dashboard()),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: ColorConstants.primaryColor,
                            content: Text('Login Successful',style: TextStyle(color: Colors.white),),
                          ),
                        );
                        clear();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: ColorConstants.primaryColor,
                            content: Text('Login failed',style: TextStyle(color: Colors.white),),
                          ),
                        );
                      }
                    },
                    buttonText: 'Sign In',
                  ),
                  SizedBox(height: 28),

                  Center(
                    child: Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 16, color: ColorConstants.primaryTextColor),
                    ),
                  ),

                  ButtonText(
                    buttonText: 'Sign Up',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUp()),
                      );
                      clear();
                    },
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
