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
// SHARED PROGRESS
// =====================================================

class AppProgress {
  static int totalXP = 0;

  static List<int> completedLessons = [
    0, // Money Basics
    0, // Budgeting
    0, // Saving
    0, // Credit
    0, // Investing
  ];

  static final List<String> sectionNames = [
    'Money Basics',
    'Budgeting',
    'Saving',
    'Credit',
    'Investing',
  ];

  static final List<IconData> sectionIcons = [
    Icons.account_balance_wallet,
    Icons.pie_chart,
    Icons.savings,
    Icons.credit_card,
    Icons.trending_up,
  ];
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

  // IMPORTANT:
  // LearnPage now gets its progress from AppProgress.
  // This prevents the progress from resetting when
  // navigating to another page.

  int get totalXP => AppProgress.totalXP;

  List<int> get completedLessons =>
      AppProgress.completedLessons;

  List<String> get sectionNames =>
      AppProgress.sectionNames;

  List<IconData> get sectionIcons =>
      AppProgress.sectionIcons;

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
        return 'Rupee Rookie';

      case 1:
        return 'Treasure Trooper';

      case 2:
        return 'Dollar Deputy';

      case 3:
        return 'Money Marshal';

      case 4:
        return 'Currency Captain';

      case 5:
        return 'Generational-Wealth General';

      default:
        return 'Rupee Rookie';
    }
  }

  // =====================================================
  // COMPLETE LESSON
  // =====================================================

  void completeLesson(
    int sectionIndex,
    int lessonIndex,
  ) {
    setState(() {

      // Don't give XP twice for the same lesson.
      if (lessonIndex <
          AppProgress.completedLessons[sectionIndex]) {
        return;
      }

      // Only allow the next lesson to be completed.
      if (lessonIndex ==
          AppProgress.completedLessons[sectionIndex]) {

        AppProgress.completedLessons[sectionIndex]++;

        AppProgress.totalXP += 10;
      }
    });
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {

    int completedSectionCount =
        completedLessons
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
                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      getRank(),

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight:
                            FontWeight.bold,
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
                      value:
                          completedSectionCount / 5,

                      backgroundColor:
                          Colors.white30,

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
                    fontWeight:
                        FontWeight.bold,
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

              for (
                int i = 0;
                i < sectionNames.length;
                i++
              )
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
    int completed =
        completedLessons[sectionIndex];

    bool sectionCompleted =
        completed == 10;

    // First section is unlocked.
    // Other sections unlock when the previous
    // section is completed.

    bool unlocked =
        sectionIndex == 0 ||
        completedLessons[sectionIndex - 1] == 10;

    return Column(
      children: [

        Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // =================================================
            // TIMELINE ICON
            // =================================================

            Column(
              children: [

                Container(
                  width: 55,
                  height: 55,

                  decoration:
                      BoxDecoration(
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

                    color:
                        sectionCompleted ||
                                unlocked
                            ? Colors.white
                            : Colors.grey,

                    size: 26,
                  ),
                ),

                // Vertical timeline line

                if (sectionIndex <
                    sectionNames.length - 1)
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
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    title,

                    style: TextStyle(
                      fontSize: 21,
                      fontWeight:
                          FontWeight.bold,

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
                        fontWeight:
                            FontWeight.bold,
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

                      style:
                          const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                  const SizedBox(height: 15),

                  // =================================================
                  // LESSONS
                  // =================================================

                  if (unlocked)
                    for (
                      int lesson = 0;
                      lesson < 10;
                      lesson++
                    )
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
    int completed =
        completedLessons[sectionIndex];

    bool isCompleted =
        lessonIndex < completed;

    bool isNextLesson =
        lessonIndex == completed;

    bool isLocked =
        lessonIndex > completed;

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
        margin:
            const EdgeInsets.only(
          bottom: 10,
        ),

        padding:
            const EdgeInsets.all(15),

        decoration:
            BoxDecoration(
          color: isCompleted
              ? Colors.green.shade100
              : isNextLesson
                  ? Colors.black
                  : Colors.grey.shade200,

          borderRadius:
              BorderRadius.circular(15),

          border: isNextLesson
              ? Border.all(
                  color: Colors.black,
                  width: 2,
                )
              : null,
        ),

        child: Row(
          children: [

            // =================================================
            // LESSON NUMBER / STATUS
            // =================================================

            Container(
              width: 35,
              height: 35,

              decoration:
                  BoxDecoration(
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

                            style:
                                const TextStyle(
                              color:
                                  Colors.black,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
              ),
            ),

            const SizedBox(width: 15),

            // =================================================
            // LESSON TITLE
            // =================================================

            Expanded(
              child: Text(
                'Lesson ${lessonIndex + 1}',

                style: TextStyle(
                  color: isNextLesson
                      ? Colors.white
                      : isLocked
                          ? Colors.grey
                          : Colors.black,

                  fontWeight:
                      FontWeight.bold,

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

                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// PROFILE PAGE
// =====================================================

class ProfilePage
    extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    // IMPORTANT:
    // ProfilePage uses the SAME progress data
    // as LearnPage.

    final List<int> completedLessons =
        AppProgress.completedLessons;

    final List<String> sectionNames =
        AppProgress.sectionNames;

    final List<IconData> sectionIcons =
        AppProgress.sectionIcons;

    int totalCompleted =
        completedLessons.reduce(
      (a, b) => a + b,
    );

    int totalLessons =
        sectionNames.length * 10;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',

          style: TextStyle(
            fontWeight:
                FontWeight.bold,
          ),
        ),

        backgroundColor:
            Colors.black,

        foregroundColor:
            Colors.white,
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          children: [

            // =================================================
            // PROFILE HEADER
            // =================================================

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                // PROFILE PICTURE + USERNAME

                Expanded(
                  flex: 1,

                  child: Column(
                    children: [

                      CircleAvatar(
                        radius: 50,

                        backgroundColor:
                            Colors.black,

                        child:
                            const Icon(
                          Icons.person,
                          size: 55,
                          color:
                              Colors.white,
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      const Text(
                        '@username',

                        style:
                            TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  width: 20,
                ),

                // BIO

                Expanded(
                  flex: 2,

                  child: Container(
                    padding:
                        const EdgeInsets.all(
                      16,
                    ),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.grey.shade100,

                      borderRadius:
                          BorderRadius.circular(
                        15,
                      ),
                    ),

                    child:
                        const Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          'Bio',

                          style:
                              TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        SizedBox(
                          height: 8,
                        ),

                        Text(
                          'Learning about money and building better financial habits.',

                          style:
                              TextStyle(
                            color:
                                Colors.grey,
                            fontSize:
                                15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 35,
            ),

            // =================================================
            // PROGRESS SUMMARY
            // =================================================

            Container(
              width: double.infinity,

              padding:
                  const EdgeInsets.all(20),

              decoration:
                  BoxDecoration(
                color: Colors.black,

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Lesson Progress',

                    style:
                        TextStyle(
                      color:
                          Colors.white,
                      fontSize:
                          22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Text(
                    '$totalCompleted / $totalLessons lessons completed',

                    style:
                        const TextStyle(
                      color:
                          Colors.white70,
                      fontSize:
                          15,
                    ),
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  LinearProgressIndicator(
                    value:
                        totalCompleted /
                            totalLessons,

                    backgroundColor:
                        Colors.white30,

                    color:
                        Colors.white,

                    minHeight: 8,
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Text(
                    '${AppProgress.totalXP} XP',

                    style:
                        const TextStyle(
                      color:
                          Colors.white,
                      fontWeight:
                          FontWeight.bold,
                      fontSize:
                          16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =================================================
            // SECTION PROGRESS
            // =================================================

            const Align(
              alignment:
                  Alignment.centerLeft,

              child: Text(
                'Your Lessons',

                style:
                    TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            // =================================================
            // INDIVIDUAL SECTION CARDS
            // =================================================

            for (
              int i = 0;
              i < sectionNames.length;
              i++
            )

              Container(
                margin:
                    const EdgeInsets.only(
                  bottom: 15,
                ),

                padding:
                    const EdgeInsets.all(
                  18,
                ),

                decoration:
                    BoxDecoration(
                  color:
                      Colors.grey.shade100,

                  borderRadius:
                      BorderRadius.circular(
                    18,
                  ),
                ),

                child: Row(
                  children: [

                    // =================================================
                    // SECTION ICON
                    // =================================================

                    Container(
                      width: 50,
                      height: 50,

                      decoration:
                          BoxDecoration(
                        shape:
                            BoxShape.circle,

                        color:
                            completedLessons[
                                        i] ==
                                    10
                                ? Colors.green
                                : Colors.black,
                      ),

                      child: Icon(
                        completedLessons[
                                    i] ==
                                10
                            ? Icons.check
                            : sectionIcons[
                                i],

                        color:
                            Colors.white,
                      ),
                    ),

                    const SizedBox(
                      width: 15,
                    ),

                    // =================================================
                    // SECTION NAME + PROGRESS
                    // =================================================

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            sectionNames[
                                i],

                            style:
                                const TextStyle(
                              fontSize:
                                  17,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                            height: 7,
                          ),

                          LinearProgressIndicator(
                            value:
                                completedLessons[
                                        i] /
                                    10,

                            backgroundColor:
                                Colors.grey
                                    .shade300,

                            color:
                                completedLessons[
                                            i] ==
                                        10
                                    ? Colors
                                        .green
                                    : Colors
                                        .black,
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          Text(
                            '${completedLessons[i]} / 10 lessons',

                            style:
                                const TextStyle(
                              color:
                                  Colors.grey,
                              fontSize:
                                  13,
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
    );
  }
}

// =====================================================
// TRACKER PAGE
// =====================================================

class TrackerPage
    extends StatelessWidget {
  const TrackerPage({super.key});

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tracker',

          style: TextStyle(
            fontWeight:
                FontWeight.bold,
          ),
        ),

        backgroundColor:
            Colors.black,

        foregroundColor:
            Colors.white,
      ),

      body: const Center(
        child: Text(
          'Financial Tracker',

          style:
              TextStyle(
            fontSize: 28,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
