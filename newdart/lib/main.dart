import 'package:flutter/material.dart';
import 'package:newdart/1/get.dart';
import 'package:newdart/3/category.dart';

void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Get(), debugShowCheckedModeBanner: false);
  }
}
