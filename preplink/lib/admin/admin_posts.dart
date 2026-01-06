// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:preplink/admin/models/company.dart';
// import 'package:preplink/admin/models/post.dart';
// import 'package:preplink/admin/services/mock_admin_service.dart';
// // import '../../mode/ls/post.dart';


// class AdminPostsPage extends StatefulWidget {
//   @override
//   _AdminPostsPageState createState() => _AdminPostsPageState();
// }

// class _AdminPostsPageState extends State<AdminPostsPage> {
//   final _service = MockAdminService.instance;

//   @override
//   Widget build(BuildContext context) {
//     final posts = _service.getPosts();
//     final companies = {for (var c in _service.getCompanies()) c.id: c};

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Posts', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//         SizedBox(height: 12),
//         Expanded(
//           child: ListView.separated(
//             itemCount: posts.length,
//             separatorBuilder: (_, __) => Divider(),
//             itemBuilder: (ctx, i) {
//               final p = posts[i];
//               final comp = companies[p.companyId];
//               return ListTile(
//                 leading: Icon(Icons.article),
//                 title: Text(p.title),
//                 subtitle: Text('${comp?.name ?? "Unknown"} • ${describeEnum(p.status)}'),
//                 trailing: Wrap(spacing: 8, children: [
//                   if (p.status == PostStatus.pending)
//                     ElevatedButton(onPressed: () { _service.approvePost(p.id); setState(() {}); }, child: Text('Approve')),
//                   if (p.status == PostStatus.pending)
//                     OutlinedButton(onPressed: () { _service.rejectPost(p.id); setState(() {}); }, child: Text('Reject')),
//                   IconButton(icon: Icon(Icons.delete), onPressed: () { _service.deletePost(p.id); setState(() {}); }),
//                 ]),
//                 onTap: () => _showDetail(p, comp),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   void _showDetail(Post p, Company? comp) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text(p.title),
//         content: SingleChildScrollView(
//           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//             Text('Company: ${comp?.name ?? 'Unknown'}'),
//             SizedBox(height: 8),
//             Text('Description:'),
//             SizedBox(height: 6),
//             Text(p.description),
//             SizedBox(height: 12),
//             Text('Status: ${describeEnum(p.status)}'),
//           ]),
//         ),
//         actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close'))],
//       ),
//     );
//   }
// }