import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Betakati - My Digital Card',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Cairo',
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.cyan.shade900,
                  Colors.blueGrey.shade900,
                  const Color(0xFF001219),
                ],
              ),
            ),
          ),
          // Decorative background circles
          Positioned(
            top: -50,
            right: -50,
            child: _buildDecorativeCircle(200, Colors.cyan.withOpacity(0.1)),
          ),
          Positioned(
            bottom: 100,
            left: -30,
            child: _buildDecorativeCircle(150, Colors.blue.withOpacity(0.05)),
          ),
          
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Profile Image with premium border
                      _buildProfileImage(),
                      const SizedBox(height: 24),
                      
                      // Name with enhanced typography
                      const Text(
                        'تاج الدين يوسف',
                        style: TextStyle(
                          fontSize: 34.0,
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                      
                      // Role with subtle styling
                      Text(
                        'مصمم مواقع وتطبيقات ذكية',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.cyan.shade200,
                          fontSize: 18.0,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      
                      const SizedBox(height: 15),
                      
                      // Divider with gradient style
                      SizedBox(
                        width: 150,
                        child: Divider(
                          color: Colors.cyan.shade100.withOpacity(0.3),
                          thickness: 1,
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Glassmorphic Contact Cards
                      ContactCard(
                        icon: FontAwesomeIcons.whatsapp,
                        label: 'واتساب / اتصال',
                        value: '+964 774 940 412',
                        onTap: () => _launchURL('https://wa.me/964774940412'),
                      ),
                      ContactCard(
                        icon: Icons.alternate_email_rounded,
                        label: 'البريد الإلكتروني',
                        value: 'eng.tajaldeen@gmail.com',
                        onTap: () => _launchURL('mailto:eng.tajaldeen@gmail.com'),
                      ),
                      ContactCard(
                        icon: Icons.location_on_rounded,
                        label: 'الموقع',
                        value: 'العراق، بغداد',
                        onTap: () => _launchURL('https://www.google.com/maps/search/?api=1&query=Baghdad,Iraq'),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Social Media Section
                      const Text(
                        'تابعني على',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSocialIcon(
                            FontAwesomeIcons.github,
                            'https://github.com/engtajaldeenalsbri-jpg',
                          ),
                          const SizedBox(width: 20),
                          _buildSocialIcon(
                            FontAwesomeIcons.instagram,
                            'https://www.instagram.com/ta_er11?igsh=ZWJ0MGxoMTFqNmZ6',
                          ),
                          const SizedBox(width: 20),
                          _buildSocialIcon(
                            FontAwesomeIcons.facebook,
                            'https://www.facebook.com/share/1DVf8tUT9Z/',
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDecorativeCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }

  Widget _buildProfileImage() {
    return Container(
      padding: const EdgeInsets.all(6.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Colors.cyan, Colors.blue.shade900],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.cyan.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(4.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: const CircleAvatar(
          radius: 70.0,
          backgroundImage: AssetImage('images/taj.jpeg'),
        ),
      ),
    );
  }

  Widget _buildSocialIcon(dynamic icon, String url) {
    return InkWell(
      onTap: () => _launchURL(url),
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: _buildIconWidget(icon, Colors.white, 24),
      ),
    );
  }

  Widget _buildIconWidget(dynamic icon, Color color, double size) {
    if (icon is IconData) {
      return Icon(icon, color: color, size: size);
    } else {
      return FaIcon(icon, color: color, size: size);
    }
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      // Could show a snackbar if it fails
    }
  }
}

class ContactCard extends StatelessWidget {
  final dynamic icon;
  final String label;
  final String value;

  const ContactCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.15),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.cyan.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _buildIconWidget(icon, Colors.cyan.shade300, 24),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: TextStyle(
                            color: Colors.cyan.shade100,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          value,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white.withOpacity(0.3),
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconWidget(dynamic icon, Color color, double size) {
    if (icon is IconData) {
      return Icon(icon, color: color, size: size);
    } else {
      return FaIcon(icon, color: color, size: size);
    }
  }
}

