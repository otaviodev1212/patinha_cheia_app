import 'package:material_ui/material_ui.dart';

import 'package:google_fonts/google_fonts.dart';

import 'tela_alimentador.dart';

class TelaSplash extends StatefulWidget {
  const TelaSplash({super.key});

  @override
  State<TelaSplash> createState() => _TelaSplashState();
}

class _TelaSplashState extends State<TelaSplash> with TickerProviderStateMixin {
  late AnimationController _entradaController;
  late Animation<double> _escala;
  late Animation<double> _opacidade;
  late Animation<Offset> _deslize;

  final Color _laranjaLogo = const Color(0xFFF25C05);

  @override
  void initState() {
    super.initState();

    _entradaController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _escala = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _entradaController, curve: Curves.easeOutBack),
    );

    _opacidade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entradaController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _deslize = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _entradaController,
            curve: Curves.easeOutCubic,
          ),
        );

    _executarAnimacao();
  }

  Future<void> _executarAnimacao() async {
    await _entradaController.forward();
    if (!mounted) return;

    await Future.delayed(const Duration(milliseconds: 2000));
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const TelaAlimentador()),
    );
  }

  @override
  void dispose() {
    _entradaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      body: Stack(
        children: [
          // --- PATA NO CENTRO DA TELA ---
          Center(
            child: AnimatedBuilder(
              animation: _entradaController,
              builder: (context, child) {
                return Opacity(
                  opacity: _opacidade.value,
                  child: Transform.scale(
                    scale: _escala.value,
                    child: Image.asset(
                      'assets/icone.png',
                      width: 160,
                      height: 160,
                    ),
                  ),
                );
              },
            ),
          ),

          // --- NOME LÁ EMBAIXO (Estilo Duolingo) ---
          Positioned(
            bottom: 80, // Distância do fundo da tela (bem baixo)
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _entradaController,
              builder: (context, child) {
                return Opacity(
                  opacity: _opacidade.value,
                  child: SlideTransition(
                    position: _deslize,
                    child: Column(
                      children: [
                        Text(
                          'Patinha Cheia',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.nunito(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            color: _laranjaLogo,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Alimente seus gatinhos',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.nunito(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
