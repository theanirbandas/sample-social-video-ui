import 'package:flutter/material.dart';
import 'package:sample_ui/app_strings.dart';
import 'package:sample_ui/social_section.dart';

import 'gen/assets.gen.dart';
import 'tagged_people_card.dart';

class DetailBottomSheet extends StatelessWidget {
  const DetailBottomSheet({super.key});

  RichText _convertHashtag(String text) {
    List<String> split = text.split(RegExp("#"));
    List<String> hashtags = split.getRange(1, split.length).fold([], (t, e) {
      var texts = e.split(" ");
      if (texts.length > 1) {
        return List.from(t)
          ..addAll(["#${texts.first}", (e.substring(texts.first.length))]);
      }
      return List.from(t)..add("#${texts.first}");
    });
    return RichText(
      text: TextSpan(
        children: [TextSpan(text: split.first), ...hashtags
            .map((text) => text.contains("#")
                ? TextSpan(
                  text: text, 
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.red,
                    fontWeight: FontWeight.bold
                  ),
                ) : TextSpan(
                  text: text,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      maxChildSize: 1,
      minChildSize: 0.5,
      builder: (context, controller) => Container(
        width: double.infinity,
        padding: const EdgeInsets.only(
          top: 20,
          left: 20,
          right: 0,
          bottom: 20,
        ),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          )
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                height: 5,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Flexible(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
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
                        const SizedBox(height: 20),
                        Text(
                          'Focus. Fire. Follow-through. 🔥🎾',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2.5),
                        Text(
                          '6 hours ago',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Flexible(
                          child: Scrollbar(
                            controller: controller,
                            child: SingleChildScrollView(
                              controller: controller,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _convertHashtag(AppStrings.content),
                                  const SizedBox(height: 20),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Tagged People',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const TaggedPeopleCard(false),
                                  const SizedBox(height: 15),
                                  const TaggedPeopleCard(true),
                                  const SizedBox(height: 15),
                                  const TaggedPeopleCard(true),
                                  const SizedBox(height: 15),
                                  Container(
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
                                        Expanded(
                                          child: Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              Positioned(
                                                left: 45,
                                                child: CircleAvatar(
                                                  backgroundImage: Assets.user.provider(),
                                                  radius: 20,
                                                ),
                                              ),
                                              Positioned(
                                                left: 30,
                                                child: CircleAvatar(
                                                  backgroundImage: Assets.profile.provider(),
                                                  radius: 20,
                                                ),
                                              ),
                                              Positioned(
                                                left: 15,
                                                child: CircleAvatar(
                                                  backgroundImage: Assets.user.provider(),
                                                  radius: 20,
                                                ),
                                              ),
                                              CircleAvatar(
                                                backgroundImage: Assets.use2.provider(),
                                                radius: 20,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Flexible(
                                          child: Text(
                                            'See all tagged people',
                                            style: TextStyle(
                                              color: Colors.white,
                                              decorationColor: Colors.white,
                                              decoration: TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: Colors.white70,
                                          size: 16,
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {}, 
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.insert_link_rounded,
                                color: Colors.red,
                                size: 24,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'www.adidas.com',
                                style: TextStyle(
                                  color: Colors.grey[900],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 0),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SocialSection()
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}