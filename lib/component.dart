import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NavBar extends StatefulWidget {
  // Ditambahkan tanda tanya (?) agar parameter ini TIDAK WAJIB. Jadi anti-eror!
  final ValueNotifier<String>? halamanNotif;

  const NavBar({super.key, this.halamanNotif}); // Kata 'required' dihapus

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool isHome = false;
  bool isAbout = false;

  // Notifier cadangan internal jika dari luar tidak dikirim
  late ValueNotifier<String> _aktifNotifier;

  @override
  void initState() {
    super.initState();
    _aktifNotifier = widget.halamanNotif ?? ValueNotifier<String>('home');
  }

  @override
  void didUpdateWidget(covariant NavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.halamanNotif != oldWidget.halamanNotif) {
      _aktifNotifier = widget.halamanNotif ?? ValueNotifier<String>('home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: _aktifNotifier,
      builder: (context, halamanAktif, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- TOMBOL HOME ---
            GestureDetector(
              onTap: () {
                _aktifNotifier.value = 'home';
              },
              child: MouseRegion(
                onEnter: (_) => setState(() => isHome = true),
                onExit: (_) => setState(() => isHome = false),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "Home",
                    style: (isHome || halamanAktif == 'home')
                        ? GoogleFonts.gabriela(
                      color: Colors.blue,
                      fontSize: 30,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blueAccent,
                    )
                        : GoogleFonts.odibeeSans(color: Colors.green, fontSize: 30),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 20),

            // --- TOMBOL ABOUT ME ---
            GestureDetector(
              onTap: () {
                _aktifNotifier.value = 'about';
              },
              child: MouseRegion(
                onEnter: (_) => setState(() => isAbout = true),
                onExit: (_) => setState(() => isAbout = false),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "About Me",
                    style: (isAbout || halamanAktif == 'about')
                        ? GoogleFonts.gabriela(
                      color: Colors.blue,
                      fontSize: 30,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blueAccent,
                    )
                        : GoogleFonts.babylonica(color: Colors.green, fontSize: 30),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}