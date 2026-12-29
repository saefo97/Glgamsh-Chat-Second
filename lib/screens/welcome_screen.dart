import 'package:chat_second/components/background_decoration.dart';
import 'package:chat_second/components/custom_button.dart';
import 'package:chat_second/screens/log_in_screen.dart';
import 'package:chat_second/screens/sign_up_screen.dart';
import 'package:flutter/material.dart';

import '../constans.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  // controller , animation, mixin

  AnimationController? _animationController;
  Animation? colorTween;
  Animation<Offset>? offsetImage;
  Animation<double>? fadeImage;


  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    colorTween = ColorTween(
      begin: kDarkColor2,
      end: Colors.white,
    ).animate(_animationController!);
    _animationController!.addListener(() {
      setState(() {
        print(colorTween!.value);
      });
    });

    offsetImage = Tween<Offset>(
      begin: Offset( 0, -0.3),
      end: Offset(0, 0)
    ).animate(_animationController!);
    _animationController!.forward();
    
    fadeImage = Tween<double>(
      begin: 0.0,end: 1
    ).animate(_animationController!);

    super.initState();
  }

  @override
  void dispose() {
    _animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorTween!.value,
      body: BackgroundDecoration(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // CircleAvatar(
            //   radius: 65,
            //   backgroundColor: Colors.green,
            //   child: CircleAvatar(
            //     radius: 60,
            //     backgroundImage: NetworkImage("https://kitchen.sayidaty.net/uploads/small/f4/f4dd06616700c8a35cda336664339134_w750_h500.jpg"),
            //   ),
            // ),
            //    Image.network("https://kitchen.sayidaty.net/uploads/small/f4/f4dd06616700c8a35cda336664339134_w750_h500.jpg"),
            FadeTransition(
              
              opacity: fadeImage!,
              child: SlideTransition(
                position: offsetImage!,
                child: Hero(
                  tag: 'logo',
                  child: Image.asset("assets/images/logo.png", height: 150),
                ),
              ),
            ),
            SizedBox(height: 12),

            Text(
              "Welcome to Our Chat App!",
              style: TextStyle(color: kMainColor, fontSize: 30),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Hero(
                  tag: 'logIn',
                  child: CustomButton(
                    title: "Log In",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LogInScreen()),
                      );
                    },
                  ),
                ),
                Hero(
                  tag: 'signUp',
                  child: CustomButton(
                    title: "Sign Up",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
