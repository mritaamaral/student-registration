import 'package:flutter/material.dart';

class CustomSnackBar {
  static void success(BuildContext context, String message) {
    _show(
      context,
      message: message,
      backgroundColor: Colors.green.shade600,
      icon: Icons.check_circle_outline,
    );
  }

  static void error(BuildContext context, String message) {
    _show(
      context,
      message: message,
      backgroundColor: Colors.red.shade600,
      icon: Icons.error_outline,
    );
  }

  //Guarda a referência d snack atual para podermos fechar se outra for chamada
  static OverlayEntry? _currentOverlay;

  static void _show(
      BuildContext context, {
        required String message,
        required Color backgroundColor,
        required IconData icon,
      }) {

    _currentOverlay?.remove();  //Remove a SnackBar anterior imediatamente se o usuário clicar várias vezes
    _currentOverlay = null;

    final overlayState = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => _AnimatedSnackBarWidget(
        message: message,
        backgroundColor: backgroundColor,
        icon: icon,
        onDismissed: () {
          if (_currentOverlay == overlayEntry) {
            overlayEntry.remove();
            _currentOverlay = null;
          }
        },
      ),
    );

    _currentOverlay = overlayEntry;
    overlayState.insert(overlayEntry);
  }
}

class _AnimatedSnackBarWidget extends StatefulWidget { // widget interno que gerencia a animação sutil
  final String message;
  final Color backgroundColor;
  final IconData icon;
  final VoidCallback onDismissed;

  const _AnimatedSnackBarWidget({
    required this.message,
    required this.backgroundColor,
    required this.icon,
    required this.onDismissed,
  });

  @override
  State<_AnimatedSnackBarWidget> createState() => _AnimatedSnackBarWidgetState();
}

class _AnimatedSnackBarWidgetState extends State<_AnimatedSnackBarWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController( // configura a duração da animação (300ms para ser sutil e rápida)
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation = CurvedAnimation( //surgimento suave da animação do snack
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>( // animação de deslocamento (cima e baixo)
      begin: const Offset(0, 0.2), // começa um pouco abaixo
      end: Offset.zero, // termina na posição original
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic, // curva para desacelerar
    ));

    //Inicia a animação de entrada
    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () { // define o tempo que a SnackBar fica visível antes de sumir
      if (mounted) {
        _controller.reverse().then((_) => widget.onDismissed()); // executa a animação de saída (reverse) e depois remove o widget
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter, //Posiciona no rodapé

        child: FadeTransition(
          opacity: _fadeAnimation,

          child: SlideTransition(
            position: _slideAnimation,

            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: widget.backgroundColor,
                borderRadius: BorderRadius.circular(12),

                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  )
                ],
              ),

              child: Material(
                color: Colors.transparent,
                child: Row(
                  mainAxisSize: MainAxisSize.min, //Ajusta ao tamanho do texto ou ocupa a largura se expandido
                  children: [
                    Icon(widget.icon, color: Colors.white, size: 24),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        widget.message,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}