import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_body_health_calculator_app/views/splash_screen_ui.dart';
import 'package:material_ui/material_ui.dart';

//--------------------------------------------------------------------
void main() {
  runApp(
    const FlutterBodyHealthCalculator(),
  );
}

//---------------------------------------------------------------------
class FlutterBodyHealthCalculator extends StatefulWidget {
  const FlutterBodyHealthCalculator({super.key});

  @override
  State<FlutterBodyHealthCalculator> createState() =>
      _FlutterBodyHealthCalculatorState();
}

class _FlutterBodyHealthCalculatorState
    extends State<FlutterBodyHealthCalculator> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(),
      ),
    );
  }
}
