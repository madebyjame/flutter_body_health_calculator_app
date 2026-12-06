import 'package:flutter_body_health_calculator_app/views/home_ui.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    // ให้หน่วงเวลา 3 วินาที แล้วเปิดหน้าจอ HomeUi() แบบย้อนกลับไม่ได้
    Future.delayed(
        // เวลาที่หน่วง
        Duration(seconds: 3),
        // เมื่อครบเวลาที่หน่วงแล้วจะให้ทำอะไร
        () {
      if (!mounted) return;
      // เปิดหน้าจอ HomeUi() แบบย้อนกลับไม่ได้
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeUi()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final logoSize = screenSize.shortestSide * 0.35;
    final titleFontSize = screenSize.shortestSide * 0.06;
    final progressSize = screenSize.shortestSide * 0.08;

    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: logoSize,
                height: logoSize,
                fit: BoxFit.contain,
              ),
              SizedBox(height: screenSize.height * 0.03),
              Text(
                'Body Health Calculator',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: screenSize.height * 0.04),
              SizedBox(
                width: progressSize,
                height: progressSize,
                child: const CircularProgressIndicator(
                  color: Colors.yellow,
                  strokeWidth: 4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
