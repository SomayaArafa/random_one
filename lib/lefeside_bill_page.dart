import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LeftSide extends StatelessWidget {
  const LeftSide({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      color: Colors.grey.shade200,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            height: 15,
          ),
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage('assets/images/haneen.png'),
          ),
          SizedBox(
            height: 10,
          ),
          DateTimeWidget(),
          SizedBox(
            height: 20,
          ),
          Text(
            'Shift ID',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          Text(
            '5',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,color: Colors.grey),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            'POS ID',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          Text(
            '1001',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,color: Colors.grey),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            'Location',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          Text(
            'Kuwait',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,color: Colors.grey),
          ),
          Spacer(),
          Column(
            children: [
              Icon(Icons.home,size: 30,),
              SizedBox(height: 10,),
              Icon(Icons.settings,size: 30,),
              SizedBox(height: 10,),
              Icon(Icons.lock,size: 30,),
              SizedBox(height: 10,),
              Icon(Icons.search,size: 30,),
              Icon(Icons.keyboard,size: 30,),
              SizedBox(height: 20,)
            ],
          )

        ],
      ),
    );
  }
}

class DateTimeWidget extends StatefulWidget {
  const DateTimeWidget({super.key});

  @override
  State<DateTimeWidget> createState() => _DateTimeWidgetState();
}

class _DateTimeWidgetState extends State<DateTimeWidget> {
  late String formattedDate;
  late String formattedTime;

  late Timer timer;

  void updateTime() {
    final now = DateTime.now();
    formattedDate = DateFormat('dd-MM-yyy').format(now);
    formattedTime = DateFormat('hh:mm a').format(now);
  }

  @override
  void initState() {
    super.initState();
    updateTime();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        updateTime();
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          formattedDate,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        Text(
          formattedTime,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
