import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_statemanagement/Controller/form_controller.dart';

class FormPage extends StatefulWidget {
  FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final namecontroller = TextEditingController();

  FormController formController = Get.put(FormController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Form Page',
          style: TextStyle(fontSize: 30),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(() => Text(
                    formController.formmessage.value,
                    style: TextStyle(fontSize: 40),
                  )),
              SizedBox(
                height: 30,
              ),
              TextField(
                controller: namecontroller,
                decoration: InputDecoration(
                    hintText: 'Type........',
                    border:
                        OutlineInputBorder(borderSide: BorderSide(width: 5))),
              ),
              SizedBox(
                height: 30,
              ),
              ElevatedButton(
                  onPressed: () {
                    formController.formmessage.value = namecontroller.text;
                  },
                  child: Text('Submit'))
            ],
          ),
        ),
      ),
    );
  }
}
