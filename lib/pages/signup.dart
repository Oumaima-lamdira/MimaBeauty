import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:online_shopping/pages/login.dart';
import 'package:online_shopping/providers/user_provider.dart';
import 'package:online_shopping/size_config.dart';
import 'package:online_shopping/widgets/custom_button.dart';
import 'package:online_shopping/widgets/custom_text_feld.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  bool success = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text('Create Account'),
        titleTextStyle: TextStyle(
          fontSize: 20,
          color: Colors.white,
        ),
        backgroundColor: const Color.fromARGB(255, 244, 54, 190),
      ),
      backgroundColor: Color.fromARGB(255, 241, 204, 217),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: double.infinity,
                height: 120,
                color: Color(0xFFFAFBFD),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Image(
                        image: AssetImage('assets/images/manquinmove.png'),
                        height: 120,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Image(
                        image: AssetImage('assets/images/Op-removebg-preview.png'),
                        height: 120,
                      ),
                    ),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'MimaBeauty',
                            style: TextStyle(
                              fontSize: 40,
                              color: Color.fromARGB(255, 188, 46, 124),
                            ),
                          ),
                          Icon(
                            Icons.shopping_cart_outlined,
                            size: 50,
                            color: Color.fromARGB(255, 244, 54, 133),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomTextField(
                          hintText: 'First Name',
                          icon: Icon(
                            CupertinoIcons.profile_circled,
                            color: const Color.fromARGB(255, 188, 46, 124),
                          ),
                          controller: firstNameController,
                        ),
                        CustomTextField(
                          hintText: 'Last Name',
                          icon: Icon(
                            CupertinoIcons.profile_circled,
                            color: const Color.fromARGB(255, 188, 46, 124),
                          ),
                          controller: lastNameController,
                        ),
                        CustomTextField(
                          hintText: 'Email',
                          icon: Icon(
                            Icons.mail,
                            color: const Color.fromARGB(255, 188, 46, 124),
                          ),
                          controller: emailController,
                        ),
                        CustomTextField(
                          hintText: 'Password',
                          icon: Icon(
                            Icons.vpn_key,
                            color: const Color.fromARGB(255, 188, 46, 124),
                          ),
                          controller: passwordController,
                        ),
                        CustomTextField(
                          hintText: '+2126 43 78 66 99',
                          icon: Icon(
                            Icons.phone_android,
                            color: const Color.fromARGB(255, 188, 46, 124),
                          ),
                          controller: phoneController,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            top: 30.0,
                          ),
                          child: CustomButton(
                            label: 'Register Now',
                            labelColour: Colors.white,
                            backgroundColour:
                                const Color.fromARGB(255, 244, 54, 162),
                            shadowColour:
                                Color(0xff866DC9).withAlpha((0.16 * 255).toInt()),
                            onPressed: () async {
                              try {
                                await Provider.of<UserProvider>(context,
                                        listen: false)
                                    .register(
                                  emailController.text,
                                  passwordController.text,
                                  firstNameController.text,
                                  lastNameController.text,
                                  role: 'user',
                                );
                                setState(() {
                                  success = true;
                                });
                                if (success) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) {
                                        return LoginPage();
                                      },
                                    ),
                                  );
                                }
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Registration failed: ${e.toString()}'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                child: Column(
                  children: [
                    SizedBox(
                      height: SizeConfig.height(40.8),
                      child: Divider(height: 10),
                    ),
                    Text(
                      'You are completely safe',
                      style: TextStyle(
                        fontSize: 15.0,
                      ),
                    ),
                    Text(
                      'Read our Terms & Conditions.',
                      style: TextStyle(
                        fontSize: 15.0,
                        color: const Color.fromARGB(255, 188, 46, 124),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      height: 5.0,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
