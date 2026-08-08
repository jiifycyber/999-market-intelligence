import 'package:flutter/material.dart';

import 'screens/dashboard.dart';

void main() {
  runApp(const MarketIntelligenceApp());
}

class MarketIntelligenceApp extends StatelessWidget {
  const MarketIntelligenceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '999 Market Intelligence',
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF070B17),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selected = 0;

  final pages = const [
    'Dashboard',
    'Leads',
    'CRM',
    'Marketing',
    'SEO',
    'Automation',
    'Communications',
    'AI Intelligence',
    'Analytics',
    'Admin',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MediaQuery.of(context).size.width < 900
          ? Drawer(child: _navigation())
          : null,
      body: SafeArea(
        child: Row(
          children: [
            if (MediaQuery.of(context).size.width >= 900)
              SizedBox(width: 250, child: _navigation()),
            Expanded(
              child: Column(
                children: [
                  _topBar(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: _dashboard(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navigation() {
    return Container(
      color: const Color(0xFF0D1326),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                CircleAvatar(radius: 28, child: Icon(Icons.radar, size: 30)),
                SizedBox(height: 12),
                Text(
                  '999 Market Intelligence',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'AI Growth Command Center',
                  style: TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return ListTile(
                  selected: selected == index,
                  leading: Icon(_icon(pages[index])),
                  title: Text(pages[index]),
                  onTap: () {
                    setState(() => selected = index);
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar() {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0B1020),
        border: Border(bottom: BorderSide(color: Colors.white12)),
      ),
      child: Row(
        children: [
          if (MediaQuery.of(context).size.width < 900)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
          Text(
            pages[selected],
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
          const CircleAvatar(child: Icon(Icons.person)),
        ],
      ),
    );
  }

  Widget _dashboard() {
    return const DashboardPage();
  }
}

IconData _icon(String page) {
  switch (page.toLowerCase()) {
    case 'dashboard':
      return Icons.dashboard_rounded;
    case 'leads':
      return Icons.groups_rounded;
    case 'crm':
      return Icons.account_tree_rounded;
    case 'marketing':
      return Icons.campaign_rounded;
    case 'seo':
      return Icons.search_rounded;
    case 'automation':
      return Icons.sync_rounded;
    case 'communications':
      return Icons.chat_rounded;
    case 'ai intelligence':
      return Icons.auto_awesome_rounded;
    case 'analytics':
      return Icons.analytics_rounded;
    case 'admin':
      return Icons.admin_panel_settings_rounded;
    case 'settings':
      return Icons.settings_rounded;
    default:
      return Icons.apps_rounded;
  }
}
