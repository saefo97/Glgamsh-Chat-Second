

import 'package:chat_second/authentication/auth_services.dart';
import 'package:chat_second/themes/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constans.dart';
import '../screens/welcome_screen.dart';

class AppDrawer extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(

      child: ListView(
        children: [
          Consumer<ThemeProvider>(builder: (context, themeProvider, child) {
            return CheckboxListTile(value: themeProvider.isDarkMode, onChanged: (value) {
              themeProvider.toggleTheme();
            },
              title: Text("Dark Mode",
                style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500,
                    color: kDarkColor2,fontFamily: "times"
                ),

              ),          );
          },),
          ListTile(
            //  leading: Icon(Icons.exit_to_app),
            trailing: Icon(Icons.exit_to_app),
            iconColor:kDarkColor2 ,
            title: Text("Sign Out",
              style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500,
                  color: kDarkColor2,fontFamily: "times"
              ),

            ),
            onTap: (){
              AuthServices().signOut();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>WelcomeScreen()));
            },
          )
        ],
      ),
    );
  }
}
