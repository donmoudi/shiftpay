import 'package:flutter/material.dart';

class Shift {
  double hours;
  double rate;
  bool overtime = false;
  double overtimeStart = 8;
  double multiplier = 1.5;

  Shift(this.hours, this.rate);

  double getRegularPay() {
    if (overtime && hours > overtimeStart) {
      return overtimeStart * rate;
    }
    return hours * rate;
  }

  double getOvertimePay() {
    if (overtime && hours > overtimeStart) {
      return (hours - overtimeStart) * rate * multiplier;
    }
    return 0;
  }

  double getTotalPay() {
    return getRegularPay() + getOvertimePay();
  }
}

List<double> multipliers = [1.5, 2.0, 2.5];

class MyDropdownMenuWidget extends StatefulWidget {
  const MyDropdownMenuWidget({required this.updateMultiplier, super.key});

  final Function(double) updateMultiplier;

  @override
  State<MyDropdownMenuWidget> createState() => _MyDropdownMenuWidgetState();
}

class _MyDropdownMenuWidgetState extends State<MyDropdownMenuWidget> {
  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
      width: 150.0,
      initialSelection: multipliers[0],
      onSelected: (value) {
        setState(() {
          widget.updateMultiplier(value as double);
        });
      },
      dropdownMenuEntries: multipliers.map<DropdownMenuEntry<double>>((double m) {
        return DropdownMenuEntry(value: m, label: '${m}x');
      }).toList(),
    );
  }
}