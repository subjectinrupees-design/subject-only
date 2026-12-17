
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

  static const navy = Color(0xFF171044);
  static const purple = Color(0xFF6500B9);
  static const gold = Color(0xFFFFD21F);
  static const pink = Color(0xFFFF72B6);

  final List<Map<String, dynamic>> subjects = [
    {'en':'General Studies','te':'జనరల్ స్టడీస్','icon':Icons.menu_book,'color':Colors.blue},
    {'en':'Mathematics','te':'గణితం','icon':Icons.calculate,'color':pink},
    {'en':'Reasoning','te':'రీజనింగ్','icon':Icons.psychology,'color':Colors.orange},
    {'en':'General Science','te':'జనరల్ సైన్స్','icon':Icons.science,'color':Colors.green},
    {'en':'English','te':'ఇంగ్లీష్','icon':Icons.translate,'color':purple},
    {'en':'Telangana GK','te':'తెలంగాణ జీకే','icon':Icons.location_city,'color':Colors.teal},
    {'en':'Current Affairs','te':'కరెంట్ అఫైర్స్','icon':Icons.newspaper,'color':pink},
    {'en':'Mock Tests','te':'మాక్ టెస్టులు','icon':Icons.quiz,'color':gold},
    {'en':'Indian History','te':'భారత చరిత్ర','icon':Icons.history_edu,'color':Colors.brown},
    {'en':'Indian Polity','te':'భారత రాజ్యాంగం','icon':Icons.account_balance,'color':Colors.indigo},
    {'en':'Geography','te':'భూగోళ శాస్త్రం','icon':Icons.public,'color':Colors.cyan},
    {'en':'Economics','te':'ఆర్థిక శాస్త్రం','icon':Icons.currency_rupee,'color':Colors.green},
    {'en':'Biology','te':'జీవశాస్త్రం','icon':Icons.biotech,'color':Colors.lightGreen},
    {'en':'Physics','te':'భౌతిక శాస్త్రం','icon':Icons.bolt,'color':Colors.deepOrange},
    {'en':'Chemistry','te':'రసాయన శాస్త్రం','icon':Icons.science,'color':Colors.purple},
  ];

  @override
  Widget build(BuildContext context) {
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
                        const Icon(Icons.menu_book_rounded,
                            color: pink, size: 42),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('SUBJECT ONLY',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold)),
                              Text("DON'T PANIC. GO SUPERSONIC!",
                                  style: TextStyle(
                                      color: gold,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(
                              () => isTelugu = !isTelugu),
                          icon: const Icon(Icons.language,
                              color: Colors.white),
                        ),
                        IconButton(
                          onPressed: () =>
                              setState(() => isDark = !isDark),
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
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text('STUDY • PRACTICE • CONQUER',
                        style: TextStyle(color: pink, fontSize: 12)),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    TextField(
                      onChanged: (value) => setState(() {
                        searchText = value.toLowerCase();
                      }),
                      decoration: InputDecoration(
                        hintText: isTelugu
                            ? 'విషయాలు వెతకండి...'
                            : 'Search subjects...',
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
                          const Icon(Icons.emoji_events,
                              color: gold, size: 45),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              isTelugu
                                  ? 'మీ అభ్యాసం ప్రారంభించండి'
                                  : 'Your Preparation Starts Here',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(isTelugu ? 'విషయాలు' : 'EXPLORE SUBJECTS',
                        style: const TextStyle(
                            fontSize: 19, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.45,
                      children: subjects.where((s) {
                        return (s['en'] as String)
                            .toLowerCase()
                            .contains(searchText);
                      }).map((s) {
                        return InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SubjectPage(
                                  title: isTelugu ? s['te'] : s['en'],
                                  color: s['color'],
                                  isTelugu: isTelugu,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: (s['color'] as Color)
                                    .withValues(alpha: 0.4),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(s['icon'],
                                    color: s['color'], size: 30),
                                const SizedBox(height: 7),
                                Text(
                                  isTelugu ? s['te'] : s['en'],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [purple, navy]),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Column(
                        children: [
                          Text("DON'T PANIC.",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20)),
                          Text('GO SUPERSONIC!',
                              style: TextStyle(
                                  color: gold,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 23)),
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

  String searchText = '';
}

class SubjectPage extends StatelessWidget {
  final String title;
  final Color color;
  final bool isTelugu;

  const SubjectPage({
    super.key,
    required this.title,
    required this.color,
    required this.isTelugu,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF171044),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.menu_book, size: 65, color: color),
              const SizedBox(height: 20),
              Text(title,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(
                isTelugu
                    ? 'అధ్యయన అంశాలు త్వరలో అందుబాటులో ఉంటాయి.'
                    : 'Study lessons and practice questions coming soon.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
