import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:runwayapp/page/product_details.dart';
import 'package:runwayapp/widget/custom_container.dart';

class BottomSheetItem extends StatelessWidget {
  const BottomSheetItem({
    super.key,
    required this.widget,
    required this.scroll,
  });

  final ProductDetails widget;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: ListView(
        controller: scroll,
        children: [
          Column(
            children: [
              Gap(10),
              Container(
                height: 6,
                width: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10.0,
                  horizontal: 20,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: [
                    Text(
                      widget.salary,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    SvgPicture.asset(
                      'assets/images/icons/ph_heart-light.svg',
                      width: 18,
                    ),
                    Gap(6),
                    Text('450'),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  height: 55,
                  decoration: BoxDecoration(
                    border: Border.all(
                      strokeAlign: 1,
                      color: Colors.black12,
                      width: 0.3,
                    ),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Row(
                          children: [
                            Text(
                              'Select colour',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(10),
                            SvgPicture.asset(
                              'assets/images/icons/Frame 39639.svg',
                            ),
                          ],
                        ),
                      ),
                      Container(height: 31, width: 1, color: Colors.black12),
                      Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: Row(
                          children: [
                            Text(
                              'Select size',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(10),
                            SvgPicture.asset(
                              'assets/images/icons/Frame 39639.svg',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.black,

                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Center(
                    child: Text(
                      'ADD TO BAG',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Gap(10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    CustomContainer(
                      topLeft: 7,
                      topRight: 7,
                      bottomRight: 0,
                      bottomLeft: 0,
                      name: 'Free delivery',
                      icon: 'assets/images/icons/solar_delivery-linear.svg',
                    ),
                    CustomContainer(
                      bottomRight: 7,
                      bottomLeft: 7,
                      topRight: 0,
                      topLeft: 0,
                      name: 'Free return',
                      icon: 'assets/images/icons/hugeicons_truck-return.svg',
                      lefttext: 'View return policy',
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('About product',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                        ],
                      ),
                    ),
                    CustomContainer(
                      topLeft: 7,
                      topRight: 7,
                      bottomRight: 0,
                      bottomLeft: 0,
                      name: 'Product details',
                      icon: 'assets/images/icons/fluent_apps-list-detail-20-regular.svg',
                    ), CustomContainer(
                      topLeft: 0,
                      topRight: 0,
                      bottomRight: 0,
                      bottomLeft: 0,
                      name: 'Brand',
                      icon: 'assets/images/icons/solar_hanger-2-linear.svg',
                    ), CustomContainer(
                      topLeft: 0,
                      topRight: 0,
                      bottomRight: 0,
                      bottomLeft: 0,
                      name: 'Size and fit',
                      icon: 'assets/images/icons/hugeicons_tape-measure.svg',
                    ), CustomContainer(
                      topLeft: 0,
                      topRight: 0,
                      bottomRight: 7,
                      bottomLeft: 7,
                      name: 'History',
                      icon: 'assets/images/icons/solar_history-outline.svg',
                    ),
                    Gap(20)

                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
