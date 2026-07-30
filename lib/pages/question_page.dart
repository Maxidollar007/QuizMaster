import 'package:flutter/material.dart';
import 'package:todo_list_appflutter/widget/progress_bar_widget.dart';

class QuestionPage extends StatefulWidget {
  const QuestionPage({super.key});

  @override
  State<QuestionPage> createState() {
    return _QuestionPage();
  }
}

class _QuestionPage extends State<QuestionPage> {
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Quel est le widget pour afficher un texte ?',
      'options': ['Text', 'Row', 'Container', 'Scaffold'],
      'answer': 0,
    },
    {
      'question': 'Quel widget organise les enfants en colonne ?',
      'options': ['Row', 'Column', 'Stack', 'ListView'],
      'answer': 1,
    },
    {
      'question':
          'Quel widget permet de sélectionner une valeur dans une liste ?',
      'options': ['Slider', 'DropdownButton', 'Checkbox', 'Switch'],
      'answer': 1,
    },
  ];

  int currentIndex = 0;
  int? selectedIndex;
  bool answered = false;
  int score = 0;

  void selectOption(int index) {
    if (answered) return;
    setState(() {
      selectedIndex = index;
      answered = true;
      final correct = questions[currentIndex]['answer'] as int;
      if (selectedIndex == correct) score++;
    });
  }

  void nextQuestion() {
    if (!answered) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez sélectionner une réponse')),
      );
      return;
    }
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        selectedIndex = null;
        answered = false;
      });
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Quiz terminé'),
            content: Text('Votre score: $score / ${questions.length}'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Fermer'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext build) {
    final total = questions.length;
    final percent = ((currentIndex + 1) / total * 100).round();
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),
      appBar: AppBar(
        title: const Text(
          "QUIZ FLUTTER",
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 20.0),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            progessBar(
              'Question ${currentIndex + 1}/$total',
              Colors.amber,
              percent,
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurpleAccent.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Text(
                questions[currentIndex]['question'] as String,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.builder(
                itemCount: (questions[currentIndex]['options'] as List).length,
                itemBuilder: (context, index) {
                  final option =
                      questions[currentIndex]['options'][index] as String;
                  Color tileColor = Colors.white;
                  Color borderColor = Colors.grey.shade300;
                  if (answered) {
                    final correct = questions[currentIndex]['answer'] as int;
                    if (index == correct) {
                      tileColor = Colors.green[50]!;
                      borderColor = Colors.green;
                    }
                    if (selectedIndex == index && selectedIndex != correct) {
                      tileColor = Colors.red[50]!;
                      borderColor = Colors.red;
                    }
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                    child: Material(
                      color: tileColor,
                      borderRadius: BorderRadius.circular(14),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        onTap: () => selectOption(index),
                        leading: CircleAvatar(
                          backgroundColor: Colors.deepPurpleAccent.withOpacity(0.1),
                          foregroundColor: Colors.deepPurpleAccent,
                          radius: 20,
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        title: Text(
                          option,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(width: 1.2, color: borderColor),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: nextQuestion,
                style: ButtonStyle(
                  backgroundColor: const WidgetStatePropertyAll(
                    Colors.deepPurpleAccent,
                  ),
                  foregroundColor: const WidgetStatePropertyAll(Colors.white),
                  elevation: const WidgetStatePropertyAll(4),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  textStyle: const WidgetStatePropertyAll(
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                child: const Text("Suivant"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
