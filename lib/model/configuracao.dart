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
}
