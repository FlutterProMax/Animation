import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
          padding: EdgeInsets.only(
              top: 60
          ),
          child: Column(
            children: [
              Lottie.asset(
                  "assets/rocket launch.json"
              ),

              SizedBox(height: 20),

              SizedBox(
                width: 300,
                child: Text(
                  "Ilova haqida o'rgandingiz. Endi Start tugmasini bosish orqali ilovaning funksiya va xizmatlaridan foydalaning",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 17,
                      fontWeight: FontWeight.bold
                  ),
                ),
              )
            ],
          ),
        )
    );
  }
}
