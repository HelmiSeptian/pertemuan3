import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Kalkulator BMI",
      home: const KalkulatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  double? _bmiResult;
  String _bmiInterpretation = "Silahkan masukkan data Anda";
  String _gender = "Laki-laki"; // default gender

  void _calculateBMI() {
    final double weight = double.tryParse(_weightController.text) ?? 0;
    final double heightInCM = double.tryParse(_heightController.text) ?? 0;

    if (weight <= 0 || heightInCM <= 0) {
      setState(() {
        _bmiResult = null;
        _bmiInterpretation = "Data tidak valid";
      });
      return;
    }

    setState(() {
      final double heightInM = heightInCM / 100;
      final double bmi = weight / (heightInM * heightInM);
      _bmiResult = bmi;

      // Interpretasi BMI berdasarkan gender
      if (_gender == "Laki-laki") {
        if (bmi < 18.5) {
          _bmiInterpretation = "Kekurangan berat badan";
        } else if (bmi < 25) {
          _bmiInterpretation = "Berat badan ideal";
        } else if (bmi < 30) {
          _bmiInterpretation = "Kelebihan berat badan";
        } else {
          _bmiInterpretation = "Obesitas";
        }
      } else {
        // Perempuan
        if (bmi < 18) {
          _bmiInterpretation = "Kekurangan berat badan";
        } else if (bmi < 24) {
          _bmiInterpretation = "Berat badan ideal";
        } else if (bmi < 29) {
          _bmiInterpretation = "Kelebihan berat badan";
        } else {
          _bmiInterpretation = "Obesitas";
        }
      }
    });
  }

  void _resetFields() {
    setState(() {
      _weightController.clear();
      _heightController.clear();
      _bmiResult = null;
      _bmiInterpretation = "Silahkan masukkan data Anda";
      _gender = "Laki-laki";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("KALKULATOR BMI"),
        backgroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Berat
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Berat Badan (kg)",
                icon: const Icon(Icons.monitor_weight),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Input Tinggi
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Tinggi Badan (cm)",
                icon: const Icon(Icons.height),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Pilih Gender
            Row(
              children: [
                const Icon(Icons.person),
                const SizedBox(width: 10),
                const Text("Jenis Kelamin: "),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButton<String>(
                    value: _gender,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                        value: "Laki-laki",
                        child: Text("Laki-laki"),
                      ),
                      DropdownMenuItem(
                        value: "Perempuan",
                        child: Text("Perempuan"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _gender = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Tombol Hitung
            ElevatedButton(
              onPressed: _calculateBMI,
              child: const Text("Hitung BMI"),
            ),
            const SizedBox(height: 10),

            // Tombol Reset
            OutlinedButton(
              onPressed: _resetFields,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.amber),
              ),
              child: const Text("Reset"),
            ),
            const SizedBox(height: 40),

            const Text(
              "Hasil",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Hasil BMI
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber[400],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    _bmiResult?.toStringAsFixed(1) ?? '--',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _bmiInterpretation,
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
