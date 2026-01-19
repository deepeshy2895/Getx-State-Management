import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_statemanagement/Controller/counter_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'State Management',
          style: TextStyle(fontSize: 30),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(
              () => Text(
                controller.counter.value.toString(),
                style: const TextStyle(fontSize: 50),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.increase();
                    },
                    child: Container(
                      height: 50,
                      width: 150,
                      color: Colors.green,
                      child: const Icon(Icons.add),
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.decrease();
                    },
                    child: Container(
                      height: 50,
                      width: 150,
                      color: Colors.red,
                      child: Icon(Icons.remove),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
