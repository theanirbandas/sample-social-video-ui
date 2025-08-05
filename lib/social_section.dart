import 'package:flutter/material.dart';

class SocialSection extends StatelessWidget {

  final VoidCallback? onMorePressed; 

  const SocialSection({
    super.key,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.favorite,
            color: Colors.red,
            size: 30,
          ),
          const SizedBox(height: 5),
          Text(
            '844k',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Icon(
            Icons.chat_bubble_outline,
            color: Colors.white,
            size: 30,
          ),
          const SizedBox(height: 5),
          Text(
            '1,552',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Icon(
            Icons.near_me_outlined,
            color: Colors.white,
            size: 30,
          ),
          const SizedBox(height: 5),
          Text(
            '2,674',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          IconButton(
            onPressed: () => onMorePressed?.call(),
            icon: Icon(
              Icons.more_horiz,
              color: Colors.white,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}