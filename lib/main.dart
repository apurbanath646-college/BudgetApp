
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// =====================================================
// SHARED APP DATA
// =====================================================

class AppProgress {
  static int totalXP = 0;

  static List<int> completedLessons = [0, 0, 0, 0, 0];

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

  static String get rank {
    int completed = completedLessons.where((x) => x == 10).length;

    return [
      'Rupee Rookie',
      'Peso Police',
      'Dollar Deputy',
      'Mulah Marshal',
      'Crypto Captain',
      'Wallstreet Warlord',
    ][completed];
  }
}

class AppFinance {
  static double weeklyEarnings = 0;
  static double checkingBalance = 0;
  static double savingsBalance = 0;
  static List<String> transactionHistory = [];
}

class AppProfile {
  static String username = 'username';
  static String bio =
      'Learning about money and building better financial habits.';
}

// =====================================================
// MAIN NAVIGATION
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
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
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
// LEARN PAGE
// =====================================================

class LearnPage extends StatefulWidget {
  const LearnPage({super.key});

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  void completeLesson(int section, int lesson) {
    setState(() {
      if (lesson == AppProgress.completedLessons[section]) {
        AppProgress.completedLessons[section]++;
        AppProgress.totalXP += 10;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    int completedSections =
        AppProgress.completedLessons.where((x) => x == 10).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'JACT',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          const Icon(Icons.local_fire_department),
          const SizedBox(width: 8),
          Text('${AppProgress.totalXP} XP'),
          const SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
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
                    AppProgress.rank,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${AppProgress.totalXP} XP',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 15),
                  LinearProgressIndicator(
                    value: completedSections / 5,
                    backgroundColor: Colors.white30,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$completedSections / 5 sections completed',
                    style: const TextStyle(color: Colors.white70),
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
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
            ),
            const SizedBox(height: 25),
            for (int i = 0; i < 5; i++)
              buildSection(i),
          ],
        ),
      ),
    );
  }

  Widget buildSection(int index) {
    int completed = AppProgress.completedLessons[index];
    bool unlocked =
        index == 0 || AppProgress.completedLessons[index - 1] == 10;

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: completed == 10
                        ? Colors.green
                        : unlocked
                            ? Colors.black
                            : Colors.grey.shade300,
                  ),
                  child: Icon(
                    completed == 10
                        ? Icons.check
                        : AppProgress.sectionIcons[index],
                    color: completed == 10 || unlocked
                        ? Colors.white
                        : Colors.grey,
                  ),
                ),
                if (index < 4)
                  Container(
                    width: 4,
                    height: 400,
                    color: completed == 10
                        ? Colors.green
                        : Colors.grey.shade300,
                  ),
              ],
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppProgress.sectionNames[index],
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: unlocked ? Colors.black : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    completed == 10
                        ? 'Section Completed!'
                        : unlocked
                            ? '$completed / 10 lessons completed'
                            : 'Complete the previous section to unlock.',
                    style: TextStyle(
                      color: completed == 10
                          ? Colors.green
                          : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 15),
                  if (unlocked)
                    for (int lesson = 0; lesson < 10; lesson++)
                      buildLesson(index, lesson),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildLesson(int section, int lesson) {
    int completed = AppProgress.completedLessons[section];
    bool isCompleted = lesson < completed;
    bool isNext = lesson == completed;
    bool isLocked = lesson > completed;

    return GestureDetector(
      onTap: isNext ? () => completeLesson(section, lesson) : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isCompleted
              ? Colors.green.shade100
              : isNext
                  ? Colors.black
                  : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(15),
          border: isNext
              ? Border.all(color: Colors.black, width: 2)
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? Colors.green
                    : isNext
                        ? Colors.white
                        : Colors.grey.shade300,
              ),
              child: Center(
                child: isCompleted
                    ? const Icon(Icons.check, color: Colors.white)
                    : isLocked
                        ? const Icon(Icons.lock, color: Colors.grey)
                        : Text(
                            '${lesson + 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                'Lesson ${lesson + 1}',
                style: TextStyle(
                  color: isNext
                      ? Colors.white
                      : isLocked
                          ? Colors.grey
                          : Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            Text(
              '+10 XP',
              style: TextStyle(
                color: isNext ? Colors.white70 : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 13,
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

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String money(double amount) => '\$${amount.toStringAsFixed(2)}';

  // EDIT PROFILE

  Future<void> editProfile() async {
    final usernameController =
        TextEditingController(text: AppProfile.username);
    final bioController =
        TextEditingController(text: AppProfile.bio);

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Edit Profile',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: usernameController,
                  maxLength: 20,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    prefixText: '@',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: bioController,
                  maxLength: 120,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Bio',
                    hintText: 'Tell people a little about yourself...',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                String username =
                    usernameController.text.trim().replaceAll('@', '');
                String bio = bioController.text.trim();

                if (username.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Username cannot be empty.'),
                    ),
                  );
                  return;
                }

                setState(() {
                  AppProfile.username = username;
                  AppProfile.bio =
                      bio.isEmpty ? 'No bio added yet.' : bio;
                });

                Navigator.pop(dialogContext);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              child: const Text('Save Changes'),
            ),
          ],
        );
      },
    );

    usernameController.dispose();
    bioController.dispose();
  }

  Widget buildMoneyCard(
    String title,
    double amount,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.black54, size: 22),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 5),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                money(amount),
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalCompleted = AppProgress.completedLessons.fold(
      0,
      (sum, value) => sum + value,
    );

    int totalLessons = 50;
    double progress = totalCompleted / totalLessons;

    String initials = AppProfile.username.isNotEmpty
        ? AppProfile.username[0].toUpperCase()
        : 'U';

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F8),
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PROFILE HEADER

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 38,
                        backgroundColor: Colors.black,
                        child: Text(
                          initials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '@${AppProfile.username}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              AppProgress.rank,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      AppProfile.bio,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: editProfile,
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Edit Profile'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: const BorderSide(color: Colors.black12),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // XP AND RANK

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR FINANCE JOURNEY',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department,
                        color: Colors.white,
                        size: 30,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${AppProgress.totalXP} XP',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            AppProgress.rank,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Overall lesson progress',
                        style: TextStyle(color: Colors.white70),
                      ),
                      Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 9,
                      backgroundColor: Colors.white24,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$totalCompleted of $totalLessons lessons completed',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // FINANCIAL OVERVIEW

            const Text(
              'Financial Overview',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'A quick look at your account balances.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                buildMoneyCard(
                  'Checking',
                  AppFinance.checkingBalance,
                  Icons.account_balance_wallet_outlined,
                ),
                const SizedBox(width: 12),
                buildMoneyCard(
                  'Savings',
                  AppFinance.savingsBalance,
                  Icons.savings_outlined,
                ),
              ],
            ),

            const SizedBox(height: 28),

            // LESSON PROGRESS

            const Text(
              'Your Learning Progress',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Keep learning and work toward your next rank.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 15),

            for (int i = 0; i < 5; i++)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppProgress.completedLessons[i] == 10
                            ? Colors.green.shade50
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        AppProgress.completedLessons[i] == 10
                            ? Icons.check_circle
                            : AppProgress.sectionIcons[i],
                        color: AppProgress.completedLessons[i] == 10
                            ? Colors.green
                            : Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppProgress.sectionNames[i],
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 9),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value:
                                  AppProgress.completedLessons[i] / 10,
                              minHeight: 7,
                              backgroundColor: Colors.grey.shade200,
                              color:
                                  AppProgress.completedLessons[i] == 10
                                      ? Colors.green
                                      : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${AppProgress.completedLessons[i]} / 10 lessons completed',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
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

class TrackerPage extends StatefulWidget {
  const TrackerPage({super.key});

  @override
  State<TrackerPage> createState() => _TrackerPageState();
}

class _TrackerPageState extends State<TrackerPage> {
  final TextEditingController transactionController =
      TextEditingController();

  final TextEditingController checkingController =
      TextEditingController();

  final TextEditingController savingsController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    checkingController.text =
        AppFinance.checkingBalance.toStringAsFixed(2);
    savingsController.text =
        AppFinance.savingsBalance.toStringAsFixed(2);
  }

  @override
  void dispose() {
    transactionController.dispose();
    checkingController.dispose();
    savingsController.dispose();
    super.dispose();
  }

  String money(double amount) =>
      '\$${amount.toStringAsFixed(2)}';

  // UPDATE ACCOUNT BALANCES

  void updateBalances() {
    double? checking = double.tryParse(checkingController.text);
    double? savings = double.tryParse(savingsController.text);

    if (checking == null ||
        savings == null ||
        checking < 0 ||
        savings < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid account balances.'),
        ),
      );
      return;
    }

    setState(() {
      AppFinance.checkingBalance = checking;
      AppFinance.savingsBalance = savings;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account balances updated!'),
      ),
    );
  }

  // ADD TRANSACTION

  void addTransaction() {
    String entry = transactionController.text.trim();
    if (entry.isEmpty) return;

    final amountPattern = RegExp(r'\d+(?:\.\d{1,2})?');
    final match = amountPattern.firstMatch(entry);

    if (match == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please include an amount.'),
        ),
      );
      return;
    }

    double amount = double.parse(match.group(0)!);
    if (amount <= 0) return;

    String lowerEntry = entry.toLowerCase();

    bool earned =
        lowerEntry.contains('earned') ||
        lowerEntry.contains('earn') ||
        lowerEntry.contains('income');

    bool spent =
        lowerEntry.contains('spent') ||
        lowerEntry.contains('spend') ||
        lowerEntry.contains('paid') ||
        lowerEntry.contains('purchase');

    if (!earned && !spent) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Start your entry with Earned or Spent.'),
        ),
      );
      return;
    }

    if (spent && amount > AppFinance.checkingBalance) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Not enough money in your checking account.',
          ),
        ),
      );
      return;
    }

    setState(() {
      if (earned) {
        AppFinance.weeklyEarnings += amount;
        AppFinance.checkingBalance += amount;

        AppFinance.transactionHistory.insert(
          0,
          '+ ${money(amount)} - $entry',
        );
      } else {
        AppFinance.checkingBalance -= amount;

        AppFinance.transactionHistory.insert(
          0,
          '- ${money(amount)} - $entry',
        );
      }

      checkingController.text =
          AppFinance.checkingBalance.toStringAsFixed(2);
    });

    transactionController.clear();
  }

  // ACCOUNT CARD

  Widget buildAccountCard(
    String title,
    double amount,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 25,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  money(amount),
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER

            const Text(
              'Financial Tracker',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Keep track of your earnings, savings, and spending.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 25),

            // WEEKLY EARNINGS

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.trending_up,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Weekly Earnings',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    money(AppFinance.weeklyEarnings),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Total money earned this week',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ACCOUNT BALANCES

            const Text(
              'Your Accounts',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            buildAccountCard(
              'Checking Account',
              AppFinance.checkingBalance,
              Icons.account_balance_wallet,
            ),

            const SizedBox(height: 12),

            buildAccountCard(
              'Savings Account',
              AppFinance.savingsBalance,
              Icons.savings,
            ),

            const SizedBox(height: 15),

            // EDIT ACCOUNT BALANCES

            ExpansionTile(
              title: const Text(
                'Edit Account Balances',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              leading: const Icon(Icons.edit),
              children: [
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      TextField(
                        controller: checkingController,
                        keyboardType:
                            const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Checking Balance',
                          prefixText: '\$',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: savingsController,
                        keyboardType:
                            const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Savings Balance',
                          prefixText: '\$',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: updateBalances,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(15),
                          ),
                          child: const Text('Save Balances'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // ADD TRANSACTION

            const Text(
              'Add Transaction',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Record any money you earned or spent.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: transactionController,
              decoration: InputDecoration(
                hintText: 'Example: Earned 50 from tutoring',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                prefixIcon: const Icon(Icons.edit_note),
              ),
              onSubmitted: (_) => addTransaction(),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: addTransaction,
                icon: const Icon(Icons.add),
                label: const Text('Add Transaction'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // TRANSACTION HISTORY

            const Text(
              'Transaction History',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            if (AppFinance.transactionHistory.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.receipt_long,
                      size: 40,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'No transactions yet.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...AppFinance.transactionHistory.map((transaction) {
                bool isIncome = transaction.startsWith('+');

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isIncome
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        color: isIncome ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          transaction,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                );
              }),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
