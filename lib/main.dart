import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'component/contactCardScreen.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jay Gupta | Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: Colors.tealAccent,
      ),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatelessWidget {
  const PortfolioHome({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jay Gupta'),
        backgroundColor: Colors.black,
        actions: [
          TextButton(
            onPressed: () => _scrollToSection(scrollController, 0),
            child: const Text('Home', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => _scrollToSection(scrollController, 500),
            child: const Text('About', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => _scrollToSection(scrollController, 1000),
            child: const Text(
              'Projects',
              style: TextStyle(color: Colors.white),
            ),
          ),
          TextButton(
            onPressed: () => _scrollToSection(scrollController, 1700),
            child: const Text('Contact', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            HomeSection(),
            AboutSection(),
            ProjectsSection(),
            ContactSection(),
          ],
        ),
      ),
    );
  }

  void _scrollToSection(ScrollController controller, double offset) {
    controller.animateTo(
      offset,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }
}

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 100,
            backgroundColor: Color(0xFF96887D),
            backgroundImage: AssetImage("assets/profile.png"),
          ),

          const SizedBox(height: 20),
          Text(
            "👋 Hi, I'm",
            style: TextStyle(fontSize: 24, color: Colors.tealAccent),
          ),
          SizedBox(height: 10),
          Text(
            "Jay Gupta",
            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            "Flutter Developer | 2 Years Experience",
            style: TextStyle(fontSize: 22, color: Colors.grey),
          ),
          SizedBox(height: 20),
          Text(
            "I build beautiful, fast, and cross-platform apps with Flutter.",
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () async {
              final url = Uri.base.resolve('assets/my_resume.pdf').toString();
              // open the pdf in browser
              await launchUrl(
                Uri.parse(url),
                mode: LaunchMode.externalApplication,
              );
            },
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text("View Resume"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.tealAccent,
              foregroundColor: Colors.black,
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1E1E1E),
      padding: const EdgeInsets.all(40),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "About Me",
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text(
            "I’m a Flutter developer with 2 years of experience building cross-platform mobile applications. "
            "I specialize in creating responsive UIs, managing complex state, and ensuring high app performance. "
            "I have successfully deployed multiple apps to both the Google Play Store and Apple App Store, "
            "handling the entire lifecycle from development and testing to publishing and post-launch updates.\n\n"
            "One of my key projects includes Reeloid – a vertical streaming app featuring Google Sign-In, subscriptions, "
            "and Google Map Ads integration. I take pride in writing clean, maintainable code and building real-world, impactful products.",
            style: TextStyle(fontSize: 18, height: 1.6),
          ),

          SizedBox(height: 30),
          Text(
            "Skills",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              SkillChip('Flutter'),
              SkillChip('Dart'),
              SkillChip('Firebase & Google Cloud'),
              SkillChip('Node.js'),
              SkillChip('Express.js'),
              SkillChip('MongoDB'),
              SkillChip('REST APIs'),
              SkillChip('Git & GitHub'),
              SkillChip('Google Maps SDK'),
              SkillChip('Cashfree & PayU Integration'),
              SkillChip('MVVM Architecture'),
              SkillChip('State Management'),
              SkillChip('Responsive UI Design'),
              SkillChip('Flutter Web'),
              SkillChip('App Deployment'),
            ],
          ),
        ],
      ),
    );
  }
}

class SkillChip extends StatelessWidget {
  final String label;
  const SkillChip(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.tealAccent.withOpacity(0.2),
      labelStyle: const TextStyle(color: Colors.white),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      color: Colors.black,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Projects",
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: const [
              ProjectCard(
                title: "Reeloid App",
                description:
                    "A vertical streaming app for web shows built using Flutter. Integrated Google Sign-In, Google Map Ads, and subscriptions.",
                tech:
                    "Flutter Web & App • Firebase • Cashfree • Meta signIn • Google Ads • Appsflyer • MongoDB",
                link:
                    "https://play.google.com/store/apps/details?id=com.reeloid",
              ),
              ProjectCard(
                title: "Skillobal",
                description:
                    "A Vertically E-learning platform built using Flutter. Integrated Google Sign-In, Google Map Ads, and subscriptions.",
                tech:
                    "Flutter Web & App • Firebase • Cashfree • Google SDK • MongoDB",
                link: "",
              ),
              ProjectCard(
                title: "Reeloid Admin Panel",
                description:
                    "A web-based admin dashboard for managing Reeloid app content, users, and subscriptions efficiently, Includes analytics.",
                tech: "React.js • Node.js • MongoDB",
                link: "https://admin.reeloid.net/",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String tech;
  final String link;
  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.tech,
    required this.link,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(description, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          Text(
            tech,
            style: const TextStyle(fontSize: 14, color: Colors.tealAccent),
          ),
          const SizedBox(height: 10),
          link != ""
              ? TextButton(
                  onPressed: () async {
                    if (await canLaunchUrl(Uri.parse(link))) {
                      await launchUrl(Uri.parse(link));
                    }
                  },
                  child: const Text("View Project →"),
                )
              : TextButton(
                  onPressed: () => {},
                  child: const Text("On house project"),
                ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1E1E1E),
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Contact",
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text(
            "I'm currently open to Flutter Developer roles and freelance work.",
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContactLink(
                icon: FontAwesomeIcons.envelope,
                label: "Email: jaygupta7655@gmail.com",
                url:
                    "mailto:jaygupta7655@gmail.com?subject=Job%20Opportunity&body=Hi%20Jay,",
                gradientColors: const [Color(0xFF141E30), Color(0xFF243B55)],
              ),
              ContactLink(
                icon: FontAwesomeIcons.phone,
                label: "Call: +91 63973 85825",
                url: "tel:+916397385825",
                gradientColors: const [Color(0xFF1E3C72), Color(0xFF2A5298)],
              ),
            ],
          ),

          const SizedBox(height: 20),
          Row(
            children: [
              IconButton(
                onPressed: () =>
                    _launch('https://www.linkedin.com/in/jay-gupta-6680b9218/'),
                icon: const Icon(FontAwesomeIcons.linkedin),
                tooltip: "LinkedIn",
              ),
              IconButton(
                onPressed: () => _launch('https://github.com/Jaygupta23'),
                icon: const Icon(FontAwesomeIcons.github),
                tooltip: "GitHub",
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Future<void> _launch(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }
}
