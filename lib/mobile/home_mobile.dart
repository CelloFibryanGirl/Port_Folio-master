import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_port_folio/component.dart';

class HomeMobile extends StatefulWidget {
  const HomeMobile({super.key});

  @override
  State<HomeMobile> createState() => _HomeMobileState();
}

class _HomeMobileState extends State<HomeMobile> {
  final ValueNotifier<String> _halamanController = ValueNotifier<String>('home');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.grey[100]!, Colors.white],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.white.withOpacity(0.9),
            elevation: 2.0,
            shadowColor: Colors.black12,
            title: NavBar(halamanNotif: _halamanController),
            iconTheme: const IconThemeData(size: 18, color: Colors.black87),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),

                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.25),
                          blurRadius: 20,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 86,
                      backgroundColor: Colors.teal[700],
                      child: const CircleAvatar(
                        radius: 83,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 78,
                          backgroundColor: Colors.grey,
                          backgroundImage: AssetImage("assets/profil.jpg"),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 280),
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: ValueListenableBuilder<String>(
                        valueListenable: _halamanController,
                        builder: (context, halamanAktif, child) {
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            child: halamanAktif == 'home'
                                ? _buildHomeContentMobile()
                                : _buildAboutContentMobile(),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHomeContentMobile() {
    return Column(
      key: const ValueKey('HomeContentMobile'),
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "WELCOME TO MY SPACE,",
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.teal[700],
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "HOLAAA!",
          style: GoogleFonts.bonaNova(
            fontSize: 42,
            fontWeight: FontWeight.w900,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 25,
              height: 2,
              color: Colors.teal,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "Silakan klik menu About Me untuk mengenal saya.",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutContentMobile() {
    return Column(
      key: const ValueKey('AboutContentMobile'),
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "GET TO KNOW ME",
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.teal[700],
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "BIODATA SAYA",
          style: GoogleFonts.bonaNova(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 15),
        Divider(color: Colors.grey[200], thickness: 1.5),
        const SizedBox(height: 15),
        _buildInfoRowMobile(Icons.person_outline, "Nama", "Cello Fibryan Girl"),
        const SizedBox(height: 14),
        _buildInfoRowMobile(Icons.school_outlined, "Jurusan", "Sistem Teknologi Informasi (STI)"),
      ],
    );
  }

  Widget _buildInfoRowMobile(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.teal[600], size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(fontSize: 15, color: Colors.black87, height: 1.3),
              children: [
                TextSpan(text: "$label: \n", style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black54)),
                TextSpan(text: value, style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}