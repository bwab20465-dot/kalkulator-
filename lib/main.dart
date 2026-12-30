import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Komik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Comic Sans MS',
      ),
      home: const KalkulatorPage(),
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String _display = '0';
  String _expression = '';
  double? _firstNumber;
  String? _operator;
  bool _shouldResetDisplay = false;

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _display = '0';
        _expression = '';
        _firstNumber = null;
        _operator = null;
        _shouldResetDisplay = false;
      } else if (value == '⌫') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
      } else if (value == '+' || value == '-' || value == '×' || value == '÷') {
        if (_firstNumber != null && _operator != null && !_shouldResetDisplay) {
          _calculate();
        }
        _firstNumber = double.tryParse(_display) ?? 0;
        _operator = value;
        _expression = '${_formatNumber(_firstNumber!)} $value';
        _shouldResetDisplay = true;
      } else if (value == '=') {
        if (_firstNumber != null && _operator != null) {
          _calculate();
          _expression = '';
          _operator = null;
          _firstNumber = null;
        }
      } else if (value == '.') {
        if (_shouldResetDisplay) {
          _display = '0.';
          _shouldResetDisplay = false;
        } else if (!_display.contains('.')) {
          _display += '.';
        }
      } else if (value == '±') {
        if (_display != '0') {
          _display = _display.startsWith('-')
              ? _display.substring(1)
              : '-$_display';
        }
      } else if (value == '%') {
        final current = double.tryParse(_display) ?? 0;
        _display = _formatNumber(current / 100);
        _shouldResetDisplay = true;
      } else {
        if (_shouldResetDisplay) {
          _display = value;
          _shouldResetDisplay = false;
        } else {
          _display = _display == '0' ? value : _display + value;
        }
      }
    });
  }

  void _calculate() {
    final second = double.tryParse(_display) ?? 0;
    double result = 0;
    switch (_operator) {
      case '+':
        result = _firstNumber! + second;
        break;
      case '-':
        result = _firstNumber! - second;
        break;
      case '×':
        result = _firstNumber! * second;
        break;
      case '÷':
        result = second == 0 ? 0 : _firstNumber! / second;
        break;
    }
    _display = _formatNumber(result);
    _shouldResetDisplay = true;
  }

  String _formatNumber(double n) {
    if (n == n.roundToDouble()) return n.toInt().toString();
    return n
        .toStringAsFixed(4)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ==== LATAR BELAKANG KOMIK POSTER ====
          Positioned.fill(
            child: CustomPaint(painter: ComicBackgroundPainter()),
          ),

          // ==== KONTEN ====
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Judul
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEB3B),
                      border: Border.all(color: Colors.black, width: 4),
                      boxShadow: const [
                        BoxShadow(color: Colors.black, offset: Offset(6, 6)),
                      ],
                    ),
                    child: const Text(
                      'KALKULATOR KU!',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Display
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black, width: 5),
                      boxShadow: const [
                        BoxShadow(color: Colors.black, offset: Offset(8, 8)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _expression.isEmpty ? ' ' : _expression,
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            _display,
                            style: const TextStyle(
                              fontSize: 52,
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Tombol-tombol
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 4,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.1,
                      children: [
                        _buildButton('C', const Color(0xFFFF5252)),
                        _buildButton('⌫', const Color(0xFFFFAB40)),
                        _buildButton('%', const Color(0xFF40C4FF)),
                        _buildButton('÷', const Color(0xFF69F0AE)),
                        _buildButton('7', Colors.white),
                        _buildButton('8', Colors.white),
                        _buildButton('9', Colors.white),
                        _buildButton('×', const Color(0xFF69F0AE)),
                        _buildButton('4', Colors.white),
                        _buildButton('5', Colors.white),
                        _buildButton('6', Colors.white),
                        _buildButton('-', const Color(0xFF69F0AE)),
                        _buildButton('1', Colors.white),
                        _buildButton('2', Colors.white),
                        _buildButton('3', Colors.white),
                        _buildButton('+', const Color(0xFF69F0AE)),
                        _buildButton('±', const Color(0xFFB388FF)),
                        _buildButton('0', Colors.white),
                        _buildButton('.', Colors.white),
                        _buildButton('=', const Color(0xFFFFEB3B)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String label, Color color) {
    return GestureDetector(
      onTap: () => _onButtonPressed(label),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: Colors.black, width: 3),
          boxShadow: const [
            BoxShadow(color: Colors.black, offset: Offset(4, 4)),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}

// ==== PAINTER LATAR BELAKANG KOMIK POSTER ====
class ComicBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 1. Pola titik halftone (khas komik)
    final dotPaint = Paint()..color = Colors.black.withOpacity(0.06);
    for (double y = 0; y < size.height; y += 24) {
      for (double x = 0; x < size.width; x += 24) {
        final offset = (y ~/ 24).isEven ? 0.0 : 12.0;
        canvas.drawCircle(Offset(x + offset, y), 2.5, dotPaint);
      }
    }

    // 2. Balon percakapan komik di pojok
    _drawSpeechBubble(
      canvas,
      Offset(size.width * 0.08, size.height * 0.12),
      70,
      'WOW!',
    );

    // 3. Bintang ledakan komik
    _drawStarburst(
      canvas,
      Offset(size.width * 0.88, size.height * 0.18),
      55,
      const Color(0xFFFFEB3B),
      'BOOM',
    );

    // 4. Kilat petir
    _drawLightning(canvas, Offset(size.width * 0.9, size.height * 0.55));

    // 5. Balon komik kedua
    _drawSpeechBubble(
      canvas,
      Offset(size.width * 0.12, size.height * 0.82),
      60,
      'BAM!',
    );

    // 6. Efek garis aksi (action lines)
    _drawActionLines(canvas, size);
  }

  void _drawSpeechBubble(
      Canvas canvas, Offset center, double radius, String text) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));

    // Ekor balon
    final tail = Path()
      ..moveTo(center.dx - 10, center.dy + radius - 5)
      ..lineTo(center.dx + 20, center.dy + radius + 25)
      ..lineTo(center.dx + 15, center.dy + radius - 10)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(tail, paint);
    canvas.drawPath(path, stroke);
    canvas.drawPath(tail, stroke);

    // Teks
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w900,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  void _drawStarburst(
      Canvas canvas, Offset center, double radius, Color color, String text) {
    final paint = Paint()..color = color;
    final stroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    const points = 10;
    for (int i = 0; i < points * 2; i++) {
      final r = i.isEven ? radius : radius * 0.5;
      final angle = (math.pi / points) * i - math.pi / 2;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
    canvas.drawPath(path, stroke);

    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.w900,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  void _drawLightning(Canvas canvas, Offset start) {
    final paint = Paint()
      ..color = const Color(0xFFFFEB3B)
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..lineTo(start.dx - 20, start.dy + 40)
      ..lineTo(start.dx - 5, start.dy + 40)
      ..lineTo(start.dx - 25, start.dy + 80)
      ..lineTo(start.dx + 5, start.dy + 35)
      ..lineTo(start.dx - 10, start.dy + 35)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, stroke);
  }

  void _drawActionLines(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.15)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Garis aksi di kiri atas
    for (int i = 0; i < 6; i++) {
      canvas.drawLine(
        Offset(0, size.height * 0.3 + i * 8),
        Offset(size.width * 0.15, size.height * 0.28 + i * 8),
        paint,
      );
    }

    // Garis aksi di kanan bawah
    for (int i = 0; i < 6; i++) {
      canvas.drawLine(
        Offset(size.width, size.height * 0.7 + i * 8),
        Offset(size.width * 0.85, size.height * 0.72 + i * 8),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
