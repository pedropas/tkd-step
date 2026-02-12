import 'package:flutter/material.dart';
import 'package:tkd_step/model/configuracao.dart';
import 'package:tkd_step/screen/configuracao/configuracao_screen.dart';
import 'package:tkd_step/screen/cronometro/cronometro_screen.dart';
import 'package:tkd_step/screen/treino/treino_screen.dart';

class AberturaScreen extends StatefulWidget {
  const AberturaScreen({super.key});

  @override
  State<AberturaScreen> createState() => _AberturaScreenState();
}

class _AberturaScreenState extends State<AberturaScreen> {
  var _configuracao = Configuracao();

  @override
  void initState() {
    super.initState();
    _carregarConfiguracao();
  }

  Future<void> _carregarConfiguracao() async {
    final config = await Configuracao.carregar();
    setState(() => _configuracao = config);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primaryContainer,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Icon(
                Icons.sports_martial_arts,
                size: 120,
                color: theme.colorScheme.onPrimary,
              ),
              const SizedBox(height: 24),
              Text(
                'TKD STEP',
                style: theme.textTheme.headlineLarge?.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Treinamento de Taekwondo',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onPrimary.withAlpha(200),
                ),
              ),
              const Spacer(flex: 3),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TreinoScreen(configuracao: _configuracao),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_arrow, size: 28),
                    label: const Text(
                      'INICIAR',
                      style: TextStyle(fontSize: 18, letterSpacing: 2),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: theme.colorScheme.onPrimary,
                      foregroundColor: theme.colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final result = await Navigator.push<Configuracao>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ConfiguracaoScreen(
                            configuracao: _configuracao,
                          ),
                        ),
                      );
                      if (result != null) {
                        setState(() => _configuracao = result);
                        result.salvar();
                      }
                    },
                    icon: const Icon(Icons.settings, size: 24),
                    label: const Text(
                      'CONFIGURAR',
                      style: TextStyle(fontSize: 18, letterSpacing: 2),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.onPrimary,
                      side: BorderSide(
                        color: theme.colorScheme.onPrimary,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CronometroScreen(
                            configuracao: _configuracao,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.timer, size: 24),
                    label: const Text(
                      'CRONÔMETRO',
                      style: TextStyle(fontSize: 18, letterSpacing: 2),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.onPrimary,
                      side: BorderSide(
                        color: theme.colorScheme.onPrimary,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
