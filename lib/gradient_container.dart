import 'package:flutter/material.dart';
import 'dart:math';
import 'text_estilo.dart';

class GradientContainer extends StatefulWidget {
  final Color color1;
  final Color color2;

  const GradientContainer(this.color1, this.color2, {super.key});

  const GradientContainer.purpura({super.key})
      : color1 = Colors.deepPurple,
        color2 = Colors.indigo;

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer>
    with TickerProviderStateMixin {
  int diceNumber = 1;
  bool isRolling = false;
  late AnimationController _controller;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _rollDice() {
    if (isRolling) return;

    setState(() {
      isRolling = true;
    });

    _controller.forward(from: 0.0);

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        diceNumber = Random().nextInt(6) + 1;
        isRolling = false;
      });
    });
  }

  void _showRules(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0a0a0a),
        title: const Text(
          '🎰 REGLAS DEL JUEGO 🎰',
          style: TextStyle(
            color: Color(0xFF00D9FF),
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 2,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildRuleItem('1. OBJETIVO', 'Obtener el mayor número posible'),
              _buildRuleItem('2. TURNO', 'Cada jugador lanza el dado una vez'),
              _buildRuleItem('3. RESULTADO', 'El dado muestra un número del 1 al 6'),
              _buildRuleItem('4. GANADOR', 'Quien obtenga el número más alto gana'),
              _buildRuleItem('5. EMPATE', 'En caso de empate, se lanza nuevamente'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF00D9FF),
            ),
            child: const Text('CERRAR', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildRuleItem(String title, String description) {
    final colors = [
      const Color(0xFF00D9FF),
      const Color(0xFFFF00FF),
      const Color(0xFF00FF00),
      const Color(0xFFFFFF00),
      const Color(0xFF00D9FF),
    ];
    final randomColor = colors[int.parse(title[0]) % colors.length];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: randomColor,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Container(
              height: 1,
              color: randomColor.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0a0a0a), Color(0xFF1a0a2e)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Título principal con efecto neón
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Text(
                '🎰 CASINO DICE 🎰',
                style: TextStyle(
                  color: Color(0xFF00D9FF),
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  shadows: [
                    Shadow(
                      color: Color(0xFF00D9FF),
                      blurRadius: 10,
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 2,
              width: 150,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Color(0xFF00D9FF),
                    Color(0xFFFF00FF),
                    Colors.transparent
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Dado con efecto neón
            ScaleTransition(
              scale: Tween(begin: 0.95, end: 1.05).animate(
                CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
              ),
              child: Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF00D9FF),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00D9FF).withOpacity(0.6),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                    BoxShadow(
                      color: const Color(0xFFFF00FF).withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF1a0a2e),
                      const Color(0xFF2a1a4e),
                    ],
                  ),
                ),
                child: Center(
                  child: RotationTransition(
                    turns: Tween(begin: 0.0, end: 5.0).animate(_controller),
                    child: Image.asset(
                      'assets/images/dice-$diceNumber.png',
                      width: 180,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Número del dado (si no está rodando)
            if (!isRolling)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF00FF00), width: 2),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00FF00).withOpacity(0.5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Text(
                  'NÚMERO: $diceNumber',
                  style: const TextStyle(
                    color: Color(0xFF00FF00),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            if (isRolling)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFFFFF00), width: 2),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFFF00).withOpacity(0.5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Text(
                  'RODANDO...',
                  style: TextStyle(
                    color: Color(0xFFFFFF00),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),

            const SizedBox(height: 50),

            // Botón Empezar a Jugar
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00FF00).withOpacity(0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: () => _showRules(context),
                icon: const Icon(Icons.casino, size: 24),
                label: const Text(
                  'EMPEZAR A JUGAR',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00FF00),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 8,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Botón Lanzar Dado
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF00FF).withOpacity(0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: isRolling ? null : _rollDice,
                icon: const Icon(Icons.games, size: 24),
                label: const Text(
                  'LANZAR DADO',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF00FF),
                  foregroundColor: Colors.black,
                  disabledBackgroundColor: const Color(0xFF555555),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 8,
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}