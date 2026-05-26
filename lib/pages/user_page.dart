import 'package:flutter/material.dart';
import 'package:pauseguitare/widgets/user/favorites_tab.dart';
import 'package:pauseguitare/widgets/user/notifications_tab.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            tabs: [
              Tab(icon: Icon(Icons.favorite), text: 'Favoris'),
              Tab(icon: Icon(Icons.notifications), text: 'Notifications'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                FavoritesTab(),
                NotificationsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
