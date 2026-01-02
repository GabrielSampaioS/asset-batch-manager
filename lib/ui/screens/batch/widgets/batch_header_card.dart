import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/*Não itulizado, trocado pelo appBar no batch_form_screen*/

class BatchHeaderCard extends StatelessWidget {
  final String assetTypeTitle;
  final String responsible;
  final DateTime createdAt;

  const BatchHeaderCard({
    super.key,
    required this.assetTypeTitle,
    required this.responsible,
    required this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Column(
      children: [
        // HEADER igual AppBar
        Container(
          width: double.infinity,
          height: kToolbarHeight + topPadding,
          padding: EdgeInsets.only(top: topPadding, left: 16, right: 16),
          color: const Color(0xFF0A8EC7),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/logotipo_B.svg',
                height: 38,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                assetTypeTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        // CONTEÚDO (inalterado / comentado)
      ],
    );
  }
}
