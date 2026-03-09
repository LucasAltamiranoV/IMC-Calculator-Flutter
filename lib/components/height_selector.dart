import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

//PASAMOS A STATELESS PORQUE YA NO SE CREAN DATOS AQUI DENTRO, LOS PASA EL PADRE!
//LUEGO ESOS MISMO SE DEVUELVEN

class HeightSelector extends StatelessWidget { 

//SE CREAN VARIABLES PARA GUARDAR LOS DATOS QUE VIENEN DE AFUERA
  final double currentHeight;
  final Function(double) onChanged; // ESTO SE OCUPA PARA PASAR EL DATO HACIA AFUERA
  // EN CASO DE NO TENER QUE MANDAR DATO A NADIE, SOLO OCUPO EL SETSTATE

  const HeightSelector({super.key, required this.currentHeight, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text('ALTURA', style: TextStyles.bodyText),
            ),
            Text('$currentHeight cm', 
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold
                )
                ),
            Slider(value: currentHeight.toDouble(), 
            onChanged: onChanged,
            min: 150,
            max: 220,
            divisions: 70,
            label: '${currentHeight.toStringAsFixed(0)} cm',
            activeColor: AppColors.primary,
            )
          ],
        ),
      ),
    );
  }
}