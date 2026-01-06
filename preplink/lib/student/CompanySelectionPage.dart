

import 'package:flutter/material.dart';
import 'package:preplink/student/QuizPage.dart';

class CompanySelectionPage extends StatelessWidget {
  const CompanySelectionPage({super.key});

  final List<String> companies = const [
    "TCS",
    "Infosys",
    "Google",
    "Amazon",
    "Microsoft",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Company Quiz"),
        backgroundColor: const Color(0xFF00695C),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.builder(
          itemCount: companies.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(
                  Icons.business,
                  color: const Color(0xFF00695C),
                ),
                title: Text(
                  companies[index],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuizPage(companyName: companies[index]),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
