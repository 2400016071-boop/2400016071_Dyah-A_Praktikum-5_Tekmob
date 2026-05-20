import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String angka = "";
  double angkaPertama = 0;
  String operasi = "";
  String hasil = "0";

  void tekanAngka(String value) {
    setState(() {
      angka += value;
      hasil = angka;
    });
  }

  void pilihOperasi(String op) {
    if (angka.isEmpty) return;

    angkaPertama = double.parse(angka);
    operasi = op;

    setState(() {
      angka = "";
    });
  }

  void hitungHasil() {
    if (angka.isEmpty) return;

    double angkaKedua = double.parse(angka);
    double result = 0;

    if (operasi == "+") {
      result = angkaPertama + angkaKedua;
    } else if (operasi == "-") {
      result = angkaPertama - angkaKedua;
    } else if (operasi == "×") {
      result = angkaPertama * angkaKedua;
    } else if (operasi == "÷") {
      if (angkaKedua == 0) {
        setState(() {
          hasil = "Error";
        });
        return;
      }

      result = angkaPertama / angkaKedua;
    }

    setState(() {
      hasil = result.toString();
      angka = result.toString();
    });
  }

  void clear() {
    setState(() {
      angka = "";
      hasil = "0";
      operasi = "";
      angkaPertama = 0;
    });
  }

  Widget tombolAngka(String text) {
    return SizedBox(
      width: 60,
      height: 60,

      child: ElevatedButton(
        onPressed: () => tekanAngka(text),

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          elevation: 3,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 24,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget tombolOperasi(String text) {
    return SizedBox(
      width: 60,
      height: 60,

      child: ElevatedButton(
        onPressed: () => pilihOperasi(text),

        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff2563EB),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FC),

      appBar: AppBar(
        title: const Text("Kalkulator"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,

                  children: [
                    Text(
                      operasi,
                      style: const TextStyle(fontSize: 22, color: Colors.grey),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      hasil,
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1F2937),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  tombolAngka("7"),
                  tombolAngka("8"),
                  tombolAngka("9"),
                  tombolOperasi("÷"),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  tombolAngka("4"),
                  tombolAngka("5"),
                  tombolAngka("6"),
                  tombolOperasi("×"),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  tombolAngka("1"),
                  tombolAngka("2"),
                  tombolAngka("3"),
                  tombolOperasi("-"),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  tombolAngka("0"),

                  SizedBox(
                    width: 60,
                    height: 60,

                    child: ElevatedButton(
                      onPressed: clear,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: const Text(
                        "C",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: 60,
                    height: 60,

                    child: ElevatedButton(
                      onPressed: hitungHasil,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: const Text(
                        "=",
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  tombolOperasi("+"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
