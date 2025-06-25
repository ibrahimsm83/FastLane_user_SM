import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Image with curved bottom
            Stack(
              children: [
                ClipPath(
                  clipper: BottomCurveClipper(),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.55,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          ColorManager.primaryDark,
                          ColorManager.secondary,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Center(
                      child: Image.asset(
                        ImageAssets.kOnboardingImage1,
                        // Replace with your actual image
                        // height: 330,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // Curved bottom border
              //   Positioned.fill(
              //     child: Align(
              //       alignment: Alignment.bottomCenter,
              //       child: CustomPaint(
              //         size: Size(MediaQuery.of(context).size.width, 100),
              //         painter: CurveBorderPainter(),
              //       ),
              //     ),
              //   ),
               ],
            ),
            const SizedBox(height: 60),
            // Text section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 23.0),
              child: Column(
                children: [
                  Text(
                    AppStrings.kLoremIpsumDolorSitAmetConsectetur,
                    style: getsemiboldStyle(
                      color: ColorManager.kWhiteColor,
                      fontSize: 20,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppStrings.kLoremIpsumDolorSitAmetConsecteturDesc,
                    style: getsemiboldStyle(
                      color: ColorManager.kWhiteColor,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
        
            // Get Started Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: CustomButton(text: AppStrings.kGetStarted, onTap: () {}),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Clipper for curved bottom
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 80,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class CurveBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Color(0XFF25252a)
          ..strokeWidth = 20
          ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, 28);
    path.quadraticBezierTo(size.width / 2.5, 80, size.width, 30);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
