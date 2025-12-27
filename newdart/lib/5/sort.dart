import 'package:flutter/material.dart';

class Sort extends StatefulWidget {
  const Sort({super.key});

  @override
  State<Sort> createState() => _SortState();
}

class _SortState extends State<Sort> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sort',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),

            SizedBox(height: 10),
            Row(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.blue,
                  child: CircleAvatar(radius: 5, backgroundColor: Colors.white),
                ),
                SizedBox(width: 10),
                Text('All'),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.black,
                  child: CircleAvatar(radius: 9, backgroundColor: Colors.white),
                ),
                SizedBox(width: 10),
                Text('Age:Elder'),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.black,
                  child: CircleAvatar(radius: 9, backgroundColor: Colors.white),
                ),
                SizedBox(width: 10),
                Text('Age:younger'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
