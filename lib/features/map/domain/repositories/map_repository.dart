import '../../../../core/types/result.dart';
import '../entities/parcela.dart';

abstract class MapRepository {
  Future<Result<List<Parcela>>> fetchParcelas();
}


