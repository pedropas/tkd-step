import 'package:flutter/material.dart';
import 'package:tkd_step/model/configuracao.dart';

class ConfiguracaoScreen extends StatefulWidget {
  final Configuracao configuracao;

  const ConfiguracaoScreen({super.key, required this.configuracao});

  @override
  State<ConfiguracaoScreen> createState() => _ConfiguracaoScreenState();
}

class _ConfiguracaoScreenState extends State<ConfiguracaoScreen> {
  late double _velocidadeTroca;
  late int _tempoExercicio;
  late int _tempoDescanso;
  late int _stepsIguaisSeguidos;
  late bool _podeStepFrente;
  late bool _podeStepTras;
  late bool _podeStepEsquerda;
  late bool _podeStepDireita;
  late bool _podeTrocarPerna;
  late bool _podeTriangulo;

  @override
  void initState() {
    super.initState();
    final config = widget.configuracao;
    _velocidadeTroca = config.velocidadeTroca;
    _tempoExercicio = config.tempoExercicio;
    _tempoDescanso = config.tempoDescanso;
    _stepsIguaisSeguidos = config.stepsIguaisSeguidos;
    _podeStepFrente = config.podeStepFrente;
    _podeStepTras = config.podeStepTras;
    _podeStepEsquerda = config.podeStepEsquerda;
    _podeStepDireita = config.podeStepDireita;
    _podeTrocarPerna = config.podeTrocarPerna;
    _podeTriangulo = config.podeTriangulo;
  }

  Configuracao _buildConfiguracao() {
    return Configuracao(
      velocidadeTroca: _velocidadeTroca,
      tempoExercicio: _tempoExercicio,
      tempoDescanso: _tempoDescanso,
      stepsIguaisSeguidos: _stepsIguaisSeguidos,
      podeStepFrente: _podeStepFrente,
      podeStepTras: _podeStepTras,
      podeStepEsquerda: _podeStepEsquerda,
      podeStepDireita: _podeStepDireita,
      podeTrocarPerna: _podeTrocarPerna,
      podeTriangulo: _podeTriangulo,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          Navigator.pop(context, _buildConfiguracao());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Configurações'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, _buildConfiguracao()),
          ),
        ),
        body: ListView(
          children: [
            _buildSectionHeader('Tempo'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    flex: 3,
                    child: Text('Velocidade de troca'),
                  ),
                  Expanded(
                    flex: 5,
                    child: Slider(
                      value: _velocidadeTroca,
                      min: 0.5,
                      max: 5.0,
                      divisions: 9,
                      label: '${_velocidadeTroca.toStringAsFixed(1)}s',
                      onChanged: (value) {
                        setState(() => _velocidadeTroca = value);
                      },
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: Text(
                      '${_velocidadeTroca.toStringAsFixed(1)}s',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    flex: 3,
                    child: Text('Tempo de exercício'),
                  ),
                  Expanded(
                    flex: 5,
                    child: Slider(
                      value: _tempoExercicio.toDouble(),
                      min: 10,
                      max: 300,
                      divisions: 29,
                      label: '${_tempoExercicio}s',
                      onChanged: (value) {
                        setState(() => _tempoExercicio = value.round());
                      },
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: Text(
                      '${_tempoExercicio}s',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    flex: 3,
                    child: Text('Tempo de descanso'),
                  ),
                  Expanded(
                    flex: 5,
                    child: Slider(
                      value: _tempoDescanso.toDouble(),
                      min: 5,
                      max: 120,
                      divisions: 23,
                      label: '${_tempoDescanso}s',
                      onChanged: (value) {
                        setState(() => _tempoDescanso = value.round());
                      },
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: Text(
                      '${_tempoDescanso}s',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    flex: 3,
                    child: Text('Nº de steps iguais seguidos'),
                  ),
                  Expanded(
                    flex: 5,
                    child: Slider(
                      value: _stepsIguaisSeguidos.toDouble(),
                      min: 1,
                      max: 5,
                      divisions: 4,
                      label: '$_stepsIguaisSeguidos',
                      onChanged: (value) {
                        setState(() => _stepsIguaisSeguidos = value.round());
                      },
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: Text(
                      '$_stepsIguaisSeguidos',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            _buildSectionHeader('Steps permitidos'),
            SwitchListTile(
              title: const Text('Pode step para frente'),
              value: _podeStepFrente,
              onChanged: (value) {
                setState(() => _podeStepFrente = value);
              },
            ),
            SwitchListTile(
              title: const Text('Pode step para trás'),
              value: _podeStepTras,
              onChanged: (value) {
                setState(() => _podeStepTras = value);
              },
            ),
            SwitchListTile(
              title: const Text('Pode step para esquerda'),
              value: _podeStepEsquerda,
              onChanged: (value) {
                setState(() => _podeStepEsquerda = value);
              },
            ),
            SwitchListTile(
              title: const Text('Pode step para direita'),
              value: _podeStepDireita,
              onChanged: (value) {
                setState(() => _podeStepDireita = value);
              },
            ),
            const Divider(),
            _buildSectionHeader('Outros'),
            SwitchListTile(
              title: const Text('Pode trocar perna'),
              value: _podeTrocarPerna,
              onChanged: (value) {
                setState(() => _podeTrocarPerna = value);
              },
            ),
            SwitchListTile(
              title: const Text('Pode triângulo'),
              value: _podeTriangulo,
              onChanged: (value) {
                setState(() => _podeTriangulo = value);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
