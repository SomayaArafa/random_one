
import 'package:flutter/material.dart';
import 'package:untitled10/cards_page.dart';

class MultiPayPage extends StatelessWidget {
  const MultiPayPage({super.key});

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
    'Multi-Pay',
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
       Row(mainAxisSize: MainAxisSize.min,
        children: [
          const Expanded(child: TextFieldWidget(hintText: 'Amount')),
          const SizedBox(width: 25,),
          const Expanded(child: TextFieldWidget(hintText: 'Paid')),
          const SizedBox(width: 25,),
          const Expanded(child: TextFieldWidget(hintText: 'Balance')),
          const SizedBox(width: 25,),
          Icon(Icons.keyboard,color: Colors.deepPurpleAccent.shade200,size: 45,)
        ],
      ),
      const SizedBox(height: 24,),
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
        multiPayButton(
            label: 'K-net',
            assetPath: 'assets/images/pngimg.com - visa_PNG4.png'),
        const SizedBox(width: 14,),
        multiPayButton(
            label: 'Cash',
            assetPath: 'assets/images/pngimg.com - visa_PNG4.png'),
        const SizedBox(width: 14,),
        multiPayButton(
            label: 'Visa',
            assetPath: 'assets/images/pngimg.com - visa_PNG4.png'),
        const SizedBox(width: 14,),
        multiPayButton(
            label: 'Master',
            assetPath: 'assets/images/pngimg.com - visa_PNG4.png'),
      ],),
      const SizedBox(height: 24,),
      Row(children: [
        elevatedButtonWidget(text: 'Return'),
        const SizedBox(width: 12,),
        elevatedButtonWidget(text: 'Delivery'),
        const SizedBox(width: 12,),
        elevatedButtonWidget(text: 'Orders'),
        const SizedBox(width: 12,),
        elevatedButtonWidget(text: 'Coupon'),
        const SizedBox(width: 12,),
        elevatedButtonWidget(text: 'Link'),
        const SizedBox(width: 12,),
        elevatedButtonWidget(text: 'Credit')

      ],),
      const SizedBox(height: 24,),
      tableWidget()
    ])));
  }
}
Widget multiPayButton({required String label, required String assetPath}) {
  return Column(
    children: [
      Container(
        width: 65,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey),
        ),
        child:
        Padding(
          padding: const EdgeInsets.all(14),
          child: Image.asset(
            assetPath,
            width: 6,
            height: 6,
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
Widget elevatedButtonWidget ({required String text }){
  return ElevatedButton(
      onPressed: () {
      },
      style: ElevatedButton.styleFrom(
          side: const BorderSide(
              color: Colors.deepPurple, width: 1),
          minimumSize: const Size(40, 37),
          padding: const EdgeInsets.symmetric(
              horizontal: 8, vertical: 4),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,

          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8))),
      child: Text(
        text ,
        style: const TextStyle(fontSize: 12, color: Colors.deepPurple),
      ));
}
Widget tableWidget (){
    return ClipRRect(borderRadius: BorderRadius.circular(8),
      child: Table(
        border: TableBorder.all(
          color: Colors.transparent,
          width: 0,
        ),
        columnWidths: const {
          0: FlexColumnWidth(2),
          1: FlexColumnWidth(2),
          2: FlexColumnWidth(2),
          3: FlexColumnWidth(1),

        },
        children: [
          const TableRow(
            decoration: BoxDecoration(color: Colors.deepPurple),
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 25),
                  child: Text('Ser.',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('Amount',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('Name',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
            ],
          ),
          const TableRow(
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 25),
                  child: Text('1', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('0.00', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('----', style: TextStyle(fontSize: 12))),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                child: Icon(Icons.delete, color: Colors.deepPurple, size: 18),
              ),
            ],
          ),
          TableRow(
            decoration: BoxDecoration(color: Colors.indigoAccent.shade100),
            children: const [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 25),
                  child: Text(
                    '1',
                    style: TextStyle(fontSize: 12),
                  )),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('0.00', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('----', style: TextStyle(fontSize: 12))),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                child: Icon(Icons.delete, color: Colors.deepPurple, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }

