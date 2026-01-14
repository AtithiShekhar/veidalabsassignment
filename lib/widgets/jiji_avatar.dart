import 'package:flutter/material.dart';

class JijiAvatar extends StatelessWidget {
  const JijiAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Jiji',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Your AI Friend',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: 200,
          height: 220,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Avatar body
              CustomPaint(
                size: const Size(200, 220),
                painter: AvatarPainter(),
              ),
              // Glowing orbs
              Positioned(
                left: 35,
                top: 70,
                child: _buildGlowingOrb(8, const Color(0xFF00D4FF)),
              ),
              Positioned(
                right: 35,
                top: 70,
                child: _buildGlowingOrb(8, const Color(0xFF00D4FF)),
              ),
              Positioned(
                left: 30,
                top: 90,
                child: _buildGlowingOrb(5, const Color(0xFF00D4FF)),
              ),
              Positioned(
                right: 30,
                top: 90,
                child: _buildGlowingOrb(5, const Color(0xFF00D4FF)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGlowingOrb(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.6),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

class AvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    
    // Hair gradient
    final hairGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.grey[700]!,
        Colors.grey[800]!,
      ],
    );

    // Draw hair
    final hairPath = Path();
    hairPath.moveTo(centerX - 60, 50);
    hairPath.quadraticBezierTo(centerX - 80, 30, centerX - 50, 10);
    hairPath.quadraticBezierTo(centerX, -5, centerX + 50, 10);
    hairPath.quadraticBezierTo(centerX + 80, 30, centerX + 60, 50);
    hairPath.quadraticBezierTo(centerX + 70, 80, centerX + 55, 120);
    hairPath.lineTo(centerX + 50, 100);
    hairPath.quadraticBezierTo(centerX, 90, centerX - 50, 100);
    hairPath.lineTo(centerX - 55, 120);
    hairPath.quadraticBezierTo(centerX - 70, 80, centerX - 60, 50);
    hairPath.close();

    final hairPaint = Paint()
      ..shader = hairGradient.createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );
    canvas.drawPath(hairPath, hairPaint);

    // Draw face
    final facePaint = Paint()
      ..color = const Color(0xFFFDEBE0);
    
    final faceRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX, 70),
        width: 85,
        height: 95,
      ),
      const Radius.circular(40),
    );
    canvas.drawRRect(faceRect, facePaint);

    // Draw eyes
    final eyePaint = Paint()..color = Colors.grey[800]!;
    canvas.drawCircle(Offset(centerX - 18, 60), 5, eyePaint);
    canvas.drawCircle(Offset(centerX + 18, 60), 5, eyePaint);

    // Draw eyebrows
    final eyebrowPaint = Paint()
      ..color = Colors.grey[700]!
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    
    canvas.drawArc(
      Rect.fromCenter(center: Offset(centerX - 18, 50), width: 20, height: 8),
      3.14,
      3.14,
      false,
      eyebrowPaint,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(centerX + 18, 50), width: 20, height: 8),
      3.14,
      3.14,
      false,
      eyebrowPaint,
    );

    // Draw lips
    final lipPaint = Paint()..color = const Color(0xFFE8A0A0);
    canvas.drawArc(
      Rect.fromCenter(center: Offset(centerX, 90), width: 25, height: 12),
      0,
      3.14,
      false,
      lipPaint..style = PaintingStyle.fill,
    );

    // Draw neck
    final neckPaint = Paint()..color = const Color(0xFFFDEBE0);
    canvas.drawRect(
      Rect.fromCenter(center: Offset(centerX, 130), width: 30, height: 30),
      neckPaint,
    );

    // Draw suit/blazer
    final suitGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.grey[600]!,
        Colors.grey[700]!,
      ],
    );

    final suitPath = Path();
    suitPath.moveTo(centerX - 70, 220);
    suitPath.lineTo(centerX - 60, 140);
    suitPath.quadraticBezierTo(centerX - 40, 120, centerX - 15, 125);
    suitPath.lineTo(centerX, 145);
    suitPath.lineTo(centerX + 15, 125);
    suitPath.quadraticBezierTo(centerX + 40, 120, centerX + 60, 140);
    suitPath.lineTo(centerX + 70, 220);
    suitPath.close();

    final suitPaint = Paint()
      ..shader = suitGradient.createShader(
        Rect.fromLTWH(0, 120, size.width, 100),
      );
    canvas.drawPath(suitPath, suitPaint);

    // Draw suit lapels
    final lapelPaint = Paint()
      ..color = Colors.grey[800]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    // Left lapel
    final leftLapel = Path();
    leftLapel.moveTo(centerX - 15, 125);
    leftLapel.lineTo(centerX - 25, 170);
    canvas.drawPath(leftLapel, lapelPaint);

    // Right lapel
    final rightLapel = Path();
    rightLapel.moveTo(centerX + 15, 125);
    rightLapel.lineTo(centerX + 25, 170);
    canvas.drawPath(rightLapel, lapelPaint);

    // Draw shirt/tie area
    final shirtPaint = Paint()..color = Colors.white;
    final shirtPath = Path();
    shirtPath.moveTo(centerX - 15, 125);
    shirtPath.lineTo(centerX, 145);
    shirtPath.lineTo(centerX + 15, 125);
    shirtPath.lineTo(centerX + 10, 180);
    shirtPath.lineTo(centerX - 10, 180);
    shirtPath.close();
    canvas.drawPath(shirtPath, shirtPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
