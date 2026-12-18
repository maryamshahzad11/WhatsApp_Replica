import 'package:flutter/material.dart';
import 'package:whatsapp_replica/widgets/story_card.dart';

class StatusView extends StatelessWidget {
  StatusView({super.key});

  final List<Map<String, dynamic>> storyList = [
    {
      "name": "Ali",
      "storyImage":
          "https://images.pexels.com/photos/36890282/pexels-photo-36890282.jpeg",
      "profileImage": "https://randomuser.me/api/portraits/men/1.jpg",
    },
    {
      "name": "Sara",
      "storyImage":
          "https://images.pexels.com/photos/30759931/pexels-photo-30759931.jpeg",
      "profileImage": "https://randomuser.me/api/portraits/women/2.jpg",
    },
    {
      "name": "Ahmed",
      "storyImage":
          "https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg",
      "profileImage": "https://randomuser.me/api/portraits/men/3.jpg",
    },
    {
      "name": "Hina",
      "storyImage":
          "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
      "profileImage": "https://randomuser.me/api/portraits/women/4.jpg",
    },
    {
      "name": "Bilal",
      "storyImage":
          "https://images.pexels.com/photos/733872/pexels-photo-733872.jpeg",
      "profileImage": "https://randomuser.me/api/portraits/men/5.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const ListTile(
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: Color(0xFF25D366),
            child: Icon(Icons.person, color: Colors.white),
          ),
          title: Text(
            "My status",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text("Tap to add status update"),
          trailing: Icon(Icons.add_circle, color: Color(0xFF25D366)),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Text(
            "Recent updates",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(
          height: 140,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            scrollDirection: Axis.horizontal,
            itemCount: storyList.length,
            itemBuilder: (context, index) {
              return StoryCard(
                name: storyList[index]["name"],
                storyImage: storyList[index]["storyImage"],
                profileImage: storyList[index]["profileImage"],
              );
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            "Channels",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
          ),
        ),
        const ListTile(
          leading: CircleAvatar(
            backgroundColor: Color(0xFF075E54),
            child: Icon(Icons.campaign, color: Colors.white),
          ),
          title: Text("Flutter Updates"),
          subtitle: Text("New Flutter tutorials and tips"),
        ),
      ],
    );
  }
}
