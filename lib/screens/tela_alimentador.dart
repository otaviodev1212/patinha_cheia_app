import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class TelaAlimentador extends StatefulWidget {
  const TelaAlimentador({super.key});

  @override
  State<TelaAlimentador> createState() => _TelaAlimentadorState();
}

class _TelaAlimentadorState extends State<TelaAlimentador> {
  bool _ligado = false;
  String _horarioAcao = 'Aguardando comando';
  double _escalaBotao = 1.0;

  bool _conectadoBluetooth = false;
  bool _buscandoBluetooth = false;

  final Color _laranjaLogo = const Color(0xFFF25C05);

  String _pegarHoraAtual() {
    final agora = DateTime.now();
    final hora = agora.hour.toString().padLeft(2, '0');
    final minuto = agora.minute.toString().padLeft(2, '0');
    return 'Última ação: $hora:$minuto';
  }

  void _alternar() {
    if (!_conectadoBluetooth) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Conecte ao ESP32 primeiro!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      _ligado = !_ligado;
      _horarioAcao = _ligado ? 'Alimentando agora...' : _pegarHoraAtual();
    });
  }

  void _simularConexao() async {
    if (_conectadoBluetooth) {
      setState(() {
        _conectadoBluetooth = false;
      });
      return;
    }

    setState(() {
      _buscandoBluetooth = true;
    });

    await Future.delayed(const Duration(seconds: 1, milliseconds: 500));

    if (!mounted) return;

    setState(() {
      _buscandoBluetooth = false;
      _conectadoBluetooth = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final corStatus = _ligado ? Colors.green : Colors.grey;
    final corFundo = _ligado
        ? const Color(0xFFF0FDF4)
        : const Color(0xFFF9FAFB);

    return Scaffold(
      backgroundColor: corFundo,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.pets, color: _laranjaLogo, size: 24),
            const SizedBox(width: 8),
            Text(
              'Patinha Cheia',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: _laranjaLogo,
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // CARD BLUETOOTH
                InkWell(
                  onTap: _simularConexao,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _conectadoBluetooth
                            ? Colors.blueAccent.withOpacity(0.3)
                            : Colors.grey.withOpacity(0.2),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _buscandoBluetooth
                            ? const SizedBox(
                                width: 28,
                                height: 28,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: Colors.blueAccent,
                                ),
                              )
                            : Icon(
                                _conectadoBluetooth
                                    ? Icons.bluetooth_connected
                                    : Icons.bluetooth_disabled,
                                color: _conectadoBluetooth
                                    ? Colors.blueAccent
                                    : Colors.grey,
                                size: 28,
                              ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _conectadoBluetooth
                                    ? 'ESP32 Conectado'
                                    : 'Sem conexão',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: _conectadoBluetooth
                                      ? Colors.black87
                                      : Colors.grey[700],
                                ),
                              ),
                              Text(
                                _buscandoBluetooth
                                    ? 'Buscando dispositivos...'
                                    : _conectadoBluetooth
                                    ? 'Toque para desconectar'
                                    : 'Toque para conectar ao ESP32',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _conectadoBluetooth
                                ? Colors.green
                                : Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // CARD PRINCIPAL
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 40,
                    horizontal: 24,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: corStatus.withOpacity(0.2),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: corStatus.withOpacity(0.1),
                        blurRadius: 40,
                        spreadRadius: 10,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: corStatus.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _ligado ? Icons.pets : Icons.pets_outlined,
                          size: 80,
                          color: _ligado ? corStatus : _laranjaLogo,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        _ligado ? 'LIGADO' : 'DESLIGADO',
                        style: GoogleFonts.poppins(
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                          color: corStatus,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _ligado
                            ? 'Liberando ração...'
                            : 'O comedouro está pausado',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Divider(color: Colors.grey[200], thickness: 1),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 16,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _horarioAcao,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // BOTÃO
                GestureDetector(
                  onTapDown: (_) => setState(() => _escalaBotao = 0.95),
                  onTapUp: (_) => setState(() => _escalaBotao = 1.0),
                  onTapCancel: () => setState(() => _escalaBotao = 1.0),
                  child: AnimatedScale(
                    scale: _escalaBotao,
                    duration: const Duration(milliseconds: 100),
                    child: SizedBox(
                      width: double.infinity,
                      height: 72,
                      child: ElevatedButton(
                        onPressed: _alternar,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: !_conectadoBluetooth
                              ? Colors.grey[300]
                              : (_ligado ? Colors.white : _laranjaLogo),
                          foregroundColor: !_conectadoBluetooth
                              ? Colors.grey[600]
                              : (_ligado ? Colors.green : Colors.white),
                          elevation: (_ligado || !_conectadoBluetooth) ? 0 : 8,
                          shadowColor: _laranjaLogo.withOpacity(0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                            side: _ligado && _conectadoBluetooth
                                ? BorderSide(color: corStatus, width: 2)
                                : BorderSide.none,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _ligado
                                  ? Icons.stop_circle_outlined
                                  : Icons.play_circle_fill,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              _ligado
                                  ? 'Parar Alimentação'
                                  : 'Iniciar Alimentação',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
