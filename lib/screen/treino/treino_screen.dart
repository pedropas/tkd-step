import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:tkd_step/model/configuracao.dart';

enum TipoStep {
  frente(Icons.arrow_upward, 'FRENTE'),
  tras(Icons.arrow_downward, 'TRÁS'),
  esquerda(Icons.arrow_back, 'ESQUERDA'),
  direita(Icons.arrow_forward, 'DIREITA'),
  trocarPerna(Icons.sync, 'TROCAR PERNA'),
  triangulo(Icons.change_history, 'TRIÂNGULO');

  final IconData icone;
  final String label;

  const TipoStep(this.icone, this.label);
}

class TreinoScreen extends StatefulWidget {
  final Configuracao configuracao;

  const TreinoScreen({super.key, required this.configuracao});

  @override
  State<TreinoScreen> createState() => _TreinoScreenState();
}

class _TreinoScreenState extends State<TreinoScreen> {
  final _random = Random();
  Timer? _timer;
  bool _pausado = false;
  TipoStep? _stepAtual;
  int _repeticaoAtual = 0;
  late List<TipoStep> _stepsHabilitados;

  @override
  void initState() {
    super.initState();
    _stepsHabilitados = _buildStepsHabilitados();
    if (_stepsHabilitados.isNotEmpty) {
      _sortearStep();
      _iniciarTimer();
    }
  }

  List<TipoStep> _buildStepsHabilitados() {
    final config = widget.configuracao;
    final list = <TipoStep>[];
    if (config.podeStepFrente) list.add(TipoStep.frente);
    if (config.podeStepTras) list.add(TipoStep.tras);
    if (config.podeStepEsquerda) list.add(TipoStep.esquerda);
    if (config.podeStepDireita) list.add(TipoStep.direita);
    if (config.podeTrocarPerna) list.add(TipoStep.trocarPerna);
    if (config.podeTriangulo) list.add(TipoStep.triangulo);
    return list;
  }

  void _sortearStep() {
    if (_stepsHabilitados.isEmpty) return;

    final maxRepetidos = widget.configuracao.stepsIguaisSeguidos;

    if (_stepsHabilitados.length == 1) {
      setState(() => _stepAtual = _stepsHabilitados.first);
      return;
    }

    TipoStep novoStep;
    if (_repeticaoAtual >= maxRepetidos) {
      // Forçar step diferente
      final opcoes =
          _stepsHabilitados.where((s) => s != _stepAtual).toList();
      novoStep = opcoes[_random.nextInt(opcoes.length)];
    } else {
      novoStep = _stepsHabilitados[_random.nextInt(_stepsHabilitados.length)];
    }

    if (novoStep == _stepAtual) {
      _repeticaoAtual++;
    } else {
      _repeticaoAtual = 1;
    }

    setState(() => _stepAtual = novoStep);
  }

  void _iniciarTimer() {
    _timer?.cancel();
    final duracao = Duration(
      milliseconds: (widget.configuracao.velocidadeTroca * 1000).round(),
    );
    _timer = Timer.periodic(duracao, (_) => _sortearStep());
  }

  void _togglePausa() {
    setState(() {
      _pausado = !_pausado;
      if (_pausado) {
        _timer?.cancel();
      } else {
        _iniciarTimer();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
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
            children: [
              // AppBar customizada
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: theme.colorScheme.onPrimary,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'TREINO',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              // Conteúdo principal
              Expanded(
                child: _stepsHabilitados.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Text(
                            'Nenhum step habilitado.\nVolte e ative pelo menos um step nas configurações.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      )
                    : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _stepAtual?.icone ?? Icons.help_outline,
                              size: 200,
                              color: theme.colorScheme.onPrimary,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              _stepAtual?.label ?? '',
                              style:
                                  theme.textTheme.headlineMedium?.copyWith(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
              // Botão pausa/retomar
              if (_stepsHabilitados.isNotEmpty)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton.icon(
                      onPressed: _togglePausa,
                      icon: Icon(
                        _pausado ? Icons.play_arrow : Icons.pause,
                        size: 28,
                      ),
                      label: Text(
                        _pausado ? 'RETOMAR' : 'PAUSAR',
                        style:
                            const TextStyle(fontSize: 18, letterSpacing: 2),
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
            ],
          ),
        ),
      ),
    );
  }
}
