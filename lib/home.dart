import 'package:flutter/material.dart';
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Live Test'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Thank You',
              style: Theme.of(
                context,
              ).textTheme.headlineLarge!.merge(TextStyle(color: Colors.black,fontSize: 50)),
            ),
          ],
        ),
      ),
    );
  }
}
