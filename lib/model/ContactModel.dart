 import 'dart:io';

class ContactModel {
  final String name;
  final String phone;
  final String email;
  final File? imagePath;

  ContactModel({
    required this.name,
    required this.phone,
    required this.email,
   this.imagePath,
  });
 static List<ContactModel> contacts = [];


 }
