import 'package:flutter/material.dart';

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Using MediaQuery to get screen size and padding
    final screenSize = MediaQuery.of(context).size;
    final topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      appBar: AppBar(
        title: Text('MediaQuery + LayoutBuilder Example'),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // switch between column or row based on screen width
            if (constraints.maxWidth < 600) {
              // narrow screen layout
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildBox(Colors.blue, screenSize.width),
                    SizedBox(height: 20),
                    buildBox(Colors.green, screenSize.width),
                  ],
                )
              );
            } else {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildBox(Colors.blue, screenSize.width / 2),
                  buildBox(Colors.green, screenSize.width / 2),
                ],
              );
            }
          }
        ),
      ),
    );
  }

  Widget buildBox(Color color, double width) {
    return Container(
      width: width * 0.8,
      height: 150,
      color: color,
      child: Center(
        child: Text(
          'Box',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}