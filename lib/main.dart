import 'package:flutter/material.dart';
import 'package:whatsapp_replica/tabs/chart_view.dart';
import 'package:whatsapp_replica/tabs/status_view.dart';
import 'package:whatsapp_replica/tabs/calls_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  IconData get _fabIcon {
    switch (_tabController.index) {
      case 1:
        return Icons.camera_alt;
      case 2:
        return Icons.add_call;
      default:
        return Icons.message;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54),
        foregroundColor: Colors.white,
        title: const Text("WhatsApp"),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () {},
            tooltip: "Camera",
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
            tooltip: "Search",
          ),
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (_) => const [
              PopupMenuItem(value: "new_group", child: Text("New group")),
              PopupMenuItem(value: "settings", child: Text("Settings")),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          onTap: (_) => setState(() {}),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          indicatorSize: TabBarIndicatorSize.tab,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: "Chats"),
            Tab(text: "Status"),
            Tab(text: "Calls"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [const ChatView(), StatusView(), CallsView()],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF25D366),
        foregroundColor: Colors.white,
        onPressed: () {},
        child: Icon(_fabIcon),
      ),
    );
  }
}
