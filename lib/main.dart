import 'package:flutter/material.dart';

void main() {
  runApp(const SubjectOnlyApp());
}

class SubjectOnlyApp extends StatefulWidget {
  const SubjectOnlyApp({super.key});

  @override
  State<SubjectOnlyApp> createState() => _SubjectOnlyAppState();
}

class _SubjectOnlyAppState extends State<SubjectOnlyApp> {
  bool isDark = false;
  bool isTelugu = false;

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF171044);
    const purple = Color(0xFF6500B9);
    const gold = Color(0xFFFFD21F);
    const pink = Color(0xFFFF72B6);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SUBJECT ONLY',
      theme: ThemeData(
        useMaterial3: true,
        brightness: isDark ? Brightness.dark : Brightness.light,
        colorSchemeSeed: purple,
        scaffoldBackgroundColor:
            isDark ? const Color(0xFF100D20) : const Color(0xFFF8F5FF),
      ),
      home: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: const BoxDecoration(
                  color: navy,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(28),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.menu_book_rounded,
                          color: pink,
                          size: 42,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'SUBJECT ONLY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "DON'T PANIC. GO SUPERSONIC!",
                                style: TextStyle(
                                  color: gold,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() => isTelugu = !isTelugu);
                          },
                          icon: const Icon(
                            Icons.language,
                            color: Colors.white,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() => isDark = !isDark);
                          },
                          icon: Icon(
                            isDark ? Icons.light_mode : Icons.dark_mode,
                            color: gold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      isTelugu ? 'నమస్కారం అభ్యర్థి!' : 'Hello, Aspirant!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'STUDY  •  PRACTICE  •  CONQUER',
                      style: TextStyle(color: pink, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: isTelugu
                            ? 'విషయాలు వెతకండి...'
                            : 'Search subjects and topics...',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: navy,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.emoji_events,
                            color: gold,
                            size: 45,
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isTelugu
                                      ? 'మీ అభ్యాసం ప్రారంభించండి'
                                      : 'Your Preparation Starts Here',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  'Dream Big. Prepare Hard.',
                                  style: TextStyle(color: pink),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      isTelugu ? 'విషయాలు' : 'EXPLORE SUBJECTS',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 14),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.55,
                      children: [
                        subjectCard(context, 'General Studies',
                            'జనరల్ స్టడీస్', Icons.menu_book, Colors.blue),
                        subjectCard(context, 'Mathematics',
                            'గణితం', Icons.calculate, pink),
                        subjectCard(context, 'Reasoning',
                            'రీజనింగ్', Icons.psychology, Colors.orange),
                        subjectCard(context, 'General Science',
                            'జనరల్ సైన్స్', Icons.science, Colors.green),
                        subjectCard(context, 'English',
                            'ఇంగ్లీష్', Icons.translate, purple),
                        subjectCard(context, 'Telangana GK',
                            'తెలంగాణ జీకే', Icons.location_city, Colors.teal),
                        subjectCard(context, 'Current Affairs',
                            'కరెంట్ అఫైర్స్', Icons.newspaper, pink),
                        subjectCard(context, 'Mock Tests',
                            'మాక్ టెస్టులు', Icons.quiz, gold),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [purple, navy],
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            "DON'T PANIC.",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            'GO SUPERSONIC!',
                            style: TextStyle(
                              color: gold,
                              fontWeight: FontWeight.bold,
                              fontSize: 23,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget subjectCard(
  BuildContext context,
  String english,
  String telugu,
  IconData icon,
  Color color,
) {
  return Builder(
    builder: (context) {
      return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$english section selected!'),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: color.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(height: 7),
              Text(
                english,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

