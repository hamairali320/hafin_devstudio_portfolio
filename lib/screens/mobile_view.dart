import 'package:flutter/material.dart';

class MobileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text("Mobile View")),
      body: Center(
        child: Container(
          width: width * 0.9,
          padding: EdgeInsets.all(16),
          color: Colors.blue.shade100,
          child: Column(
            children: [
              Text("Mobile Screen", style: TextStyle(fontSize: 22)),
              SizedBox(height: 10),
              Text("Layout using MediaQuery"),
            ],
          ),
        ),
      ),
    );
  }
}
