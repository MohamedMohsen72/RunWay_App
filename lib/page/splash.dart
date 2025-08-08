import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:runwayapp/page/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(
      Duration(seconds: 3),
          () {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => HomePage(),
            ));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
                        'assets/images/logo/Runway.png',
                        
                        width: 188,
                        height: 58,
                      ),
            SvgPicture.asset('assets/images/logo/Rectangle 9.svg',width: 188,
              height: 16,
            ),
            
          ],
        ),
      ),
    );
  }
}
