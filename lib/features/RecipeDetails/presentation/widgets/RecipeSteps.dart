import 'package:flutter/material.dart';

class RecipeSteps extends StatelessWidget {
  final List<String> instructions;
  const RecipeSteps({Key? key, required this.instructions}) : super(key: key);

  @override
  Widget build(BuildContext context) {
 final steps = instructions;


    return Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white, // أو أي لون خلفية
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: Colors.teal, // لون الإطار
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.teal.withOpacity(0.1),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
   child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: List.generate(
    instructions.length,
    (index) => _StepItem(
      stepNumber: index + 1,
      description: instructions[index],
      isLast: index == instructions.length - 1,
    ),
  ),
),

     ) );
  }
}


class _StepItem extends StatelessWidget {
  final int stepNumber;
  final String description;
  final bool isLast;

  const _StepItem({
    required this.stepNumber,
    required this.description,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      
        Column(
          children: [
            // الدائرة
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.teal, width: 2),
                color: Colors.white,
              ),

            ),

            // الخط المتقطع (يظهر فقط إذا لم تكن آخر خطوة)
            if (!isLast)
              Container(
                width: 2,
                height: 50,
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: CustomPaint(
                  painter: _DashedLinePainter(color: Colors.teal.withOpacity(0.6)),
                ),
              ),
          ],
        ),

        const SizedBox(width: 12),

  
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2.0, bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Step $stepNumber',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14.5,
                    height: 1.6,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

///  رسم الخط المتقطع العمودي
class _DashedLinePainter extends CustomPainter {
  final Color color;
  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2;

    const dashHeight = 6;
    const dashSpace = 4;
    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
