import 'package:flutter/material.dart';
import 'package:sample_ui/gen/assets.gen.dart';

class TaggedPeopleCard extends StatelessWidget {

  final bool isAdded;

  const TaggedPeopleCard(this.isAdded, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: Assets.use2.provider(),
            radius: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'yuki.tamachi',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    height: 1
                  ),
                ),
                Text(
                  'name surname',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: isAdded ? Colors.grey[900] : Colors.red,
            shape: CircleBorder(),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Icon(
                isAdded ? Icons.check : Icons.add,
                color: isAdded ? Colors.grey : Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}