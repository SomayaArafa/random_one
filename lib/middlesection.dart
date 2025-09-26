import 'package:flutter/material.dart';
import 'package:untitled10/searchbar_middlesection.dart';
import 'package:untitled10/table_widget_billpage.dart';

class MiddleSection extends StatelessWidget {
  const MiddleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: Column(
        children: [
          SearchBarMiddleSection(),
          TableWidget(),
        ],
      ),
    );
  }
}