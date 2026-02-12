import 'package:shared_preferences/shared_preferences.dart';

class Configuracao {
  double velocidadeTroca;
  int tempoExercicio;
  int tempoDescanso;
  int stepsIguaisSeguidos;
  bool podeStepFrente;
  bool podeStepTras;
  bool podeStepEsquerda;
  bool podeStepDireita;
  bool podeTrocarPerna;
  bool podeTriangulo;

  Configuracao({
    this.velocidadeTroca = 2.0,
    this.tempoExercicio = 120,
    this.tempoDescanso = 30,
    this.stepsIguaisSeguidos = 1,
    this.podeStepFrente = true,
    this.podeStepTras = true,
    this.podeStepEsquerda = true,
    this.podeStepDireita = true,
    this.podeTrocarPerna = true,
    this.podeTriangulo = true,
  });

  Future<void> salvar() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('velocidadeTroca', velocidadeTroca);
    await prefs.setInt('tempoExercicio', tempoExercicio);
    await prefs.setInt('tempoDescanso', tempoDescanso);
    await prefs.setInt('stepsIguaisSeguidos', stepsIguaisSeguidos);
    await prefs.setBool('podeStepFrente', podeStepFrente);
    await prefs.setBool('podeStepTras', podeStepTras);
    await prefs.setBool('podeStepEsquerda', podeStepEsquerda);
    await prefs.setBool('podeStepDireita', podeStepDireita);
    await prefs.setBool('podeTrocarPerna', podeTrocarPerna);
    await prefs.setBool('podeTriangulo', podeTriangulo);
  }

  static Future<Configuracao> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    return Configuracao(
      velocidadeTroca: prefs.getDouble('velocidadeTroca') ?? 2.0,
      tempoExercicio: prefs.getInt('tempoExercicio') ?? 120,
      tempoDescanso: prefs.getInt('tempoDescanso') ?? 30,
      stepsIguaisSeguidos: prefs.getInt('stepsIguaisSeguidos') ?? 1,
      podeStepFrente: prefs.getBool('podeStepFrente') ?? true,
      podeStepTras: prefs.getBool('podeStepTras') ?? true,
      podeStepEsquerda: prefs.getBool('podeStepEsquerda') ?? true,
      podeStepDireita: prefs.getBool('podeStepDireita') ?? true,
      podeTrocarPerna: prefs.getBool('podeTrocarPerna') ?? true,
      podeTriangulo: prefs.getBool('podeTriangulo') ?? true,
    );
  }
}
