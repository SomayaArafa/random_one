import 'package:flutter/material.dart';
import 'package:untitled10/cards_page.dart';
import 'package:untitled10/last_discount.dart';
import 'package:untitled10/multipay_page.dart';
import 'package:untitled10/payment_method_page.dart';

class RightSection extends StatelessWidget {
  const RightSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      width: 200,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          GestureDetector(onTap: (){Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const LastDiscount()));},
            child: Image.asset(
              'assets/images/images.jpg',
              height: 60,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          SizedBox(
            height: 30,
            child: TextField(
              decoration: InputDecoration(
                  hintText: 'Customer',
                  hintStyle: const TextStyle(fontSize: 12),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8))),
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: const Size(40, 37),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const PaymentMethodPage()));
                    },
                    child: const Text(
                      'Customer',
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    )),
              ),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const CardsPage()));
                    },
                    style: ElevatedButton.styleFrom(
                        side: const BorderSide(
                            color: Colors.deepPurple, width: 1),
                        minimumSize: const Size(40, 37),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        backgroundColor: Colors.grey.shade200,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    child: const Text(
                      'Client',
                      style: TextStyle(fontSize: 12, color: Colors.deepPurple),
                    )),
              )
            ],
          ),
          const Spacer(),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                // يوزع الأزرار بالتساوي
                children: [
                  Expanded(child: actionButton('Open ', Icons.draw)),
                  Expanded(
                      child: actionButton('Delete All', Icons.delete_forever)),
                  Expanded(child: actionButton('Discount', Icons.local_offer)),
                  Expanded(child: actionButton('Price Check', Icons.search)),
                  Expanded(child: actionButton('Repeat', Icons.repeat)),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'amount',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '0.00',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  )
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Discount',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '0.00',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  )
                ],
              ),
              const Divider(
                color: Colors.black,
                thickness: 0.2,
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Net',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '0.00',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(200, 37),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8))),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const MultiPayPage()));
                  },
                  child: const Text(
                    'Pay',
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  )),
              const SizedBox(
                height: 50,
              )
            ],
          )
        ]),
      ),
    );
  }
}

Widget actionButton(String label, IconData icon) {
  return SizedBox(
    width: 70,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
            onPressed: () {},
            icon: Icon(
              icon,
              size: 18,
            )),
        const SizedBox(
          height: 1,
        ),
        Text(
          textAlign: TextAlign.center,
          maxLines: 1,
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        )
      ],
    ),
  );
}
