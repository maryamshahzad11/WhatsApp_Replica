import 'package:flutter/material.dart';
import 'package:whatsapp_replica/screens/chat_detail_page.dart';
import 'package:whatsapp_replica/widgets/chat_list.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final List<Map<String, dynamic>> chatList = [
    {
      "name": "Noor",
      "lastMessage": "Homework complete ho gaya?",
      "time": "7:10 p.m",
      "unreadCount": 3,
      "imageUrl": "https://randomuser.me/api/portraits/women/11.jpg",
      "status": "online",
    },
    {
      "name": "Areeb",
      "lastMessage": "Main abhi aa raha hoon",
      "time": "6:45 p.m",
      "unreadCount": 1,
      "imageUrl": "https://randomuser.me/api/portraits/men/12.jpg",
      "status": "last seen today at 6:45 p.m",
    },
    {
      "name": "Maham",
      "lastMessage": "Presentation ready hai",
      "time": "6:00 p.m",
      "unreadCount": 0,
      "imageUrl": "https://randomuser.me/api/portraits/women/13.jpg",
      "status": "last seen today at 6:00 p.m",
    },
    {
      "name": "Shayan",
      "lastMessage": "Check your email",
      "time": "5:25 p.m",
      "unreadCount": 5,
      "imageUrl": "https://randomuser.me/api/portraits/men/14.jpg",
      "status": "last seen today at 5:25 p.m",
    },
    {
      "name": "Esha",
      "lastMessage": "Thank you so much 😊",
      "time": "4:50 p.m",
      "unreadCount": 2,
      "imageUrl": "https://randomuser.me/api/portraits/women/15.jpg",
      "status": "last seen today at 4:50 p.m",
    },
    {
      "name": "Huzaifa",
      "lastMessage": "Class kab start hogi?",
      "time": "4:10 p.m",
      "unreadCount": 7,
      "imageUrl": "https://randomuser.me/api/portraits/men/16.jpg",
      "status": "last seen today at 4:10 p.m",
    },
    {
      "name": "Anaya",
      "lastMessage": "Mujhe notes send kar do",
      "time": "3:30 p.m",
      "unreadCount": 4,
      "imageUrl": "https://randomuser.me/api/portraits/women/17.jpg",
      "status": "last seen yesterday",
    },
    {
      "name": "Rayyan",
      "lastMessage": "Game tonight?",
      "time": "2:55 p.m",
      "unreadCount": 0,
      "imageUrl": "https://randomuser.me/api/portraits/men/18.jpg",
      "status": "last seen yesterday",
    },
    {
      "name": "Mehak",
      "lastMessage": "Kal milte hain",
      "time": "2:15 p.m",
      "unreadCount": 6,
      "imageUrl": "https://randomuser.me/api/portraits/women/19.jpg",
      "status": "last seen yesterday",
    },
    {
      "name": "Zayan",
      "lastMessage": "Code run ho gaya",
      "time": "1:40 p.m",
      "unreadCount": 1,
      "imageUrl": "https://randomuser.me/api/portraits/men/20.jpg",
      "status": "last seen yesterday",
    },
    {
      "name": "Laiba",
      "lastMessage": "Okay done 👍",
      "time": "12:20 p.m",
      "unreadCount": 0,
      "imageUrl": "https://randomuser.me/api/portraits/women/21.jpg",
      "status": "last seen Monday",
    },
    {
      "name": "Fahad",
      "lastMessage": "Zoom link bhej do",
      "time": "11:45 a.m",
      "unreadCount": 9,
      "imageUrl": "https://randomuser.me/api/portraits/men/22.jpg",
      "status": "last seen Monday",
    },
    {
      "name": "Kinza",
      "lastMessage": "Good morning ☀️",
      "time": "10:30 a.m",
      "unreadCount": 2,
      "imageUrl": "https://randomuser.me/api/portraits/women/23.jpg",
      "status": "last seen Monday",
    },
    {
      "name": "Rehan",
      "lastMessage": "Assignment upload kar diya",
      "time": "9:15 a.m",
      "unreadCount": 8,
      "imageUrl": "https://randomuser.me/api/portraits/men/24.jpg",
      "status": "last seen Sunday",
    },
    {
      "name": "Dua",
      "lastMessage": "See you tomorrow",
      "time": "8:00 a.m",
      "unreadCount": 999,
      "imageUrl": "https://randomuser.me/api/portraits/women/25.jpg",
      "status": "last seen Sunday",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chatList.length,
      itemBuilder: (_, i) {
        return ChatList(
          name: chatList[i]["name"],
          lastMessage: chatList[i]["lastMessage"],
          time: chatList[i]["time"],
          unreadCount: chatList[i]["unreadCount"],
          imageUrl: chatList[i]["imageUrl"],
          onTap: () {
            setState(() {
              chatList[i]["unreadCount"] = 0;
            });

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatDetailPage(
                  name: chatList[i]["name"],
                  imageUrl: chatList[i]["imageUrl"],
                  lastMessage: chatList[i]["lastMessage"],
                  status: chatList[i]["status"],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
