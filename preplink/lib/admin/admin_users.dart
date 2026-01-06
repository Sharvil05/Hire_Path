// import 'package:flutter/material.dart';
// import 'package:preplink/admin/services/mock_admin_service.dart';


// class AdminUsersPage extends StatefulWidget {
//   @override
//   _AdminUsersPageState createState() => _AdminUsersPageState();
// }

// class _AdminUsersPageState extends State<AdminUsersPage> {
//   final _service = MockAdminService.instance;

//   @override
//   Widget build(BuildContext context) {
//     final users = _service.getUsers();
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Users', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//         SizedBox(height: 12),
//         Expanded(
//           child: ListView.separated(
//             itemCount: users.length,
//             separatorBuilder: (_, __) => Divider(),
//             itemBuilder: (ctx, i) {
//               final u = users[i];
//               return ListTile(
//                 leading: CircleAvatar(child: Text(u.name[0])),
//                 title: Text(u.name),
//                 subtitle: Text('${u.email} • ${u.role}'),
//                 trailing: Wrap(spacing: 8, children: [
//                   IconButton(icon: Icon(u.active ? Icons.lock_open : Icons.lock), onPressed: () {
//                     final updated = u.copyWith(active: !u.active);
//                     _service.updateUser(updated);
//                     setState(() {});
//                   }),
//                   PopupMenuButton<String>(
//                     onSelected: (v) {
//                       final updated = u.copyWith(role: v);
//                       _service.updateUser(updated);
//                       setState(() {});
//                     },
//                     itemBuilder: (_) => [
//                       PopupMenuItem(value: 'User', child: Text('User')),
//                       PopupMenuItem(value: 'Moderator', child: Text('Moderator')),
//                       PopupMenuItem(value: 'Admin', child: Text('Admin')),
//                     ],
//                   )
//                 ]),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }