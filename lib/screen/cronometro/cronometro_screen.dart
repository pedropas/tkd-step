import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:tkd_step/model/configuracao.dart';

enum _Fase { exercicio, descanso }

class CronometroScreen extends StatefulWidget {
  final Configuracao configuracao;

  const CronometroScreen({super.key, required this.configuracao});

  @override
  State<CronometroScreen> createState() => _CronometroScreenState();
}

class _CronometroScreenState extends State<CronometroScreen> {
  final _audioPlayer = AudioPlayer();
  Timer? _timer;
  late int _segundosRestantes;
  _Fase _fase = _Fase.exercicio;
  bool _rodando = false;

  @override
  void initState() {
    super.initState();
    _segundosRestantes = widget.configuracao.tempoExercicio;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _iniciarTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (_segundosRestantes > 0) {
          _segundosRestantes--;
          if (_segundosRestantes > 0 && _segundosRestantes <= 5) {
            _tocarBeep();
          }
          if (_segundosRestantes == 0) {
            _trocarFase();
          }
        }
      });
    });
  }

  void _trocarFase() {
    if (_fase == _Fase.exercicio) {
      _fase = _Fase.descanso;
      _segundosRestantes = widget.configuracao.tempoDescanso;
    } else {
      _fase = _Fase.exercicio;
      _segundosRestantes = widget.configuracao.tempoExercicio;
    }
    // Timer continua rodando, próximo tick decrementa o novo valor
  }

  Future<void> _tocarBeep() async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('beep.wav'));
  }

  void _toggleIniciarPausar() {
    setState(() {
      if (_rodando) {
        _timer?.cancel();
        _rodando = false;
      } else {
        _rodando = true;
        _iniciarTimer();
      }
    });
  }

  void _resetar() {
    _timer?.cancel();
    setState(() {
      _rodando = false;
      _fase = _Fase.exercicio;
      _segundosRestantes = widget.configuracao.tempoExercicio;
    });
  }

  String _formatarTempo(int segundos) {
    final min = segundos ~/ 60;
    final seg = segundos % 60;
    return '${min.toString().padLeft(2, '0')}:${seg.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ehExercicio = _fase == _Fase.exercicio;
    final ultimos5 = _segundosRestantes <= 5 && _segundosRestantes > 0 && _rodando;

    final corFase = ehExercicio
        ? Colors.greenAccent
        : Colors.orangeAccent;

    final corTimer = ultimos5
        ? Colors.redAccent
        : theme.colorScheme.onPrimary;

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
              // Barra topo
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                      'CRONÔMETRO',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              // Conteúdo central
              const Spacer(flex: 2),
              Text(
                ehExercicio ? 'EXERCÍCIO' : 'DESCANSO',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: corFase,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                _formatarTempo(_segundosRestantes),
                style: const TextStyle(
                  fontSize: 96,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                  letterSpacing: 8,
                ).copyWith(color: corTimer),
              ),
              const SizedBox(height: 16),
              Icon(
                ehExercicio
                    ? Icons.fitness_center
                    : Icons.self_improvement,
                size: 48,
                color: corFase,
              ),
              const Spacer(flex: 3),
              // Botões
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 48),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton.icon(
                    onPressed: _toggleIniciarPausar,
                    icon: Icon(
                      _rodando ? Icons.pause : Icons.play_arrow,
                      size: 28,
                    ),
                    label: Text(
                      _rodando ? 'PAUSAR' : (_segundosRestantes == widget.configuracao.tempoExercicio && _fase == _Fase.exercicio && !_rodando ? 'INICIAR' : 'RETOMAR'),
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
              const SizedBox(height: 16),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 48),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: _resetar,
                    icon: Icon(
                      Icons.refresh,
                      size: 24,
                      color: theme.colorScheme.onPrimary,
                    ),
                    label: Text(
                      'RESETAR',
                      style: TextStyle(
                        fontSize: 18,
                        letterSpacing: 2,
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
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
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}
