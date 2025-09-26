import 'dart:async';

import 'package:flutter/material.dart';

class CardsPage extends StatelessWidget {
  const CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Cards',
                  style: TextStyle(
                      decoration: TextDecoration.none,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 20,
                      )),
                )
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            const TextFieldWidget(
              hintText: 'Amount',
            ),
            const SizedBox(
              height: 12,
            ),
            const Row(
              children: [
                Expanded(
                    flex: 3,
                    child: TextFieldWidget(
                      hintText: 'Card Number',
                    )),
                SizedBox(
                  width: 28,
                ),
                Expanded(flex: 1, child: TextFieldWidget(hintText: 'CCv')),
                SizedBox(
                  width: 6,
                ),
                Expanded(
                    flex: 2, child: TextFieldWidget(hintText: 'Expiry Date'))
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                    flex: 3, child: TextFieldWidget(hintText: 'Name On Card')),
                SizedBox(
                  width: 28,
                ),
                Expanded(
                    flex: 1,
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(
                          Icons.keyboard,
                          size: 60,
                        ))),
                Expanded(flex: 2, child: SizedBox()),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              children: [
                cardButton(
                    label: 'Visa',
                    assetPath: 'assets/images/pngimg.com - visa_PNG4.png'),
                const SizedBox(width: 6,),
                cardButton(
                    label: 'Master',
                    assetPath: 'assets/images/MasterCard_Logo.svg.png')
              ],
            )
          ],
        ),
      ),
    );
  }
}

class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget({super.key, required this.hintText});

  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.all(8),
          hintText: hintText,
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey))),
    );
  }
}

Widget cardButton({required String label, required String assetPath}) {
  return Column(
    children: [
      Container(
        width: 100,
        height: 84,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey),
        ),
        child:
            Padding(
              padding: const EdgeInsets.all(18),
              child: Image.asset(
                assetPath,
                width: 15,
                height: 15,
              ),
            ),
      ),
      Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold),
      )
    ],
  );
}
