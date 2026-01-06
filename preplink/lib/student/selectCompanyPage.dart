import 'package:flutter/material.dart';
import 'package:preplink/student/QuizPage.dart';

class SelectCompanyPage extends StatelessWidget {
  const SelectCompanyPage({Key? key}) : super(key: key);

  final List<String> companies = const ["TCS", "Infosys", "Google"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Company Quiz"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        itemCount: companies.length,
        itemBuilder: (context, index) {
          final company = companies[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(company, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizPage(companyName: company),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
