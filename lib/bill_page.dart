import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:untitled10/rightsection.dart';
import 'lefeside_bill_page.dart';
import 'middlesection.dart';

class BillPage extends StatelessWidget {
  const BillPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Row(
        children: [
          LeftSide(),
          MiddleSection(),
          RightSection(),
        ],
      ),
    );
  }
}

