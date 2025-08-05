import 'package:flutter/material.dart';
import 'package:sample_ui/gen/assets.gen.dart';
import 'package:sample_ui/social_section.dart';

import 'detail_bottom_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final List<Widget> _icons = [
    Icon(Icons.home_filled),
    Icon(Icons.content_copy_outlined),
    Icon(Icons.add_circle_outline_rounded),
    Icon(Icons.near_me_outlined),
    CircleAvatar(
      backgroundImage: Assets.user.provider(),
      radius: 15,
    ),
  ];

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context, 
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const DetailBottomSheet(),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        elevation: 5,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black87,
        fixedColor: Colors.white,
        unselectedItemColor: Colors.white,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        iconSize: 30,
        items: _icons.map(
          (icon) => BottomNavigationBarItem(
            icon: icon,
            label: '',
          ),
        ).toList(),
      ),
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.background.provider(),
                fit: BoxFit.cover
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.android,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Monnet',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        ElevatedButton(
                          onPressed: () {}, 
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade900,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 35,
                              vertical: 5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text('Sports'),
                        ),
                        const SizedBox(width: 10),
                        IconButton.filled(
                          onPressed: () {}, 
                          padding: const EdgeInsets.all(10),
                          iconSize: 22,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.grey.shade900,
                            foregroundColor: Colors.white,
                          ),
                          icon: Icon(Icons.tune)
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: Assets.profile.provider(),
                          radius: 20,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'adidastennis',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ), 
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            'Focus. Fire. Follow-through. 🔥🎾',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          onPressed: () => _showBottomSheet(context),
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Container(
                          width: double.infinity,
                          height: 3,
                          color: Colors.red,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Container(
                          width: double.infinity,
                          height: 3,
                          color: Colors.grey,
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: SocialSection(
              onMorePressed: () => _showBottomSheet(context),
            )
          )
        ],
      ),
    );
  }
}