import 'package:flutter/material.dart';

class RhombusPage extends StatefulWidget {
  const RhombusPage({super.key});

  @override
  State<RhombusPage> createState() => RhombusPageState();
}

class RhombusPageState extends State<RhombusPage> {
  int _d1 = 0;
  int _d2 = 0;
  int _area = 0;

  TextEditingController _d1Ctrl = TextEditingController();
  TextEditingController _d2Ctrl = TextEditingController();

  final InputDecoration _textFieldStyle = InputDecoration(
    filled: true,
    fillColor: Colors.blue[100],
    border: OutlineInputBorder(),
  );

  void _calRhombus() {
    _d1 = int.tryParse(_d1Ctrl.text) ?? 0;
    _d2 = int.tryParse(_d2Ctrl.text) ?? 0;

    setState(() {
      _area = (_d1 * _d2) ~/ 2; // ½ × d1 × d2
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("คำนวณพื้นที่ขนมเปียกปูน"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Text(
            "เส้นทแยงมุม 1 = $_d1\n"
                "เส้นทแยงมุม 2 = $_d2\n"
                "พื้นที่ = $_area ตร.ม.",
            style: TextStyle(fontSize: 22),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),

          TextField(
            controller: _d1Ctrl,
            keyboardType: TextInputType.number,
            decoration: _textFieldStyle.copyWith(
              label: Text("เส้นทแยงมุมที่ 1"),
              hint: Text("กรอกเส้นทแยงมุมที่ 1"),
            ),
          ),

          SizedBox(height: 20),

          TextField(
            controller: _d2Ctrl,
            keyboardType: TextInputType.number,
            decoration: _textFieldStyle.copyWith(
              label: Text("เส้นทแยงมุมที่ 2"),
              hint: Text("กรอกเส้นทแยงมุมที่ 2"),
            ),
          ),

          SizedBox(height: 30),

          ElevatedButton(
            onPressed: _calRhombus,
            child: Text("คำนวณ"),
          ),
        ],
      ),
    );
  }
}
