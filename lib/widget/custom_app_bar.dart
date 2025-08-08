import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String leftIcon;
  final String rightIcon;
 final  void Function()? onTap;

  const CustomAppBar({
    super.key,
    required this.title,
    required this.leftIcon,
    required this.rightIcon, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor:Colors.white ,forceMaterialTransparency: true,
      toolbarHeight: 70,
      title: Row(
        children: [
          GestureDetector(onTap: onTap,
              child: SvgPicture.asset(leftIcon, height: 24, width: 24)),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const Spacer(),
          SvgPicture.asset(rightIcon, height: 24, width: 24),
        ],
      ),
      centerTitle: true,
      leading: const SizedBox.shrink(),
      leadingWidth: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
