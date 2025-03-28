import 'package:camille_teste_1/app/galery/model/character_model.dart';
import 'package:camille_teste_1/app/galery/widgets/characters_carousel_widget.dart';
import 'package:camille_teste_1/app/utils/spacing.dart';
import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  final List<CharacterModel> characters;
  final bool isLoading;  

  const HeaderSection({super.key, required this.characters, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    String mesAtual = _getNomeDoMes(now.month);

    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color: Colors.grey[800],
          ),
        ),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: Spacing.large),
              Text(
                "DESTAQUES DE $mesAtual".toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                "Confira os herois que mais salvaram vidas no mês!",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: Spacing.large),
              CharacterCarousel(
                characters: characters,
                isLoading: isLoading,  
              ),
              SizedBox(height: Spacing.large),
              Container(
                width: double.infinity,
                height: 1,
                color: Colors.red,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String _getNomeDoMes(int mes) {
  const meses = [
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
    'Julho',
    'Agosto',
    'Setembro',
    'Outubro',
    'Novembro',
    'Dezembro'
  ];
  return meses[mes - 1];
}
