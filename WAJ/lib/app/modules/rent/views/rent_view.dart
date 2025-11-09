import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/rent_controller.dart';

class RentView extends GetView<RentController> {
  const RentView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RentView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'RentView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
