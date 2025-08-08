import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:runwayapp/widget/bottom_sheet_item.dart';
import 'package:runwayapp/widget/custom_app_bar.dart';
import 'package:runwayapp/widget/custom_filter.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({
    super.key,
    required this.Categoryname,
    required this.name,
    required this.salary,
    required this.image,
  });
  final String Categoryname;
  final String name;
  final String salary;
  final String image;

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  ScrollController scrollController = ScrollController();
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        isScrollControlled: true,
        barrierColor: Colors.transparent,
        context: context,
        builder: (context) {
          return DraggableScrollableSheet(
            initialChildSize: 0.13, // الحجم الابتدائي
            minChildSize: 0.13, // أقل حجم
            maxChildSize: 0.75,
            expand: false,
            builder: (context, scrollController) {
              return 
                BottomSheetItem(widget: widget, scroll: scrollController,);
            },
          );
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onTap: () {
          Navigator.pop(context);
        },
        title: widget.Categoryname,
        leftIcon: 'assets/images/icons/arrow-left.svg',
        rightIcon: 'assets/images/icons/bi_bag.svg',
      ),
      body: Column(
        children: [
          CustomFilter(),
          Container(
            height: 640,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(widget.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


