import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart' show SvgPicture;

class CustomFilter extends StatelessWidget {
  const CustomFilter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(height: 50,width: double.infinity,decoration: BoxDecoration(border: Border.all(
      color: Colors.black12,
    ),),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          children: [
            Text('Sort by', style: TextStyle(fontSize: 14)),
            Gap(10),
            SvgPicture.asset('assets/images/icons/Frame 39639.svg'),

            Spacer(),
            SvgPicture.asset('assets/images/icons/lucide_settings-2.svg'),
            Gap(10),
            Text('Filter', style: TextStyle(fontSize: 14)),
            Gap(10),
            SvgPicture.asset('assets/images/icons/ion_grid-outline.svg'),
            Gap(10),
            SvgPicture.asset(
              'assets/images/icons/solar_users-group-rounded-outline.svg',
            ),
          ],
        ),
      ),
    );
  }
}