import 'package:material_ui/material_ui.dart';

class BmrUi extends StatefulWidget {
  const BmrUi({super.key});

  @override
  State<BmrUi> createState() => _BmrUiState();
}

class _BmrUiState extends State<BmrUi> {
  // colors used on this page
  static const Color mainOrange = Color.fromARGB(255, 230, 81, 0);
  static const Color softCream = Color.fromARGB(255, 250, 243, 240);
  static const Color resultBg = Color.fromARGB(255, 255, 224, 204);
  static const Color maleBlue = Color.fromARGB(255, 30, 136, 229);
  static const Color femalePink = Color.fromARGB(255, 236, 64, 122);
  static const Color offGrey = Color.fromARGB(255, 189, 189, 189);

  // controllers for the input boxes
  final TextEditingController weightKgCtrl = TextEditingController();
  final TextEditingController heightCmCtrl = TextEditingController();
  final TextEditingController ageYearCtrl = TextEditingController();

  // true = male (default), false = female
  bool isMaleSelected = true;

  // value shown on screen
  String bmrText = '0.00';

  @override
  void dispose() {
    weightKgCtrl.dispose();
    heightCmCtrl.dispose();
    ageYearCtrl.dispose();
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

  void onCalculatePressed() {
    if (weightKgCtrl.text.trim().isEmpty) {
      showRedAlert('กรุณากรอกน้ำหนัก (kg)');
      return;
    }
    if (heightCmCtrl.text.trim().isEmpty) {
      showRedAlert('กรุณากรอกส่วนสูง (cm)');
      return;
    }
    if (ageYearCtrl.text.trim().isEmpty) {
      showRedAlert('กรุณากรอกอายุ (ปี)');
      return;
    }

    final double? w = double.tryParse(weightKgCtrl.text.trim());
    final double? h = double.tryParse(heightCmCtrl.text.trim());
    final double? age = double.tryParse(ageYearCtrl.text.trim());
    if (w == null || h == null || age == null || w <= 0 || h <= 0 || age <= 0) {
      showRedAlert('กรุณากรอกตัวเลขที่มากกว่า 0');
      return;
    }

    // Harris-Benedict (revised) equation
    final double bmr = isMaleSelected
        ? 88.362 + (13.397 * w) + (4.799 * h) - (5.677 * age)
        : 447.593 + (9.247 * w) + (3.098 * h) - (4.330 * age);

    setState(() {
      bmrText = bmr.toStringAsFixed(2);
    });
  }

  void onResetPressed() {
    setState(() {
      weightKgCtrl.clear();
      heightCmCtrl.clear();
      ageYearCtrl.clear();
      isMaleSelected = true;
      bmrText = '0.00';
    });
    FocusScope.of(context).unfocus();
  }

  // gender button: coloured when selected, grey when not
  Widget buildGenderButton({
    required String label,
    required IconData icon,
    required bool selected,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: selected ? activeColor : offGrey,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  // one labelled number input box
  Widget buildNumberField({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool decimal = true,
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
          keyboardType: TextInputType.numberWithOptions(decimal: decimal),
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
              'คำนวณแคลอรี่ที่ร่างกายต้องการ (BMR)',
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
                'assets/images/bmr.png',
                width: screenWidth * 0.35,
                height: screenWidth * 0.35,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                buildGenderButton(
                  label: 'ชาย',
                  icon: Icons.male,
                  selected: isMaleSelected,
                  activeColor: maleBlue,
                  onTap: () {
                    setState(() {
                      isMaleSelected = true;
                    });
                  },
                ),
                const SizedBox(width: 12),
                buildGenderButton(
                  label: 'หญิง',
                  icon: Icons.female,
                  selected: !isMaleSelected,
                  activeColor: femalePink,
                  onTap: () {
                    setState(() {
                      isMaleSelected = false;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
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
            const SizedBox(height: 16),
            buildNumberField(
              label: 'อายุ (ปี)',
              hint: 'เช่น 20',
              controller: ageYearCtrl,
              decimal: false,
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
              child: const Text('คำนวณ BMR', style: TextStyle(fontSize: 16)),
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
                    'ร่างกายต้องการพลังงาน',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    bmrText,
                    style: const TextStyle(
                      color: mainOrange,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'kcal/day',
                    style: TextStyle(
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
