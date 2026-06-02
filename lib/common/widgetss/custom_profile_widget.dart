import 'package:flutter/material.dart';

class CustomProfileWidget extends StatefulWidget {
  const CustomProfileWidget({super.key});

  @override
  State<CustomProfileWidget> createState() => _CustomProfileWidgetState();
}

class _CustomProfileWidgetState extends State<CustomProfileWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(backgroundColor: Colors.white, radius: 45),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(Icons.edit, size: 14, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12), // ← spacing between avatar and name
        Text(
          'Reewaz Thapa',
          style: TextStyle(color: Colors.green, fontSize: 22),
        ),
        Text(
          'thapareewaz234@gmail.com',
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
      ],
    );
  }
}
