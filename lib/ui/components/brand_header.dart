import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Brandheader extends StatelessWidget {
  const Brandheader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Logo
        SvgPicture.asset('assets/icons/logotipo_BS.svg', width: 80, height: 80),
        const SizedBox(height: 16),

        // Título
        Text(
          'Soluções em sistemas',
          style: TextStyle(
            color: const Color(0XFF032B3A),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 48),
      ],
    );
  }
}
