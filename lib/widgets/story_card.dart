import 'package:flutter/material.dart';

class StoryCard extends StatelessWidget {
  final String name;
  final String storyImage;
  final String profileImage;

  const StoryCard({
    super.key,
    required this.name,
    required this.storyImage,
    required this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Story Image
            Image.network(storyImage, fit: BoxFit.cover),

            // Profile Image
            Padding(
              padding: const EdgeInsets.only(top: 5, left: 5),
              child: Align(
                alignment: Alignment.topLeft,
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 15,
                    backgroundImage: NetworkImage(profileImage),
                  ),
                ),
              ),
            ),

            // User Name
            Padding(
              padding: const EdgeInsets.all(6),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
