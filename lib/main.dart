import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// --- COLORS CONFIGURATION ---
class AppColors {
  static const Color background = Color(0xffdbdbdb);
  static const Color primary = Colors.black;
  static const Color accent = Colors.black; 
}

// --- MODELS ---
class ProjectData {
  final String title;
  final String description;
  final IconData icon;
  final String githubUrl;
  ProjectData({
    required this.title,
    required this.description,
    required this.icon,
    required this.githubUrl,
  });
}

class SkillData {
  final String name;
  final double percentage;
  SkillData({required this.name, required this.percentage});
}

void main() {
  runApp(const MyProfessionalPortfolio());
}

class MyProfessionalPortfolio extends StatelessWidget {
  const MyProfessionalPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
      
        textTheme: ThemeData.light().textTheme.apply(
              bodyColor: AppColors.primary,
              displayColor: AppColors.primary,
            ),
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("MY PORTFOLIO",
            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        actions: [
          _navItem("About Me"),
          _navItem("Education"),
          _navItem("Projects"),
          _navItem("Skills"),
          _navItem("Contact"),
          const SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            EducationExperienceSection(),
            AchievementsSection(),
            ServicesSection(),
            SkillsSection(),
            ContactSection(),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  static Widget _navItem(String title) => TextButton(
        onPressed: () {},
        child: Text(title,
            style: const TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.bold)),
      );
}

// --- 1. HERO SECTION ---
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 80),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Hi, I'm Doaa Khamis",
                    style: TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary)),
                const SizedBox(height: 20),
                const Text(
                    "Flutter Developer passionate about building clean, responsive, and user-friendly mobile apps with a strong UI/UX design sense.",
                    style: TextStyle(color: Colors.black54, fontSize: 18, height: 1.5)),
                const SizedBox(height: 35),
                
                // ترتيب الأزرار: الـ CV أولاً ثم الأيقونات تحته
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // زر السي في
                    ElevatedButton.icon(
                        onPressed: () => _launchURL("https://drive.google.com/file/d/1Bn-3no5TE7dsL4A1rlf12pvVedJFKnPO/view?usp=sharing"),
                        icon: const Icon(Icons.description, size: 20),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 35, vertical: 20),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                        label: const Text("View CV",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                    
                    const SizedBox(height: 20),
                    
                    // سطر الأيقونات فقط
                    Row(
                      children: [
                          
                        // أيقونة LinkedIn
                        _socialIconButton(
                          icon: FontAwesomeIcons.linkedin, 
                          url: "https://www.linkedin.com/in/doaa-khamis-a04533182/",
                          color: const Color(0xff0077B5),
                        ),
                        
                        const SizedBox(width: 15),
                        
                        // أيقونة GitHub
                        _socialIconButton(
                          icon: FontAwesomeIcons.github, 
                          url: "https://github.com/Doaa-15",
                          color: Colors.black, // لون جيت هاب
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 50),
          const CircleAvatar(
            radius: 130,
            backgroundColor: AppColors.primary,
            child: CircleAvatar(
              radius: 125,
              backgroundImage: AssetImage("assets/images/profile.png"),
            ),
          ),
        ],
      ),
    );
  }

  // Widget مساعد لإنشاء أيقونة اجتماعية قابلة للضغط
  Widget _socialIconButton({required IconData icon, required String url, required Color color}) {
    return InkWell(
      onTap: () => _launchURL(url),
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black12),
        ),
        child: FaIcon(
          icon,
          color: color,
          size: 24,
        ),
      ),
    );
  }
}
// --- 2. EDUCATION SECTION ---
class EducationExperienceSection extends StatelessWidget {
  const EducationExperienceSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _subSection("Education", [
            "Bachelor of Computers and Data Science - Alexandria University\nData Science Department"
          ]),
        ],
      ),
    );
  }

  Widget _subSection(String title, List<String> items) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary)),
          const SizedBox(height: 25),
          ...items
              .map((item) => Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(item,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                      subtitle: const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text("2021 - 2025",
                            style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ))
              .toList(),
        ],
      );
}
// أضيفي هذا الكود في قسم الـ Models في الأعلى
class CourseData {
  final String title;
  final String platform;
  final String date;
  CourseData({required this.title, required this.platform, required this.date});
}

// --- تعديل في PortfolioPage ليشمل القسم الجديد ---
// ابحثي عن Column داخل PortfolioPage وأضيفي AchievementsSection()
/*
  children: const [
    HeroSection(),
    EducationExperienceSection(),
    AchievementsSection(), // القسم الجديد هنا
    ServicesSection(),
    ...
  ]
*/

// --- قسم الإنجازات الجديد (Achievements Section) ---
// --- MODELS ---
class AchievementData {
  final String title;
  final String organization;
  final String date;
  final String description;
  final bool isBootcamp; // للتمييز بين الكورس العادي والتدريب المكثف

  AchievementData({
    required this.title,
    required this.organization,
    required this.date,
    this.description = "",
    this.isBootcamp = false,
  });
}

// --- ACHIEVEMENTS SECTION ---
class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<AchievementData> myAchievements = [
      AchievementData(
        title: "Digital Egypt Pioneers Initiative",
        organization: "DEPI",
        date: "Dec 2025 – Present",

        description: "Real-world projects, REST APIs, Clean Architecture, and State Management.",
      ),
      AchievementData(
        title: "Flutter Diploma (Mobile App Development)",
        organization: "Easy Learn Academy",
        date: "Oct 2025 – Present",

        description: "API integration, Local storage, and debugging optimized code.",
      ),
      AchievementData(
        title: "UI/UX Design Course",
        organization: "My Communication Academy",
        date: "July 2024 – Oct 2024",

        description: "Wireframing, Prototyping in Figma, and Usability principles.",
      ),
      AchievementData(
        title: "Flutter Bootcamp",
        organization: "Oct 2025",
        date: "2025",

        description: " Dart programming fundamentals.",
      ),
   
    ];

    return _sectionLayout(
      title: "Achievements & Courses",
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 100),
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: myAchievements.map((ach) => _buildAchievementCard(ach)).toList(),
        ),
      ),
    );
  }

  Widget _buildAchievementCard(AchievementData ach) {
    return Container(
      width: 450,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ach.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
                ),
                const SizedBox(height: 4),
                Text(
                  "${ach.organization} | ${ach.date}",
                  style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600),
                ),
                if (ach.description.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    ach.description,
                    style: const TextStyle(color: Colors.black54, fontSize: 13, height: 1.4),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// --- 3. PROJECTS SECTION ---
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProjectData> myProjects = [
      ProjectData(title: "Mizan App", description: "A mobile application for managing personal finances.", icon: Icons.balance, githubUrl: "https://github.com/Doaa-15/Mizan-App"),
      ProjectData(title: "Music APP", description: "A Flutter-based mobile application for streaming music.", icon: Icons.music_note, githubUrl: "https://github.com/Doaa-15/Music-App"),
      ProjectData(title: "Quiz App", description: "A mobile app for creating and taking quizzes.", icon: Icons.quiz, githubUrl: "https://github.com/Doaa-15/Quiz_App"),
      ProjectData(title: "Task Manager", description: "An app to create and track tasks efficiently.", icon: Icons.checklist, githubUrl: "https://github.com/Doaa-15/My_Tasks"),
      ProjectData(title: "Shopping App", description: "A mobile app for browsing products smoothly.", icon: Icons.shopping_bag, githubUrl: "https://github.com/Doaa-15/Shopping_App"),
    ];

    return _sectionLayout(
      title: "My Projects",
      child: Wrap(
        spacing: 25,
        runSpacing: 25,
        alignment: WrapAlignment.center,
        children: myProjects.map((project) => _serviceCard(project)).toList(),
      ),
    );
  }

  Widget _serviceCard(ProjectData project) => Container(
        width: 320,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black12),
        ),
        child: Column(
          children: [
            Icon(project.icon, color: AppColors.primary, size: 45),
            const SizedBox(height: 20),
            Text(project.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black)),
            const SizedBox(height: 15),
            Text(project.description, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, fontSize: 14)),
            const SizedBox(height: 25),
            TextButton.icon(
              onPressed: () async {
                final Uri url = Uri.parse(project.githubUrl);
                if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
              },
              icon: const Icon(Icons.code, color: AppColors.primary, size: 18),
              label: const Text("View on GitHub", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              style: TextButton.styleFrom(side: const BorderSide(color: AppColors.primary, width: 1)),
            ),
          ],
        ),
      );
}

// --- 4. SKILLS SECTION ---
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> progressSkillGroups = [
      {
        "category": "Languages",
        "icon": Icons.code,
        "skills": [
          SkillData(name: "Dart", percentage: 0.90),
          SkillData(name: "SQL", percentage: 0.85),
          SkillData(name: "C++", percentage: 0.80),
        ]
      },
      {
        "category": "Mobile Dev",
        "icon": Icons.phone_android,
        "skills": [
          SkillData(name: "Flutter", percentage: 0.95),
          SkillData(name: "Responsive Design", percentage: 0.90),
          SkillData(name: "Clean Architecture", percentage: 0.85),
        ]
      },
      {
        "category": "Database",
        "icon": Icons.storage_sharp,
        "skills": [
          SkillData(name: "SQLite", percentage: 0.85),
          SkillData(name: "Sqflits", percentage: 0.90),
          SkillData(name: "Local Storage", percentage: 0.75),
        ]
      },
      {
        "category": "Backend",
        "icon": Icons.cloud_queue,
        "skills": [
          SkillData(name: "Firebase Auth", percentage: 0.92),
          SkillData(name: "REST APIs Integration", percentage: 0.82),
        ]
      },
    ];

    return _sectionLayout(
      title: "Technical Skills",
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Wrap(
          spacing: 25,
          runSpacing: 25,
          alignment: WrapAlignment.center,
          children: [
            ...progressSkillGroups.map((group) => _buildProgressSkillCard(group)).toList(),
            _buildToolsGridCard(), 
          ],
        ),
      ),
    );
  }

  Widget _buildProgressSkillCard(Map<String, dynamic> group) {
    return Container(
      width: 400,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(group['icon'], color: AppColors.primary, size: 22),
              const SizedBox(width: 15),
              Text(group['category'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
            ],
          ),
          const SizedBox(height: 30),
          ...group['skills'].map<Widget>((skill) => _buildLinearSkillBar(skill)).toList(),
        ],
      ),
    );
  }

  Widget _buildLinearSkillBar(SkillData skill) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(skill.name, style: const TextStyle(color: Colors.black87, fontSize: 14)),
              Text("${(skill.percentage * 100).toInt()}%", style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: skill.percentage,
              minHeight: 6,
              backgroundColor: Colors.black12,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolsGridCard() {
    final List<Map<String, dynamic>> tools = [
      {"name": "GitHub", "icon": Icons.code},
      {"name": "VS Code", "icon": Icons.terminal},
      {"name": "Figma", "icon": Icons.design_services},
    ];

    return Container(
      width: 400,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.build, color: AppColors.primary, size: 22),
              const SizedBox(width: 15),
              const Text("Tools & More", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
            ],
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: tools.map((tool) => Container(
              width: 100,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                children: [
                  Icon(tool['icon'], color: AppColors.primary, size: 24),
                  const SizedBox(height: 8),
                  Text(tool['name'], style: const TextStyle(color: Colors.black87, fontSize: 11)),
                ],
              ),
            )).toList(),
          ),
          const SizedBox(height: 25),
          const Text("Architectures:", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: ["MVC", "MVVM", "Provider", "Bloc"].map((p) => Chip(
              label: Text(p, style: const TextStyle(fontSize: 10, color: Colors.black87)),
              backgroundColor: Colors.black.withOpacity(0.05),
              side: const BorderSide(color: Colors.black12),
            )).toList(),
          )
        ],
      ),
    );
  }
}

// --- 5. CONTACT SECTION ---
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});
  @override
  Widget build(BuildContext context) {
    return _sectionLayout(
      title: "Contact Me",
      child: Container(
        width: 600,
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5), 
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black12),
        ),
        child: Column(
          children: [
            _input("Your Email"),
            const SizedBox(height: 15),
            _input("Subject"),
            const SizedBox(height: 15),
            _input("Your message", maxLines: 4),
            const SizedBox(height: 25),
            ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: const Text("Send Message", style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }

  Widget _input(String hint, {int maxLines = 1}) => TextField(
        maxLines: maxLines,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.black38),
          filled: true,
          fillColor: AppColors.background,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
        ),
      );
}

// --- Helpers ---
Widget _sectionLayout({required String title, required Widget child}) {
  return Column(
    children: [
      const SizedBox(height: 100),
      Text(title, style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: AppColors.primary)),
      const SizedBox(height: 50),
      child,
    ],
  );
}