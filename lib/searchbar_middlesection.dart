import 'package:flutter/material.dart';
import 'package:untitled10/discounts_page.dart';
import 'package:untitled10/settings.dart';

class SearchBarMiddleSection extends StatelessWidget {
  const SearchBarMiddleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 25,
              child: TextField(
                decoration: InputDecoration(
                    hintText: 'Barcode',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                    ),
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8)),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade400))),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          SizedBox(
              width: 30,
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SettingsPage()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent.shade700,
                    minimumSize: const Size(35, 35),
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    size: 15,
                    color: Colors.white,
                  ))),
          const SizedBox(
            width: 20,
          ),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 25,
              child: TextField(
                decoration: InputDecoration(
                    hintText: 'Quantity',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade400)),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade400))),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          SizedBox(width: 30,
            child: ElevatedButton(onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const DiscountsPage()));
            },style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              minimumSize: const Size(35, 35),
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ), child: const Icon(Icons.check,size: 20,color: Colors.white,)),
          ),
          const SizedBox(
            width: 200,
          )
        ],
      ),
    );
  }
}
