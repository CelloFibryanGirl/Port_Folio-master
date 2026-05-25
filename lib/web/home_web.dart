import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_port_folio/component.dart';

class HomeWeb extends StatefulWidget {
  const HomeWeb({super.key});

  @override
  State<HomeWeb> createState() => _HomeWebState();
}

class _HomeWebState extends State<HomeWeb> {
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
          drawer: const Drawer(),
          appBar: AppBar(
            backgroundColor: Colors.white.withOpacity(0.9),
            elevation: 2.0,
            shadowColor: Colors.black12,
            title: NavBar(halamanNotif: _halamanController),
            iconTheme: const IconThemeData(size: 20, color: Colors.black87),
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.3),
                          blurRadius: 25,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 114,
                      backgroundColor: Colors.teal[700],
                      child: const CircleAvatar(
                        radius: 110,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 105,
                          backgroundColor: Colors.grey,
                          backgroundImage: AssetImage("assets/profil.jpg"),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 50),

                  Container(
                    width: 550,
                    height: 320,
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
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
                              ? _buildHomeContent()
                              : _buildAboutContent(),
                        );
                      },
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ====== KONTEN JIKA MENU HOME DIKLIK ======
  Widget _buildHomeContent() {
    return Column(
      key: const ValueKey('HomeContent'),
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "WELCOME TO MY SPACE!,",
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.teal[700],
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "HOLAAA!",
          style: GoogleFonts.bonaNova(
            fontSize: 55,
            fontWeight: FontWeight.w900,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Container(width: 40, height: 2, color: Colors.teal),
            const SizedBox(width: 10),
            Text(
              "Silakan klik menu About Me untuk melihat profil saya.",
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.grey[600],
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutContent() {
    return Column(
      key: const ValueKey('AboutContent'),
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "GET TO KNOW ME!",
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.teal[700],
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          "BIODATA SAYA",
          style: GoogleFonts.bonaNova(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 20),
        Divider(color: Colors.grey[200], thickness: 1.5),
        const SizedBox(height: 15),
        _buildInfoRow(Icons.person_outline, "Nama", "Cello Fibryan Girl"),
        const SizedBox(height: 12),
        _buildInfoRow(Icons.school_outlined, "Jurusan", "Sistem Teknologi Informasi (STI)"),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.teal[600], size: 22),
        const SizedBox(width: 15),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(fontSize: 16, color: Colors.black87),
            children: [
              TextSpan(text: "$label: ", style: const TextStyle(fontWeight: FontWeight.w600)),
              TextSpan(text: value, style: TextStyle(color: Colors.grey[700])),
            ],
          ),
        ),
      ],
    );
  }
}