import 'package:flutter/material.dart';
import 'shift.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Shift shift = Shift(0, 0);
  double _hours = -1;
  double _rate = -1;
  double _overtimeStart = -1;
  String _regularPay = '0.00';
  String _overtimePay = '0.00';
  String _totalPay = '0.00';
  String _message = '';

  void updateHours(String text) {
    try {
      if (text.trim() == '') {
        _hours = -1;
      } else {
        _hours = double.parse(text);
      }
    } catch (e) {
      _hours = -1;
    }
  }

  void updateRate(String text) {
    try {
      if (text.trim() == '') {
        _rate = -1;
      } else {
        _rate = double.parse(text);
      }
    } catch (e) {
      _rate = -1;
    }
  }

  void updateOvertimeStart(String text) {
    try {
      if (text.trim() == '') {
        _overtimeStart = -1;
      } else {
        _overtimeStart = double.parse(text);
      }
    } catch (e) {
      _overtimeStart = -1;
    }
  }

  void updateMultiplier(double multiplier) {
    setState(() {
      shift.multiplier = multiplier;
    });
  }

  void calculatePay() {
    setState(() {
      if (_hours < 0 || _rate < 0 || (shift.overtime && _overtimeStart < 0)) {
        _message = 'Please fill all fields with valid numbers';
        _regularPay = '0.00';
        _overtimePay = '0.00';
        _totalPay = '0.00';
      } else {
        _message = '';
        shift.hours = _hours;
        shift.rate = _rate;
        if (shift.overtime) {
          shift.overtimeStart = _overtimeStart;
        }
        _regularPay = shift.getRegularPay().toStringAsFixed(2);
        _overtimePay = shift.getOvertimePay().toStringAsFixed(2);
        _totalPay = shift.getTotalPay().toStringAsFixed(2);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShiftPay'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 15.0),
            MyTextField(f: updateHours, hint: 'Hours worked'),
            const SizedBox(height: 10.0),
            MyTextField(f: updateRate, hint: 'Hourly rate (\$)'),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Enable overtime', style: TextStyle(fontSize: 18.0)),
                Checkbox(
                  value: shift.overtime,
                  onChanged: (bool? value) {
                    setState(() {
                      shift.overtime = value as bool;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 10.0),
            MyTextField(f: updateOvertimeStart, hint: 'Starts after (hours)'),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Multiplier', style: TextStyle(fontSize: 18.0)),
                const SizedBox(width: 10.0),
                MyDropdownMenuWidget(updateMultiplier: updateMultiplier),
              ],
            ),
            const SizedBox(height: 15.0),
            ElevatedButton(
              onPressed: () {
                calculatePay();
              },
              child: const Text('Calculate pay', style: TextStyle(fontSize: 20.0)),
            ),
            const SizedBox(height: 15.0),
            Text(_message, style: const TextStyle(fontSize: 16.0)),
            Text('Regular pay: \$$_regularPay', style: const TextStyle(fontSize: 18.0)),
            const SizedBox(height: 5.0),
            Text('Overtime pay: \$$_overtimePay', style: const TextStyle(fontSize: 18.0)),
            const SizedBox(height: 5.0),
            Text(
              'Total earnings: \$$_totalPay',
              style: const TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class MyTextField extends StatelessWidget {
  Function(String) f;
  String hint;

  MyTextField({required this.hint, required this.f, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300.0,
      height: 50.0,
      child: TextField(
        style: const TextStyle(fontSize: 18.0),
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText: hint,
        ),
        onChanged: (text) {
          f(text);
        },
      ),
    );
  }
}