import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled10/settings.dart';

class LastDiscount extends StatelessWidget {
  const LastDiscount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Discounts',
                  style: TextStyle(
                      decoration: TextDecoration.none,
                      fontSize: 25,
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
            const Divider(
              color: Colors.black12,
            ),
            const SizedBox(
              height: 12,
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Invoice Discount',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 14,),
            const Row(
              children: [
              SettingsItem(title: "Add Percentage", icon: Icon(Icons.money)),
              SizedBox(width: 10,),
              SettingsItem(title: "Add Amount", icon: Icon(Icons.money)),
              SizedBox(width: 10,),
              SettingsItem(title: "Remove", icon: Icon(Icons.money)),

            ],),
            const SizedBox(height: 14,),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Items Discount',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 14,),
            const Row(
              children: [
                SettingsItem(title: "Add Percentage", icon: Icon(Icons.money)),
                SizedBox(width: 10,),
                SettingsItem(title: "Add Amount", icon: Icon(Icons.money)),
                SizedBox(width: 10,),
                SettingsItem(title: "Remove", icon: Icon(Icons.money)),

              ],),
          ],
        ),
      ),
    );
  }
}
