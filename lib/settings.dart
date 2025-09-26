import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Settings',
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
            const Divider(color: Colors.black12,),
            const SizedBox(
              height: 12,
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                              'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                     const SizedBox(height: 16,),
                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                              'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                      const SizedBox(height: 16,),

                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                              'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                      const SizedBox(height: 16,),

                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                            'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                      const SizedBox(height: 16,),

                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                            'assets/images/MasterCard_Logo.svg.png',height: 20,))
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                            'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                      const SizedBox(height: 16,),
                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                            'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                      const SizedBox(height: 16,),

                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                            'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                      const SizedBox(height: 16,),

                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                            'assets/images/MasterCard_Logo.svg.png',height: 20,)),
                      const SizedBox(height: 16,),

                      SettingsItem(
                          title: 'Z-Read',
                          icon: Image.asset(
                            'assets/images/MasterCard_Logo.svg.png',height: 20,))
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
class SettingsItem extends StatelessWidget {
  const SettingsItem({super.key, required this.title, required this.icon});
final String title;
final Widget icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      height: 70,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200,width: 2),
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400
          ),),

          icon,

        ],
      ),
    );
  }
}
