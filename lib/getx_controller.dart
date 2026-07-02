import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'db_helper.dart';

class StudentController extends GetxController {
  final DBHelper db = DBHelper();

  final nameController = TextEditingController();

  RxList<Map<String, dynamic>> students =
      <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadStudents();
  }

  Future<void> loadStudents() async {
    students.value = await db.getStudents();
  }

  Future<void> addStudent() async {
    if (nameController.text.trim().isEmpty) return;

    final id = await db.insertStudent(nameController.text.trim());

    nameController.clear();

    debugPrint("insert row id: $id.");

    loadStudents();
  }

  Future<void> removeStudent(int id) async {
    await db.deleteStudent(id);

    loadStudents();
  }
}