import 'package:flutter/material.dart';

class CallsView extends StatelessWidget {
  CallsView({super.key});

  final List<Map<String, dynamic>> calls = [
    {
      "name": "Noor",
      "time": "Today, 7:10 p.m",
      "incoming": true,
      "missed": false,
    },
    {
      "name": "Areeb",
      "time": "Yesterday, 6:45 p.m",
      "incoming": false,
      "missed": true,
    },
    {
      "name": "Maham",
      "time": "Yesterday, 3:20 p.m",
      "incoming": true,
      "missed": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, index) {
        final call = calls[index];
        final missed = call["missed"] as bool;

        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.grey.shade300,
            child: Text(
              (call["name"] as String)[0],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          title: Text(
            call["name"] as String,
            style: TextStyle(
              color: missed ? Colors.red : Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Row(
            children: [
              Icon(
                call["incoming"] as bool
                    ? Icons.call_received
                    : Icons.call_made,
                size: 16,
                color: missed ? Colors.red : Colors.grey,
              ),
              const SizedBox(width: 4),
              Text(call["time"] as String),
            ],
          ),
          trailing: IconButton(
            icon: const Icon(Icons.call, color: Color(0xFF075E54)),
            onPressed: () {},
          ),
        );
      },
    );
  }
}
