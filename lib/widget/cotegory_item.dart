import 'package:flutter/material.dart';
import 'package:runwayapp/model/category_model.dart';
import 'package:runwayapp/page/categories.dart';


class CotegoryItem extends StatelessWidget {
  const CotegoryItem({
    super.key,
    required this.category,
  });

  final List<CategoryModel> category;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: BouncingScrollPhysics(),
        itemCount: category.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
            child: GestureDetector(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Categories(Categoryname: category[index].name,),
                  )),
              child: Column(
                children: [
                  Container(
                    height: 70,
                    width: 70,
                    child: Column(
                      children: [
                        Image.asset(
                          category[index].image,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Text(
                      category[index].name,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
