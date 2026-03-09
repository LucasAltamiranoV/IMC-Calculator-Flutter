import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int weight;

  const ImcResultScreen({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: toolBar(),
      body: bodyResult(context),
    );
  }

  Padding bodyResult(BuildContext context) {
    double fixeHeight = height / 100;
    double imcResult = weight / (fixeHeight * fixeHeight);


    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tu resultado:',
            style: TextStyle(
              fontSize: 38,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 32, bottom: 32),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(16),
                ),
                
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      getResultadoTexto(imcResult),
                      style: TextStyle(color: getResultadoColor(imcResult), fontSize: 24, fontWeight: FontWeight.bold),),
                    Center(
                      child: Text(
                        '${imcResult.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 56,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      getInterpretacion(imcResult),
                      textAlign: TextAlign.center, 
                    style: TextStyle(color: Colors.white, fontSize: 24)),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
              ),
              child: Text('FINALIZAR', style: TextStyles.bodyText),
            ),
          ),
        ],
      ),
    );
  }

  AppBar toolBar() {
    return AppBar(
      title: Text('resultado'),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    );
  }
}

String getResultadoTexto(double imc) {
    if (imc >= 25) return 'SOBREPESO';
    if (imc > 18.5) return 'NORMAL';
    return 'BAJO PESO';
  }

  String getInterpretacion(double imc) {
    if (imc >= 25) return 'Estás por encima de lo óptimo para tu peso y altura.';
    if (imc > 18.5) return '¡Tienes un peso corporal normal, buen trabajo!';
    return 'Tienes un peso corporal inferior al normal.';
  }

  Color getResultadoColor(double imc) {
    if (imc >= 25) return Colors.red;
    if (imc > 18.5) return Colors.green;
    return Colors.yellow;
  }