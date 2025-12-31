import 'package:flutter/material.dart';

class TabletView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tablet View")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                child: Container(
                  height: constraints.maxHeight,
                  color: Colors.green.shade200,
                  child: Center(child: Text("Left Panel")),
                ),
              ),
              Expanded(
                child: Container(
                  height: constraints.maxHeight,
                  color: Colors.green.shade400,
                  child: Center(child: Text("Right Panel")),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
