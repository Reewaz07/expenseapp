import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.hintText});
  final String hintText;


  @override
  Widget build(BuildContext context) {
    return  TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    fillColor: const Color.fromARGB(255, 115, 94, 173),
                    filled: true,
                    prefixIcon: const Icon(
                      Icons.people,
                      color: Colors.white,
                    ),
                    hintText: "Enter your username here",
                    hintStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),

                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                );
  }
}