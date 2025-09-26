import 'package:flutter/material.dart';

class PaymentMethodPage extends StatelessWidget {
  const PaymentMethodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 300,vertical: 80),
      decoration: BoxDecoration(
        color: const Color(0xfffdf6ec),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Payment Method',
                style: TextStyle(
                  decoration: TextDecoration.none,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              Container(width: 35,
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
            height: 24,
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2,
            children: const [
              PaymentMethods(iconData: Icons.attach_money, label: 'cash'),
              PaymentMethods(iconData: Icons.credit_card, label: 'cards'),
              PaymentMethods(
                  iconData: Icons.account_balance_wallet, label: 'K-Net'),
              PaymentMethods(iconData: Icons.payments, label: 'Multiple')
            ],
          )
        ],
      ),
    );
  }
}

class PaymentMethods extends StatelessWidget {
  const PaymentMethods(
      {super.key, required this.iconData, required this.label});

  final IconData iconData;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),

      decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.black12,
            width: 1
          ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            iconData,
            size: 30,
            color: Colors.deepPurple,
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 18,color: Colors.black,decoration: TextDecoration.none),
          )
        ],
      ),
    );
  }
}
