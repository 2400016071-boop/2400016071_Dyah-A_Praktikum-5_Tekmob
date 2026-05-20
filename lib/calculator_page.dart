import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController angka1Controller = TextEditingController();
  final TextEditingController angka2Controller = TextEditingController();

  String hasil = "0";

  void hitung(String operasi) {
    if (angka1Controller.text.isEmpty || angka2Controller.text.isEmpty) {
      setState(() {
        hasil = "Input kosong";
      });
      return;
    }

    double a = double.parse(angka1Controller.text);
    double b = double.parse(angka2Controller.text);

    double result = 0;

    if (operasi == "+") {
      result = a + b;
    } else if (operasi == "-") {
      result = a - b;
    } else if (operasi == "×") {
      result = a * b;
    } else if (operasi == "%") {
      if (b == 0) {
        setState(() {
          hasil = "Tidak bisa dibagi 0";
        });
        return;
      }
      result = a / b;
    }

    setState(() {
      hasil = result.toString();
    });
  }

  void clearAll() {
    angka1Controller.clear();
    angka2Controller.clear();

    setState(() {
      hasil = "0";
    });
  }

  Widget tombolOperasi(String simbol, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 70,
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: Text(
              simbol,
              style: const TextStyle(
                fontSize: 26,
                color: Color(0xff0F5CC0),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget inputField(String hint, TextEditingController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: hint, // 🔥 ini jadi tulisan di dalam kotak
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xff0F5CC0),
        title: const Text(
          "Calculator",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                hasil,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff0B1736),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 cuma ini yang berubah (label dihapus)
            inputField("Enter first number", angka1Controller),
            inputField("Enter second number", angka2Controller),

            const SizedBox(height: 20),

            Row(
              children: [
                tombolOperasi("+", () => hitung("+")),
                tombolOperasi("-", () => hitung("-")),
              ],
            ),
            Row(
              children: [
                tombolOperasi("×", () => hitung("×")),
                tombolOperasi("%", () => hitung("%")),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: clearAll,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff0F5CC0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "CLEAR ALL",
                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 2,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
