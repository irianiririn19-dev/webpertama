import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MENERAPKAN WIDGET',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyHomePage();
}

class _MyHomePage extends State<HomePage> {
  TextEditingController namaController = TextEditingController();
  TextEditingController nimController = TextEditingController();
  TextEditingController alamatController = TextEditingController();

  //ANIMASI
  double _iconSize = 80.0;
  Color _iconColor = Colors.black;
  bool _isZoomed = false;

  void _jalankanAnimasi() {
    setState(() {
      _isZoomed = !_isZoomed;
      _iconSize = _isZoomed ? 120.0 : 80.0;
      _iconColor = _isZoomed ? Colors.blueAccent : Colors.black;
    });
  }

  String pilihan = "A";

  // FUNGSI TOMBOL
  void prosesData() {
    String hasil =
        "Nama: ${namaController.text}\n"
        "NIM: ${nimController.text}\n"
        "Alamat: ${alamatController.text}\n"
        "Tanggal Lahir: ${date.day}-${date.month}-${date.year}\n"
        "Jenis Kelamin: $pilihan\n"
        "Golongan Darah: $item";

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Hasil Input"),
        content: Text(hasil),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  DateTime date = DateTime.now();

  Future<Null> selectDate(BuildContext context) async {
    final DateTime? selected = await showDatePicker(
      context: context,
      initialDate: this.date,
      firstDate: DateTime(1770),
      lastDate: DateTime(2060),
    );
    if (selected != null && selected != this.date) {
      setState(() {
        this.date = selected;
      });
    }
  }

  // RADIO BUTTON JENIS KELAMIN
  int? selected = -1;

  void onChanged(int? value) {
    setState(() {
      this.selected = value;
    });
    print('Pilihan : ${this.selected}');
  }

  // DROP DOWN
  List<String> list = ['A', 'B', 'O', 'AB'];
  String? item = 'A';

  void onChangedd(String? value) {
    setState(() {
      item = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'BIODATA DIRI',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // WIDGET ANIMASI
              GestureDetector(
                onTap: _jalankanAnimasi,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.bounceOut,
                  child: Icon(
                    Icons.flutter_dash,
                    size: _iconSize,
                    color: _iconColor,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.blueAccent.withOpacity(0.1),
                ),
                child: const Text(
                  'Klik Icon Dash di atas untuk melihat Animasi!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: namaController,
                      decoration: InputDecoration(
                        labelText: "Nama",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: nimController,
                      decoration: InputDecoration(
                        labelText: "NIM",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: alamatController,
                      decoration: InputDecoration(
                        labelText: "Alamat",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Tanggal Lahir: ${date.day}-${date.month}-${date.year}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ElevatedButton(
                    child: Text('Pilih Tanggal'),
                    onPressed: () {
                      selectDate(context);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Radio<String>(
                    value: "Laki-Laki",
                    groupValue: pilihan,
                    onChanged: (value) {
                      setState(() {
                        pilihan = value!;
                      });
                    },
                  ),
                  Text("Laki-Laki"),
                  Radio<String>(
                    value: "Perempuan",
                    groupValue: pilihan,
                    onChanged: (value) {
                      setState(() {
                        pilihan = value!;
                      });
                    },
                  ),
                  Text("Perempuan"),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text(
                    "Golongan Darah : ",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 10),
                  DropdownButton<String>(
                    value: item,
                    items: list.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: onChangedd,
                  ),
                ],
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: prosesData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                ),
                child: const Text("SIMPAN"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
