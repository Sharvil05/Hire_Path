// import 'package:flutter/material.dart';
// import 'package:preplink/admin/models/company.dart';
// import 'package:preplink/admin/services/mock_admin_service.dart';

// import 'package:uuid/uuid.dart';

// class AdminCompaniesPage extends StatefulWidget {
//   @override
//   _AdminCompaniesPageState createState() => _AdminCompaniesPageState();
// }

// class _AdminCompaniesPageState extends State<AdminCompaniesPage> {
//   final _service = MockAdminService.instance;
//   final _uuid = Uuid();

//   void _openAddEdit({Company? company}) {
//     final nameController = TextEditingController(text: company?.name ?? '');
//     final sectorController = TextEditingController(text: company?.sector ?? '');

//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text(company == null ? 'Add Company' : 'Edit Company'),
//         content: SingleChildScrollView(
//           child: Column(
//             children: [
//               TextField(controller: nameController, decoration: InputDecoration(labelText: 'Company Name')),
//               SizedBox(height: 12),
//               TextField(controller: sectorController, decoration: InputDecoration(labelText: 'Sector')),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
//           ElevatedButton(
//             onPressed: () {
//               final name = nameController.text.trim();
//               final sector = sectorController.text.trim();
//               if (name.isEmpty) return;
//               if (company == null) {
//                 _service.addCompany(Company(id: _uuid.v4(), name: name, sector: sector));
//               } else {
//                 _service.updateCompany(company.copyWith(name: name, sector: sector));
//               }
//               setState(() {});
//               Navigator.pop(context);
//             },
//             child: Text(company == null ? 'Add' : 'Save'),
//           )
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final companies = _service.getCompanies();
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//           Text('Companies', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//           ElevatedButton.icon(onPressed: () => _openAddEdit(), icon: Icon(Icons.add), label: Text('Add Company'))
//         ]),
//         SizedBox(height: 12),
//         Expanded(
//           child: ListView.separated(
//             itemCount: companies.length,
//             separatorBuilder: (_, __) => Divider(),
//             itemBuilder: (ctx, i) {
//               final c = companies[i];
//               return ListTile(
//                 leading: CircleAvatar(child: Text(c.name[0])),
//                 title: Text(c.name),
//                 subtitle: Text(c.sector),
//                 trailing: Row(mainAxisSize: MainAxisSize.min, children: [
//                   IconButton(icon: Icon(Icons.edit), onPressed: () => _openAddEdit(company: c)),
//                   IconButton(icon: Icon(Icons.delete), onPressed: () {
//                     _service.deleteCompany(c.id);
//                     setState(() {});
//                   }),
//                 ]),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }