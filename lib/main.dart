import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

// =====================================================
// MAIN APP
// =====================================================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    LearnPage(),
    ProgressPage(),
    ProfilePage(),
    TrackerPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,

        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Learn',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Progress',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.watch),
            label: 'Tracker',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// LEARN PAGE
// =====================================================

class LearnPage extends StatefulWidget {
  const LearnPage({super.key});

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  int totalXP = 0;

  // Number of completed lessons in each section.
  List<int> completedLessons = [
    0, // Money Basics
    0, // Budgeting
    0, // Saving
    0, // Credit
    0, // Investing
  ];

  final List<String> sectionNames = [
    'Money Basics',
    'Budgeting',
    'Saving',
    'Credit',
    'Investing',
  ];

  final List<IconData> sectionIcons = [
    Icons.account_balance_wallet,
    Icons.pie_chart,
    Icons.savings,
    Icons.credit_card,
    Icons.trending_up,
  ];

  // =====================================================
  // RANK SYSTEM
  // =====================================================

  String getRank() {
    int completedSections = 0;

    for (int lessons in completedLessons) {
      if (lessons == 10) {
        completedSections++;
      }
    }

    switch (completedSections) {
      case 0:
        return 'Financial Rookie';
      case 1:
        return 'Cash Trooper';
      case 2:
        return 'Currency Deputy';
      case 3:
        return 'Money Marshal';
      case 4:
        return 'Finance Captain';
      case 5:
        return 'Financial Master';
      default:
        return 'Financial Rookie';
    }
  }

  // =====================================================
  // COMPLETE LESSON
  // =====================================================

  void completeLesson(int sectionIndex, int lessonIndex) {
    setState(() {
      // Don't give XP twice for the same lesson.
      if (lessonIndex < completedLessons[sectionIndex]) {
        return;
      }

      // Only allow the next lesson to be completed.
      if (lessonIndex == completedLessons[sectionIndex]) {
        completedLessons[sectionIndex]++;
        totalXP += 10;
      }
    });
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    int completedSectionCount = completedLessons
        .where((lessons) => lessons == 10)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'JACT',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.black,
        foregroundColor: Colors.white,

        actions: [
          const Icon(Icons.local_fire_department),
          const SizedBox(width: 8),

          Text(
            '$totalXP XP',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 20),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              // =================================================
              // RANK CARD
              // =================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      getRank(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '$totalXP XP',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 15),

                    LinearProgressIndicator(
                      value: completedSectionCount / 5,
                      backgroundColor: Colors.white30,
                      color: Colors.white,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      '$completedSectionCount / 5 sections completed',
                      style: const TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Learn Finance',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Complete each lesson to continue your journey.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // =================================================
              // TIMELINE
              // =================================================

              for (int i = 0; i < sectionNames.length; i++)
                buildSection(
                  i,
                  sectionNames[i],
                  sectionIcons[i],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // SECTION
  // =====================================================

  Widget buildSection(
    int sectionIndex,
    String title,
    IconData icon,
  ) {
    int completed = completedLessons[sectionIndex];

    bool sectionCompleted = completed == 10;

    // First section is unlocked.
    // Other sections unlock when the previous section is completed.
    bool unlocked = sectionIndex == 0 ||
        completedLessons[sectionIndex - 1] == 10;

    return Column(
      children: [
        // Timeline line
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // =================================================
            // TIMELINE ICON
            // =================================================

            Column(
              children: [
                Container(
                  width: 55,
                  height: 55,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    color: sectionCompleted
                        ? Colors.green
                        : unlocked
                            ? Colors.black
                            : Colors.grey.shade300,
                  ),

                  child: Icon(
                    sectionCompleted
                        ? Icons.check
                        : icon,

                    color: sectionCompleted || unlocked
                        ? Colors.white
                        : Colors.grey,

                    size: 26,
                  ),
                ),

                // Vertical timeline line
                if (sectionIndex < sectionNames.length - 1)
                  Container(
                    width: 4,
                    height: 400,
                    color: sectionCompleted
                        ? Colors.green
                        : Colors.grey.shade300,
                  ),
              ],
            ),

            const SizedBox(width: 18),

            // =================================================
            // SECTION CONTENT
            // =================================================

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,

                      color: unlocked
                          ? Colors.black
                          : Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 5),

                  if (sectionCompleted)
                    const Text(
                      'Section Completed!',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  else if (!unlocked)
                    const Text(
                      'Complete the previous section to unlock.',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    )
                  else
                    Text(
                      '$completed / 10 lessons completed',
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                  const SizedBox(height: 15),

                  // =================================================
                  // LESSONS
                  // =================================================

                  if (unlocked)
                    for (int lesson = 0; lesson < 10; lesson++)
                      buildLesson(
                        sectionIndex,
                        lesson,
                      ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // =====================================================
  // INDIVIDUAL LESSON
  // =====================================================

  Widget buildLesson(
    int sectionIndex,
    int lessonIndex,
  ) {
    int completed = completedLessons[sectionIndex];

    bool isCompleted = lessonIndex < completed;

    bool isNextLesson = lessonIndex == completed;

    bool isLocked = lessonIndex > completed;

    return GestureDetector(
      onTap: isNextLesson
          ? () {
              completeLesson(
                sectionIndex,
                lessonIndex,
              );
            }
          : null,

      child: Container(
        margin: const EdgeInsets.only(bottom: 10),

        padding: const EdgeInsets.all(15),

        decoration: BoxDecoration(
          color: isCompleted
              ? Colors.green.shade100
              : isNextLesson
                  ? Colors.black
                  : Colors.grey.shade200,

          borderRadius: BorderRadius.circular(15),

          border: isNextLesson
              ? Border.all(
                  color: Colors.black,
                  width: 2,
                )
              : null,
        ),

        child: Row(
          children: [
            // Lesson number / status
            Container(
              width: 35,
              height: 35,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: isCompleted
                    ? Colors.green
                    : isNextLesson
                        ? Colors.white
                        : Colors.grey.shade300,
              ),

              child: Center(
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 20,
                      )
                    : isLocked
                        ? const Icon(
                            Icons.lock,
                            color: Colors.grey,
                            size: 17,
                          )
                        : Text(
                            '${lessonIndex + 1}',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
              ),
            ),

            const SizedBox(width: 15),

            // Lesson title
            Expanded(
              child: Text(
                'Lesson ${lessonIndex + 1}',
                style: TextStyle(
                  color: isNextLesson
                      ? Colors.white
                      : isLocked
                          ? Colors.grey
                          : Colors.black,

                  fontWeight: FontWeight.bold,

                  fontSize: 16,
                ),
              ),
            ),

            // XP
            Text(
              '+10 XP',
              style: TextStyle(
                color: isNextLesson
                    ? Colors.white70
                    : Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// PROGRESS PAGE
// =====================================================

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Progress',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),

      body: const Center(
        child: Text(
          'Your Progress',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// =====================================================
// PROFILE PAGE
// =====================================================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),

      body: const Center(
        child: Text(
          'Your Profile',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// =====================================================
// TRACKER PAGE
// =====================================================

class TrackerPage extends StatelessWidget {
  const TrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tracker',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),

      body: const Center(
        child: Text(
          'Financial Tracker',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
