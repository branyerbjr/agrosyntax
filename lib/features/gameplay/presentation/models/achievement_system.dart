enum AchievementType {
  // Logros de cultivo
  firstHarvest,
  masterFarmer,
  greenThumb,
  cropDiversity,
  
  // Logros de acuaponia
  fishKeeper,
  aquaponicsMaster,
  waterWizard,
  
  // Logros de sostenibilidad
  ecoWarrior,
  zeroWaste,
  renewableEnergy,
  
  // Logros de progreso
  millionaire,
  speedGrower,
  weatherMaster,
  seasonExplorer,
}

class Achievement {
  final AchievementType type;
  final String title;
  final String description;
  final String emoji;
  final int reward;
  final bool isUnlocked;
  final DateTime? unlockedAt;
  
  Achievement({
    required this.type,
    required this.title,
    required this.description,
    required this.emoji,
    required this.reward,
    this.isUnlocked = false,
    this.unlockedAt,
  });
  
  Achievement copyWith({
    bool? isUnlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      type: type,
      title: title,
      description: description,
      emoji: emoji,
      reward: reward,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}

class AchievementSystem {
  final Map<AchievementType, Achievement> _achievements = {};
  
  AchievementSystem() {
    _initializeAchievements();
  }
  
  void _initializeAchievements() {
    _achievements[AchievementType.firstHarvest] = Achievement(
      type: AchievementType.firstHarvest,
      title: 'Primera Cosecha',
      description: 'Cosecha tu primera planta',
      emoji: '🌱',
      reward: 50,
    );
    
    _achievements[AchievementType.masterFarmer] = Achievement(
      type: AchievementType.masterFarmer,
      title: 'Maestro Agricultor',
      description: 'Cosecha 100 plantas',
      emoji: '👨‍🌾',
      reward: 500,
    );
    
    _achievements[AchievementType.greenThumb] = Achievement(
      type: AchievementType.greenThumb,
      title: 'Pulgar Verde',
      description: 'Mantén 10 plantas saludables al mismo tiempo',
      emoji: '👍',
      reward: 200,
    );
    
    _achievements[AchievementType.cropDiversity] = Achievement(
      type: AchievementType.cropDiversity,
      title: 'Diversidad de Cultivos',
      description: 'Cultiva 5 tipos diferentes de plantas',
      emoji: '🌾',
      reward: 300,
    );
    
    _achievements[AchievementType.fishKeeper] = Achievement(
      type: AchievementType.fishKeeper,
      title: 'Cuidador de Peces',
      description: 'Mantén 5 peces saludables',
      emoji: '🐟',
      reward: 150,
    );
    
    _achievements[AchievementType.aquaponicsMaster] = Achievement(
      type: AchievementType.aquaponicsMaster,
      title: 'Maestro de Acuaponia',
      description: 'Mantén un sistema acuapónico perfecto por 10 días',
      emoji: '🏆',
      reward: 1000,
    );
    
    _achievements[AchievementType.waterWizard] = Achievement(
      type: AchievementType.waterWizard,
      title: 'Mago del Agua',
      description: 'Mantén la calidad del agua al 100% por 5 días',
      emoji: '💧',
      reward: 250,
    );
    
    _achievements[AchievementType.ecoWarrior] = Achievement(
      type: AchievementType.ecoWarrior,
      title: 'Guerrero Ecológico',
      description: 'Usa solo fertilizantes orgánicos por 20 días',
      emoji: '🌍',
      reward: 400,
    );
    
    _achievements[AchievementType.zeroWaste] = Achievement(
      type: AchievementType.zeroWaste,
      title: 'Cero Desperdicios',
      description: 'Recicla todos los desechos del sistema',
      emoji: '♻️',
      reward: 350,
    );
    
    _achievements[AchievementType.renewableEnergy] = Achievement(
      type: AchievementType.renewableEnergy,
      title: 'Energía Renovable',
      description: 'Genera 1000 unidades de energía solar',
      emoji: '☀️',
      reward: 600,
    );
    
    _achievements[AchievementType.millionaire] = Achievement(
      type: AchievementType.millionaire,
      title: 'Millonario',
      description: 'Acumula \$10,000 en ganancias',
      emoji: '💰',
      reward: 2000,
    );
    
    _achievements[AchievementType.speedGrower] = Achievement(
      type: AchievementType.speedGrower,
      title: 'Cultivador Veloz',
      description: 'Cosecha una planta en menos de 2 días',
      emoji: '⚡',
      reward: 300,
    );
    
    _achievements[AchievementType.weatherMaster] = Achievement(
      type: AchievementType.weatherMaster,
      title: 'Maestro del Clima',
      description: 'Sobrevive a todos los tipos de clima',
      emoji: '🌤️',
      reward: 500,
    );
    
    _achievements[AchievementType.seasonExplorer] = Achievement(
      type: AchievementType.seasonExplorer,
      title: 'Explorador de Estaciones',
      description: 'Completa un año completo (4 estaciones)',
      emoji: '🗓️',
      reward: 800,
    );
  }
  
  List<Achievement> getAllAchievements() {
    return _achievements.values.toList();
  }
  
  List<Achievement> getUnlockedAchievements() {
    return _achievements.values.where((a) => a.isUnlocked).toList();
  }
  
  List<Achievement> getLockedAchievements() {
    return _achievements.values.where((a) => !a.isUnlocked).toList();
  }
  
  Achievement? getAchievement(AchievementType type) {
    return _achievements[type];
  }
  
  bool unlockAchievement(AchievementType type) {
    final achievement = _achievements[type];
    if (achievement != null && !achievement.isUnlocked) {
      _achievements[type] = achievement.copyWith(
        isUnlocked: true,
        unlockedAt: DateTime.now(),
      );
      return true;
    }
    return false;
  }
  
  int getTotalRewardsEarned() {
    return getUnlockedAchievements()
        .map((a) => a.reward)
        .fold(0, (sum, reward) => sum + reward);
  }
  
  double getCompletionPercentage() {
    if (_achievements.isEmpty) return 0.0;
    return (getUnlockedAchievements().length / _achievements.length) * 100;
  }
  
  List<Achievement> getRecentAchievements({int limit = 5}) {
    final unlocked = getUnlockedAchievements();
    unlocked.sort((a, b) {
      if (a.unlockedAt == null && b.unlockedAt == null) return 0;
      if (a.unlockedAt == null) return 1;
      if (b.unlockedAt == null) return -1;
      return b.unlockedAt!.compareTo(a.unlockedAt!);
    });
    return unlocked.take(limit).toList();
  }
}
