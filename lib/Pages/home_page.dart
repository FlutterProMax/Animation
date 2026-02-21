import 'package:animations/Pages/feed_page.dart';
import 'package:animations/Pages/first_page.dart';
import 'package:animations/Pages/second_page.dart';
import 'package:animations/Pages/third_page.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  PageController _controller = PageController();

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              onPageChanged: (i){
                setState(() {
                  index = i;
                });
              },
              controller: _controller,
              children: [
                SecondPage(),

                FirstPage(),
            
                ThirdPage()
              ],
            ),
          ),

          SizedBox(height: 50),

          Padding(
            padding: const EdgeInsets.only(
              bottom: 50
            ),
            child: Container(
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FeedPage()
                          )
                      );
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17
                      ),
                    ),
                  ),

                  SmoothPageIndicator(
                    controller: _controller,
                    count: 3,
                    effect: WormEffect(
                        dotColor: Colors.grey
                    ),
                  ),

                  GestureDetector(
                    onTap: (){
                      if(index == 2){
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FeedPage()
                            )
                        );
                      } else {
                        _controller.nextPage(
                            duration: Duration(seconds: 2),
                            curve: Curves.bounceOut
                        );
                      }
                    },
                    child: Text(
                      index == 2 ? "Start" : "Next",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17
                      ),
                    ),
                  ),
                ],
              )
            ),
          ),
        ],
      )
    );
  }
}
