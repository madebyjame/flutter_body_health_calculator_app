import 'package:material_ui/material_ui.dart';

class BmiUi extends StatefulWidget {
  const BmiUi({super.key});

  @override
  State<BmiUi> createState() => _BmiUiState();
}

class _BmiUiState extends State<BmiUi> {
  // colors used on this page
  static const Color mainOrange = Color.fromARGB(255, 230, 81, 0);
  static const Color softCream = Color.fromARGB(255, 250, 243, 240);
  static const Color resultBg = Color.fromARGB(255, 255, 224, 204);

  // controllers for the two input boxes
  final TextEditingController weightKgCtrl = TextEditingController();
  final TextEditingController heightCmCtrl = TextEditingController();

  // values shown on screen
  String bmiText = '0.00';
  String bmiMeaning = 'ยังไม่ได้คำนวณ';

  @override
  void dispose() {
    weightKgCtrl.dispose();
    heightCmCtrl.dispose();
    super.dispose();
  }

  // show a red SnackBar with the given message
  void showRedAlert(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  // turn a BMI value into a Thai description
  String describeBmi(double bmi) {
    if (bmi < 18.5) {
      return 'น้ำหนักต่ำกว่าเกณฑ์';
    } else if (bmi <= 22.9) {
      return 'น้ำหนักสมส่วน';
    } else if (bmi <= 24.9) {
      return 'น้ำหนักเกิน';
    } else if (bmi <= 29.9) {
      return 'โรคอ้วนระดับ 1';
    } else {
      return 'โรคอ้วนระดับ 2';
    }
  }

  void onCalculatePressed() {
    if (weightKgCtrl.text.trim().isEmpty) {
      showRedAlert('กรุณากรอกน้ำหนัก (kg)');
      return;
    }
    if (heightCmCtrl.text.trim().isEmpty) {
      showRedAlert('กรุณากรอกส่วนสูง (cm)');
      return;
    }

    final double? weightKg = double.tryParse(weightKgCtrl.text.trim());
    final double? heightCm = double.tryParse(heightCmCtrl.text.trim());
    if (weightKg == null || heightCm == null || weightKg <= 0 || heightCm <= 0) {
      showRedAlert('กรุณากรอกตัวเลขที่มากกว่า 0');
      return;
    }

    // BMI = weight / (height in metres)^2
    final double heightM = heightCm / 100;
    final double bmi = weightKg / (heightM * heightM);

    setState(() {
      bmiText = bmi.toStringAsFixed(2);
      bmiMeaning = describeBmi(bmi);
    });
  }

  void onResetPressed() {
    setState(() {
      weightKgCtrl.clear();
      heightCmCtrl.clear();
      bmiText = '0.00';
      bmiMeaning = 'ยังไม่ได้คำนวณ';
    });
    FocusScope.of(context).unfocus();
  }

  // one labelled number input box
  Widget buildNumberField({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: mainOrange,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: Colors.orange.shade200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: mainOrange, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: softCream,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'คำนวณค่าดัชนีมวลกาย (BMI)',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: mainOrange,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Image.asset(
                'assets/images/bmi.png',
                width: screenWidth * 0.35,
                height: screenWidth * 0.35,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 24),
            buildNumberField(
              label: 'น้ำหนัก (kg)',
              hint: 'เช่น 60',
              controller: weightKgCtrl,
            ),
            const SizedBox(height: 16),
            buildNumberField(
              label: 'ส่วนสูง (cm)',
              hint: 'เช่น 170',
              controller: heightCmCtrl,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onCalculatePressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: mainOrange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('คำนวณ BMI', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: resultBg,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Text(
                    'ค่า BMI ของคุณ',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    bmiText,
                    style: const TextStyle(
                      color: mainOrange,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    bmiMeaning,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onResetPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: mainOrange,
                side: const BorderSide(color: mainOrange),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('ล้างข้อมูล', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
