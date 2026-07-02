import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'getx_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(StudentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SQLite + GetX")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: "Student Name",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: controller.addStudent,
              child: const Text("Save"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Obx(() {
                return ListView.builder(
                  itemCount: controller.students.length,
                  itemBuilder: (_, index) {
                    final item = controller.students[index];

                    return ListTile(
                      title: Text(item["name"]),
                      subtitle: Text("ID: ${item["id"]}"),

                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () =>
                            controller.removeStudent(item["id"]),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}