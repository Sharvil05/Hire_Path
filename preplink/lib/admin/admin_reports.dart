// import 'package:flutter/material.dart';
// import 'package:preplink/admin/services/mock_admin_service.dart';


// class AdminReportsPage extends StatefulWidget {
//   @override
//   _AdminReportsPageState createState() => _AdminReportsPageState();
// }

// class _AdminReportsPageState extends State<AdminReportsPage> {
//   final _service = MockAdminService.instance;

//   @override
//   Widget build(BuildContext context) {
//     final reports = _service.getReports();
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Reports', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//         SizedBox(height: 12),
//         Expanded(
//           child: ListView.separated(
//             itemCount: reports.length,
//             separatorBuilder: (_, __) => Divider(),
//             itemBuilder: (ctx, i) {
//               final r = reports[i];
//               return ListTile(
//                 leading: Icon(Icons.report),
//                 title: Text('Report ${r.id}'),
//                 subtitle: Text('Post: ${r.postId} • By: ${r.reportedBy}\nReason: ${r.reason}'),
//                 isThreeLine: true,
//                 trailing: Row(mainAxisSize: MainAxisSize.min, children: [
//                   ElevatedButton(onPressed: () { _service.resolveReport(r.id); setState(() {}); }, child: Text('Resolve')),
//                 ]),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }