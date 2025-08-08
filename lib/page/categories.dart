import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:runwayapp/model/product_model.dart';
import 'package:runwayapp/page/product_details.dart';
import 'package:runwayapp/widget/custom_app_bar.dart';
import 'package:runwayapp/widget/custom_filter.dart';

class Categories extends StatelessWidget {
  Categories({super.key, required this.Categoryname});
  final String Categoryname;
  @override
  List<ProductModel> product = [
    ProductModel(
      image: 'assets/images/product/Cloth 1 (4).png',
      name: 'Gray coat and white T-sh..',
      salary: '£10',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),

    ProductModel(
      image: 'assets/images/product/Cloth 4 (1).png',
      name: 'Top man black.',
      salary: '£30',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),
    ProductModel(
      image: 'assets/images/product/Cloth 2 (1).png',
      name: 'Gray coat and white T-sh..',
      salary: '£30',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),
    ProductModel(
      image: 'assets/images/product/Cloth 1 (4).png',
      name: 'Deep gray essential regul..',
      salary: '£20',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),
    ProductModel(
      image: 'assets/images/product/Cloth 2 (1).png',
      name: 'Top man black with Trous..',
      salary: '£340',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),
    ProductModel(
      image: 'assets/images/product/Cloth 4 (1).png',
      name: 'Gray coat and white T-sh..',
      salary: '£30',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),
    ProductModel(
      image: 'assets/images/product/Cloth 1 (4).png',
      name: 'Gray coat and white T-sh..',
      salary: '£10',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),
    ProductModel(
      image: 'assets/images/product/Cloth 2 (1).png',
      name: 'Top man black with Trous..',
      salary: '£340',
      icon: 'assets/images/icons/ph_heart-light.svg',
    ),
  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onTap: () {
          Navigator.pop(context);
        },
        title: Categoryname,
        leftIcon: 'assets/images/icons/arrow-left.svg',
        rightIcon: 'assets/images/icons/bi_bag.svg',
      ),
      body: Column(
        children: [
          CustomFilter(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 8,
                top: 0,
                right: 8,
                bottom: 17,
              ),
              child: GridView.builder(
                itemCount: product.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 7,
                  childAspectRatio: 1 / 1.9,
                ),
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetails(Categoryname: Categoryname, name: product[index].name, salary: product[index].salary, image: product[index].image,),));
                  },
                        child: Container(
                          width: double.infinity,
                          height: 260,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5), // زوايا مدورة
                          ),
                          child: Image.asset(
                            product[index].image,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Gap(8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            product[index].name,
                            style: TextStyle(fontSize: 14),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product[index].salary,
                                style: TextStyle(fontSize: 14),
                              ),
                              Spacer(),
                              SvgPicture.asset(product[index].icon, width: 18),
                            ],
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
