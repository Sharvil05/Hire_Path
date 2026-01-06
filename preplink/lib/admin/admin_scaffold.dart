import 'package:flutter/material.dart';
import 'package:preplink/admin/admin_routes.dart';

class AdminScaffold extends StatelessWidget {
  final Widget child;
  const AdminScaffold({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard'),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'logout') Navigator.pushReplacementNamed(context, AdminRoutes.login);
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'profile', child: Text('Profile')),
              PopupMenuItem(value: 'logout', child: Text('Logout')),
            ],
          )
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text('Admin'),
                accountEmail: Text('admin@example.com'),
                currentAccountPicture: CircleAvatar(child: Icon(Icons.admin_panel_settings)),
              ),
              ListTile(
                leading: Icon(Icons.dashboard),
                title: Text('Dashboard'),
                onTap: () => Navigator.pushReplacementNamed(context, AdminRoutes.dashboard),
              ),
              ListTile(
                leading: Icon(Icons.domain),
                title: Text('Companies'),
                onTap: () => Navigator.pushReplacementNamed(context, AdminRoutes.companies),
              ),
              ListTile(
                leading: Icon(Icons.article),
                title: Text('Posts'),
                onTap: () => Navigator.pushReplacementNamed(context, AdminRoutes.posts),
              ),
              ListTile(
                leading: Icon(Icons.people),
                title: Text('Users'),
                onTap: () => Navigator.pushReplacementNamed(context, AdminRoutes.users),
              ),
              ListTile(
                leading: Icon(Icons.report),
                title: Text('Reports'),
                onTap: () => Navigator.pushReplacementNamed(context, AdminRoutes.reports),
              ),
              Spacer(),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Settings'),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: child,
      ),
    );
  }
}