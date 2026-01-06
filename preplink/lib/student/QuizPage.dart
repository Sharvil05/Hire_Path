
import 'package:flutter/material.dart';
import 'package:preplink/student/ExperiencesPage.dart';
import 'package:preplink/student/NotesPage.dart';
import 'package:preplink/student/SessionPage.dart';

class QuizPage extends StatefulWidget {
  final String companyName;

  const QuizPage({super.key, required this.companyName});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;
  int? selectedOptionIndex; // track selected answer index
  bool answered = false; // track if question already answered

  final Map<String, List<Map<String, dynamic>>> companyQuizzes = {
    "TCS": [
      {
        "question": "What is TCS Aptitude test duration?",
        "options": ["60 minutes", "90 minutes", "120 minutes", "45 minutes"],
        "answer": "90 minutes",
      },
      {
        "question": "TCS interview has how many rounds?",
        "options": ["1", "2", "3", "4"],
        "answer": "3",
      },
      {
        "question": "Which of these is NOT a division of TCS?",
        "options": ["TCS iON", "TCS Digital", "TCS Infra", "TCS BPS"],
        "answer": "TCS Infra",
      },
      {
        "question": "TCS is a subsidiary of which Indian conglomerate?",
        "options": ["Reliance Group", "Aditya Birla Group", "Tata Group", "Mahindra Group"],
        "answer": "Tata Group",
      },
      {
        "question": "TCS campus placement eligibility criteria include:",
        "options": ["No backlog", "Minimum 60% in academics", "Both", "None"],
        "answer": "Both",
      },
      {
        "question": "TCS Ninja hiring test mainly evaluates:",
        "options": ["Programming", "Aptitude", "Communication", "All of the above"],
        "answer": "All of the above",
      },
    ],
    "Infosys": [
      {
        "question": "Who is the co-founder of Infosys?",
        "options": ["Azim Premji", "N. R. Narayana Murthy", "Mukesh Ambani", "Shiv Nadar"],
        "answer": "N. R. Narayana Murthy",
      },
      {
        "question": "The Infosys Aptitude section primarily focuses on:",
        "options": ["Verbal Ability", "Data Interpretation", "Logical Reasoning", "All of the above"],
        "answer": "All of the above",
      },
      {
        "question": "Infosys entry-level coding test is conducted on:",
        "options": ["HackerRank", "Codility", "Custom Portal", "LeetCode"],
        "answer": "Custom Portal",
      },
    ],
    "Google": [
      {
        "question": "Google's programming challenge is commonly known as:",
        "options": ["Hash Code", "Kick Start", "Code Jam", "Google Code"],
        "answer": "Code Jam",
      },
      {
        "question": "The primary focus of a Google behavioural interview (Googliness) is on:",
        "options": ["Technical depth", "Leadership and problem-solving", "Cultural fit and teamwork", "Coding speed"],
        "answer": "Cultural fit and teamwork",
      },
      {
        "question": "Google onsite interviews typically have how many rounds?",
        "options": ["3", "4", "5", "6"],
        "answer": "4",
      },
    ],
    "Amazon": [
      {
        "question": "How many Amazon Leadership Principles are there?",
        "options": ["10", "12", "14", "16"],
        "answer": "16",
      },
      {
        "question": "Which phase is crucial for the Amazon SDE interview process?",
        "options": ["System Design", "HR Round", "Written Test", "Group Discussion"],
        "answer": "System Design",
      },
      {
        "question": "Amazon coding interview primarily evaluates:",
        "options": ["Data Structures", "Algorithms", "Both", "System Design"],
        "answer": "Both",
      },
    ],
    "Microsoft": [
      {
        "question": "Microsoft's online coding test platform is often hosted on:",
        "options": ["HackerRank", "CodeChef", "LeetCode", "Custom Microsoft platform"],
        "answer": "HackerRank",
      },
      {
        "question": "What does the 'S' stand for in Microsoft's initial 'SWE' hiring title?",
        "options": ["Software", "System", "Senior", "Security"],
        "answer": "Software",
      },
      {
        "question": "Microsoft interviews focus on which type of problem solving?",
        "options": ["Coding", "Design", "Behavioral", "All of the above"],
        "answer": "All of the above",
      },
    ],
  };

  int _currentIndex = 2;

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);

    if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ExperiencesPage()),
      );
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SessionPage()),
      );
    } else if (index == 4) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const NotesPage()),
      );
    }
  }

  void selectAnswer(String selectedAnswer, String correctAnswer, int index) {
    if (answered) return;

    setState(() {
      selectedOptionIndex = index;
      answered = true;

      if (selectedAnswer == correctAnswer) {
        score++;
      }
    });
  }

  void nextQuestion(int totalQuestions) {
    if (currentQuestion < totalQuestions - 1) {
      setState(() {
        currentQuestion++;
        answered = false;
        selectedOptionIndex = null;
      });
    } else {
      setState(() {
        currentQuestion++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!companyQuizzes.containsKey(widget.companyName)) {
      return Scaffold(
        appBar: AppBar(title: const Text("Quiz")),
        body: const Center(
          child: Text(
            "No quiz found for this company",
            style: TextStyle(fontSize: 18),
          ),
        ),
        bottomNavigationBar: _buildBottomNavBar(),
      );
    }

    final questions = companyQuizzes[widget.companyName]!;

    // Quiz finished
    if (currentQuestion >= questions.length) {
      return Scaffold(
        appBar: AppBar(title: Text("${widget.companyName} Quiz Result")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, color: Colors.amber, size: 80),
              const SizedBox(height: 20),
              const Text(
                "Quiz Completed!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "Your Score: $score / ${questions.length}",
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    currentQuestion = 0;
                    score = 0;
                    selectedOptionIndex = null;
                    answered = false;
                  });
                },
                child: const Text("Restart Quiz"),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNavBar(),
      );
    }

    final q = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(title: Text("${widget.companyName} Quiz")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${currentQuestion + 1}/${questions.length}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(q["question"], style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ...List.generate((q["options"] as List).length, (index) {
              final option = q["options"][index];
              final correctAnswer = q["answer"];

              Color? color;
              if (answered) {
                if (index == selectedOptionIndex) {
                  color = (option == correctAnswer) ? Colors.green : Colors.red;
                } else if (option == correctAnswer) {
                  color = Colors.green[100];
                }
              }

              return Card(
                color: color,
                child: ListTile(
                  title: Text(option),
                  onTap: () => selectAnswer(option, correctAnswer, index),
                ),
              );
            }),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: answered ? () => nextQuestion(questions.length) : null,
                child: Text(
                  currentQuestion < questions.length - 1 ? "Next Question" : "Finish Quiz",
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF00695C),
      currentIndex: _currentIndex,
      onTap: _onTabTapped,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey[400],
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.article), label: "Experiences"),
        BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Quiz"),
        BottomNavigationBarItem(icon: Icon(Icons.video_call), label: "Session"),
        BottomNavigationBarItem(icon: Icon(Icons.note), label: "Notes"),
      ],
    );
  }
}
