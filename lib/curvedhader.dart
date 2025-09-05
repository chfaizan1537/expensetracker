import 'package:flutter/material.dart';

class CurvedHeader extends StatelessWidget {
  const CurvedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: BottomCenterClipper(),
      child: Container(
        height: 250,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.grey
        ),
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center,
            children: [Text('Add Expense',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),)],),
      ),
      
      
    );
  }
}

class BottomCenterClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Start from top-left
    path.lineTo(0, size.height - 60);

    // Create bottom-center curve
    path.quadraticBezierTo(
      size.width / 2, size.height, // control point (dip in center)
      size.width, size.height - 60, // end at bottom-right
    );

    // Finish shape
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
