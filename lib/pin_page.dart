import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'assets.dart';

class PinPage extends StatefulWidget {
  const PinPage({super.key});

  @override
  State<PinPage> createState() => _PinPageState();
}

class _PinPageState extends State<PinPage> {
  static const int pinLength = 4;
  final List<int> digits = [];

  void onNumberTap(int n) {
    if (digits.length >= pinLength) return;
    setState(() {
      digits.add(n);
    });
  }

  void onClear([bool all = false]) {
    setState(() {
      if (all) {
        digits.clear();
      } else {
        if (digits.isNotEmpty) {
          digits.removeLast();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter PIN to Login',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 16,
            ),
            Dots(numOfDots: pinLength, numOfFilledDots: digits.length),
            const SizedBox(
              height: 10,
            ),
            KeyPad(
              onTap: onNumberTap,
              onClear: onClear,
            )
          ],
        ),
      ),
    );
  }
}

class Dots extends StatelessWidget {
  const Dots(
      {super.key, required this.numOfDots, required this.numOfFilledDots});

  final int numOfDots;
  final int numOfFilledDots;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(numOfDots, (i) {
        final isFilled = i < numOfFilledDots;
        return Container(
          width: 18,
          height: 18,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isFilled ? Colors.blue : Colors.transparent,
              border: Border.all(color: Colors.black, width: 2)),
        );
      }),
    );
  }
}

class KeyButton extends StatelessWidget {
  const KeyButton(
      {super.key,
      required this.label,
      required this.onPressed,
      this.onLongPress});

  final String label;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      width: 140,
      child: Material(
        color: label == 'clear' ? Colors.transparent : Colors.grey.shade200,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
                color: label == 'clear' ? Colors.transparent : Colors.black)),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          onLongPress: onLongPress,
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class KeyPad extends StatelessWidget {
  const KeyPad({super.key, required this.onTap, required this.onClear});

  final void Function(int) onTap;
  final void Function([bool all]) onClear;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var row in [
          [1, 2, 3],
          [4, 5, 6],
          [7, 8, 9],
        ])
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var n in row)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: KeyButton(
                    label: '$n',
                    onPressed: () => onTap(n),
                  ),
                ),
            ],
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: SizedBox(
                width: 140, // نفس حجم KeyButton
                height: 70,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: KeyButton(
                label: '0',
                onPressed: () => onTap(0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: KeyButton(
                label: Strings.clear.tr(),
                onPressed: () => onClear(false),
                onLongPress: () => onClear(true),
              ),
            ),
          ],
        ),

      ],
    );
  }
}
