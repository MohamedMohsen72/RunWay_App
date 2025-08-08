import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:runwayapp/model/category_model.dart';
import 'package:runwayapp/widget/cotegory_item.dart';
import 'package:runwayapp/widget/custom_app_bar.dart';
import 'package:video_player/video_player.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late VideoPlayerController _controller;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/video/intro.mp4')
      ..initialize().then((_) {
        setState(() {
          _controller.play();
        });
      })
      ..setLooping(true);
  }

  List<CategoryModel> category = [
    CategoryModel(
      image: 'assets/images/categoris/image (1).png',
      name: 'Women',
    ),
    CategoryModel(image: 'assets/images/categoris/image (2).png', name: 'Men'),
    CategoryModel(image: 'assets/images/categoris/image (3).png', name: 'Kids'),
    CategoryModel(
      image: 'assets/images/categoris/image (4).png',
      name: 'Deals',
    ),
    CategoryModel(
      image: 'assets/images/categoris/image (5).png',
      name: 'Lashes',
    ),
    CategoryModel(
      image: 'assets/images/categoris/image (4).png',
      name: 'Deals',
    ),
  ];

  // صفحات بسيطة علشان توضح الفكرة
  final List<Widget> _pages = [
    const Center(child: Text("Home Page")),
    const Center(child: Text("Search Page")),
    const Center(child: Text("Profile Page")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'RunWay', leftIcon: 'assets/images/icons/bar-chart-2.svg', rightIcon: 'assets/images/icons/Group.svg'),

      // الـ body بيعرض الصفحات حسب الـ index
      body: _selectedIndex == 0
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 420,
                  child: AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    'Categories',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                CotegoryItem(category: category),
              ],
            )
          : _pages[_selectedIndex],

      // الـ BottomNavigationBar
      bottomNavigationBar: SizedBox(
        height: 85,
        child: BottomNavigationBar(
          selectedLabelStyle: TextStyle(fontSize: 12),
          iconSize: 26,

          backgroundColor: Colors.white,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black87,
          unselectedItemColor: Colors.black,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/images/icons/ph_house-fill.svg"),

              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/images/icons/ph_heart-light.svg"),
              label: "likes",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                "assets/images/icons/iconamoon_profile-thin.svg",
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
