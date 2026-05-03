import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;

void main() {
  runApp(const LearnFluxApp());
}

/* ==========================================================
   THEME & COLORS
========================================================== */

const bg          = Color(0xff0A0A0F);
const cardColor   = Color(0xff15151D);
const inputColor  = Color(0xff22222C);
const purple      = Color(0xff9B6BFF);
const lightPurple = Color(0xffC6A7FF);
const drawerBg    = Color(0xff111118);

TextStyle soraStyle({
  double size = 14,
  FontWeight weight = FontWeight.w400,
  Color color = Colors.white,
  double height = 1.0,
}) =>
    GoogleFonts.sora(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );

/* ==========================================================
   DATA MODELS
========================================================== */

class PdfDocument {
  final String title;
  final String status; // 'AI Ready', 'Video Generated', 'Pending'
  final String size;
  final String uploadedAt;

  const PdfDocument({
    required this.title,
    required this.status,
    required this.size,
    required this.uploadedAt,
  });
}

// Global state (simple in-memory)
final List<PdfDocument> uploadedDocs = [
  const PdfDocument(
    title: 'Operating Systems Notes.pdf',
    status: 'AI Ready',
    size: '4.2 MB',
    uploadedAt: '2 days ago',
  ),
  const PdfDocument(
    title: 'DBMS Unit 3.pdf',
    status: 'AI Ready',
    size: '2.8 MB',
    uploadedAt: '3 days ago',
  ),
  const PdfDocument(
    title: 'Maths Formula Sheet.pdf',
    status: 'Pending',
    size: '1.1 MB',
    uploadedAt: '5 days ago',
  ),
];

/* ==========================================================
   APP
========================================================== */

class LearnFluxApp extends StatelessWidget {
  const LearnFluxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LearnFlux',
      theme: ThemeData(
        scaffoldBackgroundColor: bg,
        textTheme: GoogleFonts.soraTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        colorScheme: ColorScheme.dark(
          primary: purple,
          surface: cardColor,
        ),
      ),
      home: const LandingPage(),
    );
  }
}

/* ==========================================================
   SHARED WIDGETS
========================================================== */

class LearnFluxLogo extends StatelessWidget {
  final double size;
  const LearnFluxLogo({super.key, this.size = 26});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.school_rounded, color: purple, size: size + 6),
        const SizedBox(width: 10),
        Text(
          'LearnFlux',
          style: soraStyle(size: size, weight: FontWeight.w800),
        ),
      ],
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: purple,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
            ],
            Text(label, style: soraStyle(size: 16, weight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class GhostButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const GhostButton({super.key, required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Colors.white.withOpacity(0.14)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        child: Text(label, style: soraStyle(size: 15, color: Colors.white)),
      ),
    );
  }
}

class LabeledInput extends StatelessWidget {
  final String label;
  final String hint;
  final bool obscure;
  final TextEditingController? controller;
  final IconData? prefixIcon;

  const LabeledInput({
    super.key,
    required this.label,
    required this.hint,
    this.obscure = false,
    this.controller,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: soraStyle(size: 12, weight: FontWeight.w600, color: Colors.white54),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          style: soraStyle(size: 14),
          decoration: InputDecoration(
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: Colors.white38, size: 20)
                : null,
            hintText: hint,
            hintStyle: soraStyle(size: 14, color: Colors.white30),
            filled: true,
            fillColor: inputColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: purple, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          ),
        ),
      ],
    );
  }
}

class StatusPill extends StatelessWidget {
  final String status;
  const StatusPill({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case 'AI Ready':
        bgColor = const Color(0xff1A3A1A);
        textColor = const Color(0xff6FCF6F);
        break;
      case 'Video Generated':
        bgColor = const Color(0xff2A1A4A);
        textColor = lightPurple;
        break;
      case 'Pending':
        bgColor = const Color(0xff3A2A0A);
        textColor = const Color(0xffFAC775);
        break;
      default:
        bgColor = cardColor;
        textColor = Colors.white54;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: soraStyle(size: 11, weight: FontWeight.w600, color: textColor),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: purple.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: purple, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: soraStyle(size: 15, weight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(desc, style: soraStyle(size: 13, color: Colors.white60, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: soraStyle(size: 13, color: Colors.white60, weight: FontWeight.w500)),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: purple.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: purple, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(value, style: soraStyle(size: 32, weight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class VideoCard extends StatelessWidget {
  final String title;
  final String duration;

  const VideoCard({super.key, required this.title, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: purple.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.play_arrow_rounded, color: purple, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(title, style: soraStyle(size: 13, weight: FontWeight.w600)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(duration, style: soraStyle(size: 11, color: Colors.white60)),
          ),
        ],
      ),
    );
  }
}

// ── Shared Drawer ─────────────────────────────────────────
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: drawerBg,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            const LearnFluxLogo(size: 22),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: Colors.white.withOpacity(0.08)),
            ),
            const SizedBox(height: 10),
            _drawerItem(context,
                icon: Icons.dashboard_rounded,
                label: 'Dashboard',
                page: const DashboardPage()),
            _drawerItem(context,
                icon: Icons.picture_as_pdf_rounded,
                label: 'PDF to PPT',
                page: const PdfToPptPage()),
            _drawerItem(context,
                icon: Icons.smart_display_rounded,
                label: 'YouTube to PDF',
                page: const YouTubeToPdfPage()),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: Colors.white.withOpacity(0.08)),
            ),
            _drawerItem(context,
                icon: Icons.person_outline_rounded,
                label: 'Profile',
                page: const ProfilePage()),
            _drawerItem(context,
                icon: Icons.settings_outlined,
                label: 'Settings',
                page: const SettingsPage()),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Widget page,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      leading: Icon(icon, color: Colors.white60, size: 22),
      title: Text(label, style: soraStyle(size: 15, weight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}

// ── Shared AppBar ─────────────────────────────────────────
PreferredSizeWidget learnFluxAppBar(BuildContext context, {String title = ''}) {
  return AppBar(
    backgroundColor: bg,
    elevation: 0,
    iconTheme: const IconThemeData(color: Colors.white),
    title: title.isNotEmpty
        ? Text(title, style: soraStyle(size: 17, weight: FontWeight.w700))
        : null,
    actions: [
      GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfilePage()),
        ),
        child: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleAvatar(
            backgroundColor: purple.withOpacity(0.2),
            child: const Icon(Icons.person_rounded, color: purple, size: 20),
          ),
        ),
      ),
    ],
  );
}

/* ==========================================================
   DOCUMENT CARD (clickable, AI Ready opens viewer)
========================================================== */

class DocumentCard extends StatelessWidget {
  final PdfDocument doc;

  const DocumentCard({super.key, required this.doc});

  @override
  Widget build(BuildContext context) {
    final isAiReady = doc.status == 'AI Ready';

    return GestureDetector(
      onTap: () {
        if (isAiReady) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AiDocumentPage(doc: doc)),
          );
        } else {
          // Show PDF viewer page for non-AI-ready docs
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => PdfViewerPage(doc: doc)),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isAiReady ? purple.withOpacity(0.25) : Colors.white.withOpacity(0.05),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xffE24B4A).withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.picture_as_pdf_rounded,
                  color: Color(0xffE24B4A), size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doc.title,
                    style: soraStyle(size: 13, weight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      StatusPill(status: doc.status),
                      const SizedBox(width: 8),
                      Text(doc.size,
                          style: soraStyle(size: 11, color: Colors.white38)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              isAiReady ? Icons.auto_awesome_rounded : Icons.arrow_forward_ios_rounded,
              color: isAiReady ? purple : Colors.white30,
              size: isAiReady ? 18 : 14,
            ),
          ],
        ),
      ),
    );
  }
}

/* ==========================================================
   LANDING PAGE
========================================================== */

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const LearnFluxLogo(size: 26),
              const SizedBox(height: 36),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                  color: purple.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: purple.withOpacity(0.25)),
                ),
                child: Text(
                  'AI Powered Education',
                  style: soraStyle(size: 13, weight: FontWeight.w600, color: lightPurple),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Learn Faster\nWith AI',
                textAlign: TextAlign.center,
                style: soraStyle(size: 48, weight: FontWeight.w900, height: 1.08),
              ),
              const SizedBox(height: 16),
              Text(
                'Transform PDFs into video lessons,\nsmart summaries, quizzes and mindmaps.',
                textAlign: TextAlign.center,
                style: soraStyle(size: 16, color: Colors.white70, height: 1.65),
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                label: 'Get Started',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                ),
              ),
              const SizedBox(height: 12),
              GhostButton(label: 'Watch Demo', onPressed: () {}),
              const SizedBox(height: 32),
              Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    colors: [Color(0xff2B1D56), Color(0xff14141C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: purple.withOpacity(0.15)),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(Icons.auto_awesome_rounded,
                          color: purple.withOpacity(0.5), size: 80),
                    ),
                    Positioned(
                      left: 16, right: 16, bottom: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.bolt_rounded, color: purple, size: 20),
                            const SizedBox(width: 10),
                            Text('AI Engine Active',
                                style: soraStyle(size: 14, weight: FontWeight.w600)),
                            const Spacer(),
                            Container(
                              width: 8, height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xff6FCF6F), shape: BoxShape.circle),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 44),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Why LearnFlux',
                    style: soraStyle(size: 26, weight: FontWeight.w800)),
              ),
              const SizedBox(height: 18),
              const FeatureCard(
                  icon: Icons.video_collection_rounded,
                  title: 'Video Summaries',
                  desc: 'Watch concepts instead of reading long PDFs.'),
              const FeatureCard(
                  icon: Icons.account_tree_rounded,
                  title: 'Mind Maps',
                  desc: 'Understand topics visually in seconds.'),
              const FeatureCard(
                  icon: Icons.quiz_rounded,
                  title: 'Smart Quizzes',
                  desc: 'Practice AI-generated questions instantly.'),
              const FeatureCard(
                  icon: Icons.slideshow_rounded,
                  title: 'PDF to PPT',
                  desc: 'Auto-generate clean presentation slides.'),
              const FeatureCard(
                  icon: Icons.smart_display_rounded,
                  title: 'YouTube to PDF',
                  desc: 'Convert video lessons into study notes.'),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}

/* ==========================================================
   LOGIN PAGE
========================================================== */

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const LearnFluxLogo(size: 22),
              const SizedBox(height: 36),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Welcome Back',
                    style: soraStyle(size: 32, weight: FontWeight.w800)),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Login to continue learning smarter.',
                    style: soraStyle(size: 14, color: Colors.white54)),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                ),
                child: Column(
                  children: [
                    const LabeledInput(label: 'Email Address', hint: 'you@example.com'),
                    const SizedBox(height: 18),
                    const LabeledInput(label: 'Password', hint: '••••••••', obscure: true),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Forgot password?',
                            style: soraStyle(size: 13, color: lightPurple, weight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    PrimaryButton(
                      label: 'Sign In',
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const DashboardPage()),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(children: [
                      Expanded(child: Divider(color: Colors.white.withOpacity(0.1))),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Text('or', style: soraStyle(size: 13, color: Colors.white38)),
                      ),
                      Expanded(child: Divider(color: Colors.white.withOpacity(0.1))),
                    ]),
                    const SizedBox(height: 16),
                    Row(children: [
                      Expanded(child: _socialBtn(icon: Icons.g_mobiledata_rounded, label: 'Google')),
                      const SizedBox(width: 12),
                      Expanded(child: _socialBtn(icon: Icons.apple_rounded, label: 'Apple')),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ",
                      style: soraStyle(size: 14, color: Colors.white54)),
                  GestureDetector(
                    onTap: () => Navigator.push(
                        context, MaterialPageRoute(builder: (_) => const SignupPage())),
                    child: Text('Sign Up',
                        style: soraStyle(size: 14, color: lightPurple, weight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialBtn({required IconData icon, required String label}) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: inputColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 8),
          Text(label, style: soraStyle(size: 14, weight: FontWeight.w500)),
        ],
      ),
    );
  }
}

/* ==========================================================
   SIGNUP PAGE
========================================================== */

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Center(child: const LearnFluxLogo(size: 22)),
              const SizedBox(height: 36),
              Text('Create Account', style: soraStyle(size: 32, weight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text('Start your AI learning journey.',
                  style: soraStyle(size: 14, color: Colors.white54)),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                ),
                child: Column(
                  children: [
                    const LabeledInput(label: 'Full Name', hint: 'Aryan Kumar'),
                    const SizedBox(height: 16),
                    const LabeledInput(label: 'Email Address', hint: 'you@example.com'),
                    const SizedBox(height: 16),
                    const LabeledInput(label: 'Password', hint: '••••••••', obscure: true),
                    const SizedBox(height: 16),
                    const LabeledInput(label: 'Confirm Password', hint: '••••••••', obscure: true),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      label: 'Create Account',
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const DashboardPage()),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account? ',
                        style: soraStyle(size: 14, color: Colors.white54)),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text('Login',
                          style: soraStyle(size: 14, color: lightPurple, weight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

/* ==========================================================
   DASHBOARD PAGE
========================================================== */

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final filtered = uploadedDocs
        .where((d) => d.title.toLowerCase().contains(_search.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: bg,
      drawer: const AppDrawer(),
      appBar: learnFluxAppBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Good morning 👋', style: soraStyle(size: 13, color: Colors.white54)),
              const SizedBox(height: 4),
              Text('Your Dashboard', style: soraStyle(size: 28, weight: FontWeight.w800)),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Upload PDF',
                icon: Icons.upload_file_rounded,
                onPressed: () async {
                  await showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => UploadPdfPopup(
                      onUploaded: (doc) {
                        setState(() {
                          uploadedDocs.insert(0, doc);
                        });
                      },
                    ),
                  );
                  setState(() {});
                },
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Total Documents',
                      value: '${uploadedDocs.length}',
                      icon: Icons.folder_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: 'AI Ready',
                      value: '${uploadedDocs.where((d) => d.status == 'AI Ready').length}',
                      icon: Icons.auto_awesome_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              StatCard(
                title: 'Videos Generated',
                value: '15',
                icon: Icons.video_collection_rounded,
              ),
              const SizedBox(height: 30),
              Text('My Documents', style: soraStyle(size: 22, weight: FontWeight.w800)),
              const SizedBox(height: 14),
              TextField(
                style: soraStyle(size: 14),
                onChanged: (v) => setState(() => _search = v),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search_rounded, color: Colors.white38, size: 20),
                  hintText: 'Search documents...',
                  hintStyle: soraStyle(size: 14, color: Colors.white30),
                  filled: true,
                  fillColor: cardColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                ),
              ),
              const SizedBox(height: 14),
              ...filtered.map((doc) => DocumentCard(doc: doc)),
              const SizedBox(height: 30),
              Text('Recommended Ref Videos',
                  style: soraStyle(size: 22, weight: FontWeight.w800)),
              const SizedBox(height: 14),
              const VideoCard(title: 'OS Deadlock Explained', duration: '12 mins'),
              const VideoCard(title: 'DBMS Normalization', duration: '18 mins'),
              const VideoCard(title: 'Data Structures Trees', duration: '22 mins'),
            ],
          ),
        ),
      ),
    );
  }
}

/* ==========================================================
   UPLOAD PDF POPUP
========================================================== */

class UploadPdfPopup extends StatefulWidget {
  final void Function(PdfDocument)? onUploaded;
  const UploadPdfPopup({super.key, this.onUploaded});

  @override
  State<UploadPdfPopup> createState() => _UploadPdfPopupState();
}

class _UploadPdfPopupState extends State<UploadPdfPopup> {
  bool _processing = false;
  String? _fileName;
  final _nameController = TextEditingController();

  void _simulateUpload() {
    final name = _nameController.text.trim().isNotEmpty
        ? (_nameController.text.trim().endsWith('.pdf')
            ? _nameController.text.trim()
            : '${_nameController.text.trim()}.pdf')
        : 'document.pdf';
    setState(() {
      _fileName = name;
      _processing = true;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        widget.onUploaded?.call(PdfDocument(
          title: name,
          status: 'AI Ready',
          size: '${(math.Random().nextDouble() * 8 + 0.5).toStringAsFixed(1)} MB',
          uploadedAt: 'Just now',
        ));
        Navigator.pop(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xff14141C),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Upload Your PDF',
                style: soraStyle(size: 24, weight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(
              'Your document will be processed to generate a video summary, mindmap, and study questions.',
              style: soraStyle(size: 13, color: Colors.white54, height: 1.6),
            ),
            const SizedBox(height: 16),
            if (!_processing) ...[
              TextField(
                controller: _nameController,
                style: soraStyle(size: 14),
                decoration: InputDecoration(
                  hintText: 'Document name (optional)',
                  hintStyle: soraStyle(size: 13, color: Colors.white30),
                  filled: true,
                  fillColor: inputColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: purple, width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
              const SizedBox(height: 14),
            ],
            GestureDetector(
              onTap: _processing ? null : _simulateUpload,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                height: 170,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _processing ? purple : purple.withOpacity(0.4),
                    width: 1.5,
                  ),
                  color: purple.withOpacity(_processing ? 0.08 : 0.04),
                ),
                child: _processing
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 38, height: 38,
                            child: CircularProgressIndicator(color: purple, strokeWidth: 2.5),
                          ),
                          const SizedBox(height: 16),
                          Text('Processing $_fileName...',
                              style: soraStyle(size: 14, weight: FontWeight.w600)),
                          const SizedBox(height: 6),
                          Text('Generating AI content',
                              style: soraStyle(size: 12, color: Colors.white38)),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.upload_file_rounded,
                              size: 48, color: purple.withOpacity(0.7)),
                          const SizedBox(height: 14),
                          Text('Tap to Upload PDF',
                              style: soraStyle(size: 16, weight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          Text('Supports PDF up to 50MB',
                              style: soraStyle(size: 12, color: Colors.white38)),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _processing ? null : () => Navigator.pop(context),
                  child: Text('Cancel',
                      style: soraStyle(
                          size: 14,
                          color: _processing ? Colors.white30 : Colors.white)),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _processing ? null : _simulateUpload,
                  child: Text(
                    _processing ? 'Processing...' : 'Upload & Process',
                    style: soraStyle(size: 14, weight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* ==========================================================
   PDF VIEWER PAGE (for non-AI-ready docs)
========================================================== */

class PdfViewerPage extends StatelessWidget {
  final PdfDocument doc;
  const PdfViewerPage({super.key, required this.doc});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          doc.title,
          style: soraStyle(size: 15, weight: FontWeight.w600),
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Column(
        children: [
          // Status banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            color: const Color(0xff3A2A0A),
            child: Row(
              children: [
                const Icon(Icons.hourglass_top_rounded,
                    color: Color(0xffFAC775), size: 18),
                const SizedBox(width: 10),
                Text(
                  'Processing — AI features will be available soon',
                  style: soraStyle(size: 13, color: Color(0xffFAC775)),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.06)),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.picture_as_pdf_rounded,
                            color: Color(0xffE24B4A), size: 72),
                        const SizedBox(height: 20),
                        Text(doc.title,
                            style: soraStyle(size: 16, weight: FontWeight.w700),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 8),
                        Text(doc.size,
                            style: soraStyle(size: 13, color: Colors.white54)),
                        const SizedBox(height: 20),
                        StatusPill(status: doc.status),
                        const SizedBox(height: 24),
                        Text(
                          'PDF preview is simulated.\nIntegrate a real PDF viewer package\n(e.g. flutter_pdfview) for full viewing.',
                          style: soraStyle(size: 13, color: Colors.white38, height: 1.6),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ==========================================================
   AI DOCUMENT PAGE  (with floating side menu)
========================================================== */

class AiDocumentPage extends StatefulWidget {
  final PdfDocument doc;
  const AiDocumentPage({super.key, required this.doc});

  @override
  State<AiDocumentPage> createState() => _AiDocumentPageState();
}

class _AiDocumentPageState extends State<AiDocumentPage> {
  int _selectedTab = 0; // 0=Summary 1=Video 2=Mindmap 3=Questions

  final _tabs = const [
    _SideTab(icon: Icons.auto_awesome_rounded, label: 'Summary'),
    _SideTab(icon: Icons.play_circle_rounded, label: 'Video'),
    _SideTab(icon: Icons.account_tree_rounded, label: 'Mindmap'),
    _SideTab(icon: Icons.quiz_rounded, label: 'Questions'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.doc.title,
                style: soraStyle(size: 14, weight: FontWeight.w700),
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            StatusPill(status: widget.doc.status),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Main content
          Padding(
            padding: const EdgeInsets.only(right: 72),
            child: _buildContent(),
          ),
          // Floating side menu (centered vertically, right side)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Center(
              child: _FloatingSideMenu(
                tabs: _tabs,
                selected: _selectedTab,
                onSelect: (i) => setState(() => _selectedTab = i),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedTab) {
      case 0: return _SummaryContent(doc: widget.doc);
      case 1: return _VideoContent(doc: widget.doc);
      case 2: return _MindmapContent(doc: widget.doc);
      case 3: return _QuestionsContent(doc: widget.doc);
      default: return _SummaryContent(doc: widget.doc);
    }
  }
}

// ── Side Tab Model ────────────────────────────────────────
class _SideTab {
  final IconData icon;
  final String label;
  const _SideTab({required this.icon, required this.label});
}

// ── Floating Side Menu ────────────────────────────────────
class _FloatingSideMenu extends StatelessWidget {
  final List<_SideTab> tabs;
  final int selected;
  final void Function(int) onSelect;

  const _FloatingSideMenu({
    required this.tabs,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0xff1A1A25),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(-4, 0),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(tabs.length, (i) {
            final isSelected = i == selected;
            return GestureDetector(
              onTap: () => onSelect(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                width: 48,
                height: 54,
                decoration: BoxDecoration(
                  color: isSelected ? purple.withOpacity(0.18) : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  border: isSelected
                      ? Border.all(color: purple.withOpacity(0.4))
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      tabs[i].icon,
                      color: isSelected ? purple : Colors.white38,
                      size: 20,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tabs[i].label,
                      style: soraStyle(
                        size: 8,
                        weight: isSelected ? FontWeight.w700 : FontWeight.w400,
                        color: isSelected ? lightPurple : Colors.white38,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ── Summary Content ───────────────────────────────────────
class _SummaryContent extends StatelessWidget {
  final PdfDocument doc;
  const _SummaryContent({required this.doc});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('AI Summary', style: soraStyle(size: 24, weight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(doc.title,
              style: soraStyle(size: 13, color: Colors.white54),
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 20),
          _summarySection('Overview', Icons.lightbulb_rounded,
              'This document covers fundamental concepts in the subject area. The AI has analyzed all sections and identified the core themes, definitions, and key relationships between topics.'),
          _summarySection('Key Concepts', Icons.label_important_rounded,
              '• Process Scheduling & CPU Management\n• Memory Allocation Strategies\n• Deadlock Detection & Prevention\n• File System Architecture\n• Inter-Process Communication'),
          _summarySection('Important Definitions', Icons.book_rounded,
              'Deadlock: A state where two or more processes are waiting indefinitely for resources held by each other.\n\nContext Switch: The process of saving and restoring CPU state to switch between processes.\n\nVirtual Memory: Technique allowing execution of processes not fully in physical memory.'),
          _summarySection('Conclusion', Icons.done_all_rounded,
              'The document provides a comprehensive overview of OS internals. Focus on deadlock conditions, scheduling algorithms, and memory management for exam preparation.'),
          const SizedBox(height: 16),
          PrimaryButton(
            label: 'Download Summary PDF',
            icon: Icons.download_rounded,
            onPressed: () => _showSnack(context, 'Summary PDF downloaded!'),
          ),
        ],
      ),
    );
  }

  Widget _summarySection(String title, IconData icon, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: purple, size: 18),
              const SizedBox(width: 8),
              Text(title, style: soraStyle(size: 15, weight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          Text(content, style: soraStyle(size: 13, color: Colors.white70, height: 1.65)),
        ],
      ),
    );
  }
}

// ── Video Content ─────────────────────────────────────────
class _VideoContent extends StatelessWidget {
  final PdfDocument doc;
  const _VideoContent({required this.doc});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Video Lesson', style: soraStyle(size: 24, weight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('AI-generated from your PDF',
              style: soraStyle(size: 13, color: Colors.white54)),
          const SizedBox(height: 20),
          // Video Player Mockup
          GestureDetector(
            onTap: () => _showSnack(context, 'Video playback started!'),
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xff1A0A3A), Color(0xff0A0A18)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: purple.withOpacity(0.3)),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Container(
                      width: 64, height: 64,
                      decoration: BoxDecoration(
                        color: purple.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: purple, width: 2),
                      ),
                      child: const Icon(Icons.play_arrow_rounded, color: purple, size: 36),
                    ),
                  ),
                  Positioned(
                    bottom: 12, left: 16, right: 16,
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: 0.35,
                            backgroundColor: Colors.white.withOpacity(0.1),
                            valueColor: const AlwaysStoppedAnimation(purple),
                            minHeight: 3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('4:12', style: soraStyle(size: 11, color: Colors.white60)),
                            Text('12:00', style: soraStyle(size: 11, color: Colors.white38)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 12, left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text('AI Video', style: soraStyle(size: 10, color: lightPurple)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Chapter List', style: soraStyle(size: 18, weight: FontWeight.w700)),
          const SizedBox(height: 12),
          ..._chapters.map((ch) => _chapterTile(context, ch['title'] as String, ch['dur'] as String, ch['idx'] as int)),
        ],
      ),
    );
  }

  final _chapters = const [
    {'title': 'Introduction & Overview', 'dur': '1:30', 'idx': 0},
    {'title': 'Core Concepts', 'dur': '3:45', 'idx': 1},
    {'title': 'Deep Dive: Key Topics', 'dur': '4:20', 'idx': 2},
    {'title': 'Examples & Applications', 'dur': '2:25', 'idx': 3},
  ];

  Widget _chapterTile(BuildContext context, String title, String dur, int idx) {
    return GestureDetector(
      onTap: () => _showSnack(context, 'Playing: $title'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: purple.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text('${idx + 1}',
                  style: soraStyle(size: 13, weight: FontWeight.w700, color: purple)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: soraStyle(size: 13, weight: FontWeight.w600)),
            ),
            Text(dur, style: soraStyle(size: 12, color: Colors.white38)),
            const SizedBox(width: 8),
            const Icon(Icons.play_circle_outline_rounded, color: purple, size: 20),
          ],
        ),
      ),
    );
  }
}

// ── Mindmap Content ───────────────────────────────────────
class _MindmapContent extends StatelessWidget {
  final PdfDocument doc;
  const _MindmapContent({required this.doc});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mind Map', style: soraStyle(size: 24, weight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Visual topic breakdown', style: soraStyle(size: 13, color: Colors.white54)),
          const SizedBox(height: 20),
          // Mind Map Visual
          Container(
            width: double.infinity,
            height: 320,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: CustomPaint(
              painter: _MindmapPainter(),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: 20),
          // Topic breakdown cards
          Text('Topic Breakdown', style: soraStyle(size: 18, weight: FontWeight.w700)),
          const SizedBox(height: 12),
          _topicCard('Core Concepts', ['Definition', 'Types', 'Properties'], const Color(0xff9B6BFF)),
          _topicCard('Applications', ['Use Cases', 'Real World Examples', 'Case Studies'], const Color(0xff6FCF6F)),
          _topicCard('Related Topics', ['Prerequisites', 'Advanced Topics', 'Extensions'], const Color(0xffFAC775)),
          const SizedBox(height: 16),
          PrimaryButton(
            label: 'Download Mindmap',
            icon: Icons.download_rounded,
            onPressed: () => _showSnack(context, 'Mindmap downloaded!'),
          ),
        ],
      ),
    );
  }

  Widget _topicCard(String title, List<String> items, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 12, height: 12,
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Text(title, style: soraStyle(size: 14, weight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8, runSpacing: 6,
            children: items.map((item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Text(item, style: soraStyle(size: 12, color: color)),
            )).toList(),
          ),
        ],
      ),
    );
  }
}

class _MindmapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final linePaint = Paint()
      ..color = purple.withOpacity(0.3)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final centerPaint = Paint()..color = purple;
    final nodePaint = Paint()..color = const Color(0xff22222C);
    final nodeBorderPaint = Paint()
      ..color = purple.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Center node
    canvas.drawCircle(Offset(cx, cy), 36, centerPaint);
    canvas.drawCircle(Offset(cx, cy), 36, Paint()..color = purple);

    final branches = [
      {'angle': -60.0, 'label': 'Concepts'},
      {'angle': 0.0, 'label': 'Methods'},
      {'angle': 60.0, 'label': 'Examples'},
      {'angle': 120.0, 'label': 'Related'},
      {'angle': 180.0, 'label': 'Apps'},
      {'angle': 240.0, 'label': 'Theory'},
    ];

    for (final b in branches) {
      final angle = (b['angle']! as double) * math.pi / 180;
      final nx = cx + 110 * math.cos(angle);
      final ny = cy + 90 * math.sin(angle);

      canvas.drawLine(Offset(cx, cy), Offset(nx, ny), linePaint);
      canvas.drawCircle(Offset(nx, ny), 28, nodePaint);
      canvas.drawCircle(Offset(nx, ny), 28, nodeBorderPaint);

      // Draw text
      final tp = TextPainter(
        text: TextSpan(
          text: b['label'] as String,
          style: GoogleFonts.sora(
            fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white70,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 52);
      tp.paint(canvas, Offset(nx - tp.width / 2, ny - tp.height / 2));
    }

    // Center label
    final ctp = TextPainter(
      text: TextSpan(
        text: 'TOPIC',
        style: GoogleFonts.sora(
          fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();
    ctp.paint(canvas, Offset(cx - ctp.width / 2, cy - ctp.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── Questions Content ─────────────────────────────────────
class _QuestionsContent extends StatefulWidget {
  final PdfDocument doc;
  const _QuestionsContent({required this.doc});

  @override
  State<_QuestionsContent> createState() => _QuestionsContentState();
}

class _QuestionsContentState extends State<_QuestionsContent> {
  int _mode = 0; // 0=important questions, 1=quiz
  int? _selectedAnswer;
  int _quizIndex = 0;
  int _score = 0;
  bool _answered = false;

  final _importantQuestions = [
    'What are the four necessary conditions for deadlock? Explain each.',
    'Differentiate between preemptive and non-preemptive scheduling.',
    'Explain the Banker\'s Algorithm with an example.',
    'What is thrashing? How can it be prevented?',
    'Compare internal and external fragmentation.',
    'Explain the concept of virtual memory and its advantages.',
    'What is the difference between logical and physical address space?',
    'Describe the working of LRU page replacement algorithm.',
  ];

  final _quizQuestions = [
    {
      'q': 'Which scheduling algorithm gives minimum average waiting time?',
      'options': ['FCFS', 'SJF', 'Round Robin', 'Priority'],
      'correct': 1,
    },
    {
      'q': 'Deadlock can be prevented by breaking which condition?',
      'options': ['Mutual Exclusion', 'Hold and Wait', 'No Preemption', 'Any of the above'],
      'correct': 3,
    },
    {
      'q': 'Which page replacement algorithm suffers from Belady\'s anomaly?',
      'options': ['LRU', 'Optimal', 'FIFO', 'LFU'],
      'correct': 2,
    },
    {
      'q': 'What does PCB stand for?',
      'options': ['Process Control Block', 'Program Counter Buffer', 'Processor Cache Block', 'Process Cache Buffer'],
      'correct': 0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Questions & Quiz', style: soraStyle(size: 24, weight: FontWeight.w800)),
          const SizedBox(height: 16),
          // Mode switcher
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Row(
              children: [
                Expanded(child: _modeBtn('Important Q\'s', 0)),
                Expanded(child: _modeBtn('Quiz Mode', 1)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (_mode == 0) _buildImportantQuestions() else _buildQuiz(),
        ],
      ),
    );
  }

  Widget _modeBtn(String label, int mode) {
    final isSelected = _mode == mode;
    return GestureDetector(
      onTap: () => setState(() {
        _mode = mode;
        _selectedAnswer = null;
        _quizIndex = 0;
        _score = 0;
        _answered = false;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? purple : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(label,
            style: soraStyle(
                size: 13,
                weight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.white54)),
      ),
    );
  }

  Widget _buildImportantQuestions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Color(0xffFAC775), size: 18),
            const SizedBox(width: 8),
            Text('Likely Exam Questions',
                style: soraStyle(size: 16, weight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 14),
        ..._importantQuestions.asMap().entries.map(
          (e) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28, height: 28,
                  decoration: BoxDecoration(
                    color: purple.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text('${e.key + 1}',
                      style: soraStyle(size: 12, weight: FontWeight.w700, color: purple)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(e.value,
                      style: soraStyle(size: 13, color: Colors.white.withOpacity(0.8), height: 1.55)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Download Questions PDF',
          icon: Icons.download_rounded,
          onPressed: () => _showSnack(context, 'Questions PDF downloaded!'),
        ),
      ],
    );
  }

  Widget _buildQuiz() {
    if (_quizIndex >= _quizQuestions.length) {
      return _buildQuizResult();
    }
    final q = _quizQuestions[_quizIndex];
    final options = q['options'] as List<String>;
    final correct = q['correct'] as int;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress
        Row(
          children: [
            Text('Question ${_quizIndex + 1}/${_quizQuestions.length}',
                style: soraStyle(size: 13, color: Colors.white54)),
            const Spacer(),
            Text('Score: $_score',
                style: soraStyle(size: 13, weight: FontWeight.w700, color: lightPurple)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: (_quizIndex + 1) / _quizQuestions.length,
            backgroundColor: Colors.white.withOpacity(0.08),
            valueColor: const AlwaysStoppedAnimation(purple),
            minHeight: 5,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: purple.withOpacity(0.2)),
          ),
          child: Text(q['q'] as String,
              style: soraStyle(size: 15, weight: FontWeight.w600, height: 1.5)),
        ),
        const SizedBox(height: 16),
        ...options.asMap().entries.map((e) {
          Color borderColor = Colors.white.withOpacity(0.07);
          Color bgColor = cardColor;
          Color textColor = Colors.white;

          if (_answered) {
            if (e.key == correct) {
              borderColor = const Color(0xff6FCF6F);
              bgColor = const Color(0xff1A3A1A);
              textColor = const Color(0xff6FCF6F);
            } else if (e.key == _selectedAnswer && e.key != correct) {
              borderColor = const Color(0xffE24B4A);
              bgColor = const Color(0xff3A1A1A);
              textColor = const Color(0xffE24B4A);
            }
          } else if (_selectedAnswer == e.key) {
            borderColor = purple;
            bgColor = purple.withOpacity(0.1);
          }

          return GestureDetector(
            onTap: _answered
                ? null
                : () => setState(() => _selectedAnswer = e.key),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                children: [
                  Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      color: textColor.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      String.fromCharCode(65 + e.key),
                      style: soraStyle(size: 13, weight: FontWeight.w700, color: textColor),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(e.value,
                        style: soraStyle(size: 13, color: textColor, weight: FontWeight.w500)),
                  ),
                  if (_answered && e.key == correct)
                    const Icon(Icons.check_circle_rounded, color: Color(0xff6FCF6F), size: 20),
                  if (_answered && e.key == _selectedAnswer && e.key != correct)
                    const Icon(Icons.cancel_rounded, color: Color(0xffE24B4A), size: 20),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        if (!_answered)
          PrimaryButton(
            label: 'Submit Answer',
            onPressed: _selectedAnswer == null
                ? null
                : () => setState(() {
                      _answered = true;
                      if (_selectedAnswer == correct) _score++;
                    }),
          )
        else
          PrimaryButton(
            label: _quizIndex + 1 < _quizQuestions.length ? 'Next Question →' : 'See Results',
            onPressed: () => setState(() {
              _quizIndex++;
              _selectedAnswer = null;
              _answered = false;
            }),
          ),
      ],
    );
  }

  Widget _buildQuizResult() {
    final pct = (_score / _quizQuestions.length * 100).round();
    return Center(
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: purple.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(pct >= 75 ? '🎉' : pct >= 50 ? '👍' : '📚',
                style: const TextStyle(fontSize: 52)),
            const SizedBox(height: 16),
            Text('Quiz Complete!', style: soraStyle(size: 22, weight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('$_score/${_quizQuestions.length} Correct · $pct%',
                style: soraStyle(size: 16, color: lightPurple, weight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(
              pct >= 75
                  ? 'Excellent! You\'ve mastered this topic.'
                  : pct >= 50
                      ? 'Good effort! Review the weak areas.'
                      : 'Keep studying — you\'ll get there!',
              style: soraStyle(size: 13, color: Colors.white54, height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => setState(() {
                  _quizIndex = 0;
                  _score = 0;
                  _selectedAnswer = null;
                  _answered = false;
                }),
                child: Text('Try Again', style: soraStyle(size: 15, weight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ==========================================================
   PDF TO PPT PAGE
========================================================== */

class PdfToPptPage extends StatelessWidget {
  const PdfToPptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      drawer: const AppDrawer(),
      appBar: learnFluxAppBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('PDF to PPT', style: soraStyle(size: 28, weight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                'Convert long documents into concise, professional presentations.',
                style: soraStyle(size: 14, color: Colors.white54, height: 1.6),
              ),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Upload PDF', style: soraStyle(size: 20, weight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(
                      'Upload a PDF to extract key points and generate slides.',
                      style: soraStyle(size: 13, color: Colors.white54, height: 1.55),
                    ),
                    const SizedBox(height: 22),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: purple.withOpacity(0.4), width: 1.5),
                          color: purple.withOpacity(0.04),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.picture_as_pdf_rounded,
                                size: 48, color: purple.withOpacity(0.7)),
                            const SizedBox(height: 14),
                            Text('Tap to Upload PDF',
                                style: soraStyle(size: 16, weight: FontWeight.w700)),
                            const SizedBox(height: 6),
                            Text('Your PDF will become a PPT',
                                style: soraStyle(size: 12, color: Colors.white38)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    PrimaryButton(
                      label: 'Generate Presentation',
                      icon: Icons.slideshow_rounded,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text('How it works', style: soraStyle(size: 20, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              _stepCard('1', 'Upload your PDF', 'Any academic or professional document works.'),
              _stepCard('2', 'AI extracts key points', 'We identify the most important concepts.'),
              _stepCard('3', 'Download your PPT', 'Clean, ready-to-present slides in seconds.'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepCard(String step, String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: purple.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(step,
                style: soraStyle(size: 15, weight: FontWeight.w800, color: purple)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: soraStyle(size: 14, weight: FontWeight.w600)),
                const SizedBox(height: 3),
                Text(desc, style: soraStyle(size: 12, color: Colors.white54, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ==========================================================
   YOUTUBE TO PDF PAGE
========================================================== */

class YouTubeToPdfPage extends StatelessWidget {
  const YouTubeToPdfPage({super.key});

  @override
  Widget build(BuildContext context) {
    final urlController = TextEditingController();

    return Scaffold(
      backgroundColor: bg,
      drawer: const AppDrawer(),
      appBar: learnFluxAppBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('YouTube to PDF', style: soraStyle(size: 28, weight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                'Transform video lessons into structured study guides instantly.',
                style: soraStyle(size: 14, color: Colors.white54, height: 1.6),
              ),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Paste YouTube URL', style: soraStyle(size: 20, weight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(
                      'Enter a YouTube link to generate an AI-powered study guide.',
                      style: soraStyle(size: 13, color: Colors.white54, height: 1.55),
                    ),
                    const SizedBox(height: 22),
                    TextField(
                      controller: urlController,
                      style: soraStyle(size: 14),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.link_rounded, color: Colors.white38, size: 20),
                        hintText: 'https://youtube.com/watch?v=...',
                        hintStyle: soraStyle(size: 13, color: Colors.white30),
                        filled: true,
                        fillColor: inputColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: purple, width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                      ),
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      label: 'Generate PDF',
                      icon: Icons.picture_as_pdf_rounded,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text('Recent Conversions', style: soraStyle(size: 20, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              _recentCard('Python Full Course - FreeCodeCamp', '4 hours ago',
                  Icons.check_circle_rounded, const Color(0xff6FCF6F)),
              _recentCard('Machine Learning Crash Course', 'Yesterday',
                  Icons.check_circle_rounded, const Color(0xff6FCF6F)),
              _recentCard('OS Concepts - Gate Smashers', '2 days ago',
                  Icons.hourglass_top_rounded, const Color(0xffFAC775)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recentCard(String title, String time, IconData statusIcon, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xffE24B4A).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.picture_as_pdf_rounded,
                color: Color(0xffE24B4A), size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: soraStyle(size: 13, weight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(time, style: soraStyle(size: 11, color: Colors.white38)),
              ],
            ),
          ),
          Icon(statusIcon, color: statusColor, size: 20),
        ],
      ),
    );
  }
}

/* ==========================================================
   PROFILE PAGE
========================================================== */

// Simple global user profile state
class _UserProfile {
  static String name        = 'Aryan Kumar';
  static String email       = 'aryan@example.com';
  static String institution = 'Delhi University';
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _institutionCtrl;
  bool _saving = false;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl        = TextEditingController(text: _UserProfile.name);
    _emailCtrl       = TextEditingController(text: _UserProfile.email);
    _institutionCtrl = TextEditingController(text: _UserProfile.institution);

    _nameCtrl.addListener(_onChanged);
    _emailCtrl.addListener(_onChanged);
    _institutionCtrl.addListener(_onChanged);
  }

  void _onChanged() {
    final changed = _nameCtrl.text != _UserProfile.name ||
        _emailCtrl.text != _UserProfile.email ||
        _institutionCtrl.text != _UserProfile.institution;
    if (changed != _hasChanges) setState(() => _hasChanges = changed);
  }

  Future<void> _saveChanges() async {
    if (_nameCtrl.text.trim().isEmpty) {
      _showSnack(context, '⚠️ Name cannot be empty');
      return;
    }
    if (!_emailCtrl.text.contains('@')) {
      _showSnack(context, '⚠️ Enter a valid email address');
      return;
    }
    setState(() => _saving = true);
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 900));
    _UserProfile.name        = _nameCtrl.text.trim();
    _UserProfile.email       = _emailCtrl.text.trim();
    _UserProfile.institution = _institutionCtrl.text.trim();
    if (mounted) {
      setState(() {
        _saving     = false;
        _hasChanges = false;
      });
      _showSnack(context, '✅ Profile saved successfully!');
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _institutionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      drawer: const AppDrawer(),
      appBar: learnFluxAppBar(context, title: 'Profile'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Avatar header ──────────────────────────
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 100, height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [purple, Color(0xff5B3FBF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            border: Border.all(color: purple.withOpacity(0.4), width: 3),
                          ),
                          child: const Icon(Icons.person_rounded,
                              color: Colors.white, size: 52),
                        ),
                        Positioned(
                          bottom: 4, right: 4,
                          child: Container(
                            width: 28, height: 28,
                            decoration: const BoxDecoration(
                                color: purple, shape: BoxShape.circle),
                            child: const Icon(Icons.edit_rounded,
                                color: Colors.white, size: 15),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Live-updating name from state
                    Text(_UserProfile.name,
                        style: soraStyle(size: 22, weight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(_UserProfile.email,
                        style: soraStyle(size: 14, color: Colors.white54)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: purple.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: purple.withOpacity(0.3)),
                      ),
                      child: Text('Pro Plan',
                          style: soraStyle(
                              size: 13, color: lightPurple, weight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ── Stats ──────────────────────────────────
              Row(children: [
                Expanded(child: _statTile('${uploadedDocs.length}', 'Documents')),
                const SizedBox(width: 12),
                Expanded(child: _statTile('15', 'Videos')),
                const SizedBox(width: 12),
                Expanded(child: _statTile('42', 'Quizzes')),
              ]),

              const SizedBox(height: 28),

              // ── Saved details preview ──────────────────
              Text('Account Details',
                  style: soraStyle(size: 18, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Column(
                  children: [
                    _profileRow(Icons.person_rounded,   'Full Name',    _UserProfile.name),
                    _divider(),
                    _profileRow(Icons.email_rounded,     'Email',        _UserProfile.email),
                    _divider(),
                    _profileRow(Icons.school_rounded,    'Institution',  _UserProfile.institution),
                    _divider(),
                    _profileRow(Icons.calendar_month_rounded, 'Member Since', 'Jan 2024'),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ── Edit form ──────────────────────────────
              Row(
                children: [
                  Text('Edit Profile',
                      style: soraStyle(size: 18, weight: FontWeight.w700)),
                  const Spacer(),
                  if (_hasChanges)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xffFAC775).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text('Unsaved changes',
                          style: soraStyle(
                              size: 11,
                              weight: FontWeight.w600,
                              color: Color(0xffFAC775))),
                    ),
                ],
              ),
              const SizedBox(height: 14),

              // Name field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Full Name',
                      style: soraStyle(
                          size: 12, weight: FontWeight.w600, color: Colors.white54)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameCtrl,
                    style: soraStyle(size: 14),
                    decoration: InputDecoration(
                      hintText: 'Your full name',
                      hintStyle: soraStyle(size: 14, color: Colors.white30),
                      filled: true,
                      fillColor: inputColor,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: purple, width: 1.5)),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Email field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email Address',
                      style: soraStyle(
                          size: 12, weight: FontWeight.w600, color: Colors.white54)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    style: soraStyle(size: 14),
                    decoration: InputDecoration(
                      hintText: 'you@example.com',
                      hintStyle: soraStyle(size: 14, color: Colors.white30),
                      filled: true,
                      fillColor: inputColor,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: purple, width: 1.5)),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Institution field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Institution',
                      style: soraStyle(
                          size: 12, weight: FontWeight.w600, color: Colors.white54)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _institutionCtrl,
                    style: soraStyle(size: 14),
                    decoration: InputDecoration(
                      hintText: 'Your college / university',
                      hintStyle: soraStyle(size: 14, color: Colors.white30),
                      filled: true,
                      fillColor: inputColor,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: purple, width: 1.5)),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 16),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Save button — shows spinner while saving, greyed when no changes
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _hasChanges ? purple : Colors.white12,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: (_hasChanges && !_saving) ? _saveChanges : null,
                  child: _saving
                      ? const SizedBox(
                          width: 22, height: 22,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2.5))
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.save_rounded,
                                color: _hasChanges ? Colors.white : Colors.white30,
                                size: 20),
                            const SizedBox(width: 10),
                            Text(
                              'Save Changes',
                              style: soraStyle(
                                  size: 16,
                                  weight: FontWeight.w700,
                                  color: _hasChanges ? Colors.white : Colors.white30),
                            ),
                          ],
                        ),
                ),
              ),

              const SizedBox(height: 20),

              // ── Sign out ───────────────────────────────
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xff3A1A1A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: const Color(0xffE24B4A).withOpacity(0.25)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.logout_rounded,
                        color: Color(0xffE24B4A), size: 22),
                    const SizedBox(width: 12),
                    Text('Sign Out',
                        style: soraStyle(
                            size: 15,
                            weight: FontWeight.w600,
                            color: Color(0xffE24B4A))),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LandingPage()),
                        (r) => false,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: const Color(0xffE24B4A).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text('Logout',
                            style: soraStyle(
                                size: 13,
                                weight: FontWeight.w700,
                                color: Color(0xffE24B4A))),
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

  Widget _statTile(String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Text(value,
              style: soraStyle(size: 26, weight: FontWeight.w800, color: lightPurple)),
          const SizedBox(height: 4),
          Text(label, style: soraStyle(size: 11, color: Colors.white54)),
        ],
      ),
    );
  }

  Widget _profileRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: purple, size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: soraStyle(size: 11, color: Colors.white38)),
                const SizedBox(height: 2),
                Text(value,
                    style: soraStyle(size: 14, weight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Divider(
      height: 1,
      color: Colors.white.withOpacity(0.06),
      indent: 18,
      endIndent: 18);
}

/* ==========================================================
   SETTINGS PAGE
========================================================== */

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _darkMode = true;
  bool _autoProcess = true;
  bool _downloadWifi = false;
  bool _emailUpdates = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      drawer: const AppDrawer(),
      appBar: learnFluxAppBar(context, title: 'Settings'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Preferences', style: soraStyle(size: 20, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              _settingsSection([
                _toggleTile('Push Notifications', 'Get alerts for AI processing completion',
                    Icons.notifications_rounded, _notifications,
                    (v) => setState(() => _notifications = v)),
                _toggleTile('Dark Mode', 'App appearance',
                    Icons.dark_mode_rounded, _darkMode,
                    (v) => setState(() => _darkMode = v)),
                _toggleTile('Auto-Process PDFs', 'Automatically generate AI content on upload',
                    Icons.auto_awesome_rounded, _autoProcess,
                    (v) => setState(() => _autoProcess = v)),
              ]),

              const SizedBox(height: 22),
              Text('Downloads', style: soraStyle(size: 20, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              _settingsSection([
                _toggleTile('Wi-Fi Only Downloads', 'Save mobile data',
                    Icons.wifi_rounded, _downloadWifi,
                    (v) => setState(() => _downloadWifi = v)),
                _tappableTile('Storage', 'Manage downloaded files',
                    Icons.storage_rounded, '2.3 GB used'),
                _tappableTile('Clear Cache', 'Free up space',
                    Icons.cleaning_services_rounded, null),
              ]),

              const SizedBox(height: 22),
              Text('Account', style: soraStyle(size: 20, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              _settingsSection([
                _toggleTile('Email Updates', 'Receive weekly learning tips',
                    Icons.mail_rounded, _emailUpdates,
                    (v) => setState(() => _emailUpdates = v)),
                _tappableTile('Change Password', 'Update your password',
                    Icons.lock_rounded, null),
                _tappableTile('Manage Subscription', 'Pro plan · Renews Jan 2025',
                    Icons.star_rounded, 'Pro'),
              ]),

              const SizedBox(height: 22),
              Text('Support', style: soraStyle(size: 20, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              _settingsSection([
                _tappableTile('Help Center', 'FAQs and guides',
                    Icons.help_outline_rounded, null),
                _tappableTile('Send Feedback', 'Tell us what you think',
                    Icons.feedback_rounded, null),
                _tappableTile('Report a Bug', 'Help us improve',
                    Icons.bug_report_rounded, null),
              ]),

              // About section at bottom of settings
              const SizedBox(height: 22),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutPage()),
                ),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xff1E1040), Color(0xff12121C)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: purple.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: purple.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.info_rounded, color: purple, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('About LearnFlux',
                              style: soraStyle(size: 15, weight: FontWeight.w700)),
                          const SizedBox(height: 3),
                          Text('Version, team & more',
                              style: soraStyle(size: 12, color: Colors.white54)),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.arrow_forward_ios_rounded,
                          color: purple, size: 16),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Version tag
              Center(
                child: Text(
                  'LearnFlux v1.0.0 · Built with ❤️',
                  style: soraStyle(size: 12, color: Colors.white24),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _settingsSection(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: List.generate(children.length, (i) {
          return Column(
            children: [
              children[i],
              if (i < children.length - 1)
                Divider(height: 1, color: Colors.white.withOpacity(0.06), indent: 18, endIndent: 18),
            ],
          );
        }),
      ),
    );
  }

  Widget _toggleTile(String title, String subtitle, IconData icon, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: purple.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: purple, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: soraStyle(size: 14, weight: FontWeight.w600)),
                if (subtitle.isNotEmpty)
                  Text(subtitle, style: soraStyle(size: 11, color: Colors.white38)),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: purple,
          ),
        ],
      ),
    );
  }

  Widget _tappableTile(String title, String subtitle, IconData icon, String? badge) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: purple.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: purple, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: soraStyle(size: 14, weight: FontWeight.w600)),
                Text(subtitle, style: soraStyle(size: 11, color: Colors.white38)),
              ],
            ),
          ),
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: purple.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(badge,
                  style: soraStyle(size: 11, weight: FontWeight.w600, color: lightPurple)),
            )
          else
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white30, size: 14),
        ],
      ),
    );
  }
}

/* ==========================================================
   ABOUT PAGE
========================================================== */

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text('About', style: soraStyle(size: 17, weight: FontWeight.w700)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              // Logo hero
              Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xff3B1E72), Color(0xff1A0A3A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: purple.withOpacity(0.4), width: 2),
                ),
                child: const Icon(Icons.school_rounded, color: purple, size: 44),
              ),
              const SizedBox(height: 16),
              Text('LearnFlux', style: soraStyle(size: 28, weight: FontWeight.w900)),
              const SizedBox(height: 6),
              Text('Version 1.0.0',
                  style: soraStyle(size: 14, color: Colors.white38)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: purple.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: purple.withOpacity(0.25)),
                ),
                child: Text('AI Powered Education Platform',
                    style: soraStyle(size: 12, color: lightPurple)),
              ),

              const SizedBox(height: 30),

              // Mission card
              _aboutCard(
                Icons.rocket_launch_rounded,
                'Our Mission',
                'LearnFlux is built to democratize learning by harnessing the power of AI. We believe every student deserves access to smart, personalized study tools — not just those at top universities.',
              ),

              _aboutCard(
                Icons.auto_awesome_rounded,
                'What We Do',
                'We transform your study materials — PDFs, YouTube videos, notes — into interactive lessons, visual mindmaps, smart quizzes, and AI-generated video summaries.',
              ),

              _aboutCard(
                Icons.groups_rounded,
                'Our Team',
                'A passionate team of engineers, educators, and designers working at the intersection of AI and education to reshape how the next generation learns.',
              ),

              const SizedBox(height: 10),

              // Feature highlights
              Text('Key Features', style: soraStyle(size: 18, weight: FontWeight.w700)),
              const SizedBox(height: 14),

              Wrap(
                spacing: 10, runSpacing: 10,
                children: [
                  _featureBadge(Icons.video_collection_rounded, 'Video Lessons'),
                  _featureBadge(Icons.account_tree_rounded, 'Mind Maps'),
                  _featureBadge(Icons.quiz_rounded, 'Smart Quizzes'),
                  _featureBadge(Icons.slideshow_rounded, 'PDF to PPT'),
                  _featureBadge(Icons.smart_display_rounded, 'YouTube to PDF'),
                  _featureBadge(Icons.auto_awesome_rounded, 'AI Summaries'),
                ],
              ),

              const SizedBox(height: 28),

              // Links
              _linkTile(Icons.privacy_tip_rounded, 'Privacy Policy'),
              _linkTile(Icons.description_rounded, 'Terms of Service'),
              _linkTile(Icons.star_rounded, 'Rate the App'),
              _linkTile(Icons.share_rounded, 'Share LearnFlux'),

              const SizedBox(height: 30),

              Text('Made with ❤️ for students everywhere',
                  style: soraStyle(size: 13, color: Colors.white38),
                  textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text('© 2024 LearnFlux. All rights reserved.',
                  style: soraStyle(size: 11, color: Colors.white24),
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  Widget _aboutCard(IconData icon, String title, String desc) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: purple.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: purple, size: 20),
              ),
              const SizedBox(width: 12),
              Text(title, style: soraStyle(size: 16, weight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          Text(desc, style: soraStyle(size: 13, color: Colors.white60, height: 1.65)),
        ],
      ),
    );
  }

  Widget _featureBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: purple, size: 16),
          const SizedBox(width: 6),
          Text(label, style: soraStyle(size: 12, weight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _linkTile(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white54, size: 20),
          const SizedBox(width: 14),
          Text(label, style: soraStyle(size: 14, weight: FontWeight.w500)),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white30, size: 14),
        ],
      ),
    );
  }
}

/* ==========================================================
   UTILITY
========================================================== */

void _showSnack(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg, style: soraStyle(size: 13)),
      backgroundColor: const Color(0xff22222C),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ),
  );
}