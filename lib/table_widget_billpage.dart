import 'package:flutter/material.dart';

class TableWidget extends StatelessWidget {
  const TableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Table(
        border: TableBorder.all(
          color: Colors.transparent,
          width: 0,
        ),
        columnWidths: const {
          0: FlexColumnWidth(1),
          1: FlexColumnWidth(2),
          2: FlexColumnWidth(1),
          3: FlexColumnWidth(4),
          4: FlexColumnWidth(1),
          5: FlexColumnWidth(1),
          6: FlexColumnWidth(1),
          7: FlexColumnWidth(1.5),
          8: FlexColumnWidth(1),
        },
        children: [
          const TableRow(
            decoration: BoxDecoration(color: Colors.deepPurple),
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                  child: Text('No.',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                  child: Text('Barcode',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                  child: Text('Art.No',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                  child: Text('Product Name',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 0),
                  child: Text('Quantity',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                  child: Text('Price',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 0),
                  child: Text('Discount',
                      style: TextStyle(color: Colors.white, fontSize: 11))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                  child: Text('Total',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('Delete',
                      style: TextStyle(color: Colors.white, fontSize: 12))),
            ],
          ),
          const TableRow(
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('1', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('100000', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('0', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('Name', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('1', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('75.000', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('0.000', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('75.000', style: TextStyle(fontSize: 12))),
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
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text(
                    '1',
                    style: TextStyle(fontSize: 12),
                  )),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('10000000', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('0', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('Name', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('1', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('75.000', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('0.000', style: TextStyle(fontSize: 12))),
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                  child: Text('75.000', style: TextStyle(fontSize: 12))),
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
}
