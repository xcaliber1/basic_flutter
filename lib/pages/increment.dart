import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/counter_provider.dart';


class Increment extends StatefulWidget {
  const Increment({super.key});

  @override
  State<Increment> createState() => _IncrementState();
}

class _IncrementState extends State<Increment> {
  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterProvider>(context);

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text(
              context.watch<CounterProvider>().counterValue.toString(),
              style: TextStyle(fontSize: 50, height: 5),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: (){
                  counter.decrementNumber();
                }, child: const Text('-', style: TextStyle(fontSize: 30, height: 2)),
                ),
                SizedBox(height: 10,),
                ElevatedButton(onPressed: (){
                  counter.incrementNumber();
                }, child: const Text('+',style: TextStyle(fontSize: 30, height: 2)),
                ),
              ],
            )
          ],
        ),
      )
    );
  }
}
