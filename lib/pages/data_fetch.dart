import 'package:design_app/pages/home_page.dart';
import 'package:flutter/material.dart';

class DataFetch extends StatelessWidget {
  const DataFetch({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          child: Text("Data Fetch"),
        ),
      ),
    );
  }
}
