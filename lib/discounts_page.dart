import 'package:flutter/material.dart';

class DiscountsPage extends StatefulWidget {
  const DiscountsPage({super.key});

  @override
  State<DiscountsPage> createState() => _DiscountsPageState();
}

class _DiscountsPageState extends State<DiscountsPage> {
  String input = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(),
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
                'Enter Discount Amount',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              height: 14,
            ),
            Container(
              width: double.infinity,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.indigo.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  input,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            DiscountKeyPad(
                onNumberTap: (value){
                  setState(() {
                    input+=value;
                  });
                }, onClear: (){
                  setState(() {
                    if(input.isNotEmpty){
                      input=input.substring(0,input.length-1);
                    }
                  });
            }, onSubmit: (){
              debugPrint('final discount:$input');
            })
          ],
        ),
      ),
    );
  }
}

class DiscountKeyPad extends StatelessWidget {
  const DiscountKeyPad(
      {super.key,
      required this.onNumberTap,
      required this.onClear,
      required this.onSubmit});

  final Function(String) onNumberTap;
  final Function() onClear;
  final Function() onSubmit;

  @override
  Widget build(BuildContext context) {
    final List<String> keys = [
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
      '8',
      '9',
      '✓',
      '0',
      '☒'
    ];
    return SizedBox(height: 250,
      width: 400,
      child: GridView.builder(
          shrinkWrap: true,
          itemCount: keys.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 2.5,
              crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10),
          itemBuilder: (context, index) {
            final key = keys[index];
            return GestureDetector(
              onTap: () {
                if (key == '✓') {
                  onSubmit();
                } else if (key == '☒') {
                  onClear();
                } else {
                  onNumberTap(key);
                }
              },
              child: Container(

                decoration: BoxDecoration(
                  border: Border.all(color:key == '✓'
                  ? Colors.green
                      : key == '☒'
                  ? Colors.red
                      : Colors.indigo.shade200,),
                  color: key == '✓'
                      ? Colors.transparent
                      : key == '☒'
                          ? Colors.transparent
                          : Colors.indigo.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    key,
                    style:  TextStyle(
                      color: key == '✓'?Colors.green:  key == '☒'?Colors.red:Colors.deepPurple,
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
