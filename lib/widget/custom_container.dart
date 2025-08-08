import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key, required this.topRight, required this.topLeft, required this.bottomRight, required this.bottomLeft, required this.name, required this.icon,  this.lefttext,

  });
  final double topRight;
  final double topLeft;
  final double bottomRight;
  final double bottomLeft;
  final String name;
  final String icon;
  final String? lefttext;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        border: Border.all(strokeAlign: 1, color: Colors.black12, width: 0.3),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(topRight ),
          topLeft: Radius.circular(topLeft),
          bottomRight: Radius.circular(bottomRight),
          bottomLeft: Radius.circular(bottomLeft),
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                 icon,
                ),
              ),
              Text(
                name,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets. only(right: 8.0),
                child: Text(
                  lefttext??'',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,color: Colors.grey),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}