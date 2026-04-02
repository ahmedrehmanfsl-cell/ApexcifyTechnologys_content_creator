import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const QuoteApp());
}

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const QuotePage(),
    );
  }
}

class QuotePage extends StatefulWidget {
  const QuotePage({super.key});

  @override
  State<QuotePage> createState() => _QuotePageState();
}

class _QuotePageState extends State<QuotePage> {
  final List<Map<String, String>> quotes = [
    {
      'text': 'Success is the sum of small efforts repeated day in and day out.',
      'author': 'Robert Collier',
    },
    {
      'text': 'Believe you can and you are halfway there.',
      'author': 'Theodore Roosevelt',
    },
    {
      'text': 'Do something today that your future self will thank you for.',
      'author': 'Unknown',
    },
    {
      'text': 'The harder you work for something, the greater you will feel when you achieve it.',
      'author': 'Unknown',
    },
    {
      'text': 'Dream big, stay positive, work hard, and enjoy the journey.',
      'author': 'Uriah Hall',
    },
  ];

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    showRandomQuote();
  }

  void showRandomQuote() {
    setState(() {
      int newIndex;
      do {
        newIndex = Random().nextInt(quotes.length);
      } while (newIndex == currentIndex && quotes.length > 1);

      currentIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuote = quotes[currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Random Quote Generator'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '"${currentQuote['text']}"',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '- ${currentQuote['author']}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: showRandomQuote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D47A1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                  ),
                  child: const Text(
                    'New Quote',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}