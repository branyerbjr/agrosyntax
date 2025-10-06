class EstadoCultivo {
  final double humedad; // 0..1
  final double nutrientes; // 0..1
  final double salud; // 0..1

  const EstadoCultivo({required this.humedad, required this.nutrientes, required this.salud});

  EstadoCultivo copyWith({double? humedad, double? nutrientes, double? salud}) =>
      EstadoCultivo(
        humedad: humedad ?? this.humedad,
        nutrientes: nutrientes ?? this.nutrientes,
        salud: salud ?? this.salud,
      );
}


