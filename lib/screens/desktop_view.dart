import 'package:flutter/material.dart';

class DesktopView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Desktop View")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            children: [
              Container(
                width: constraints.maxWidth * 0.25,
                color: Colors.orange.shade200,
                child: Center(child: Text("Sidebar")),
              ),
              Container(
                width: constraints.maxWidth * 0.75,
                color: Colors.orange.shade400,
                child: Center(child: Text("Main Content")),
              ),
            ],
          );
        },
      ),
    );
  }
}
