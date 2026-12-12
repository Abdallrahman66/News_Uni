import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NewsAppBar extends StatelessWidget {
  final String sectionTitle;

  const NewsAppBar({super.key, required this.sectionTitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Newsly',
            style: GoogleFonts.bodoniModa(
              fontSize: 38,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
              color: const Color(0xFF092E2A),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            sectionTitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF8F8779),
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
