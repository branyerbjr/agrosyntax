import '../../../../core/types/result.dart';
import '../../domain/entities/parcela.dart';
import '../../domain/repositories/map_repository.dart';

class MapRepositoryImpl implements MapRepository {
  @override
  Future<Result<List<Parcela>>> fetchParcelas() async {
    // Stub inicial: una sola parcela en Arequipa (aprox.)
    const Parcela p = Parcela(id: 'arequipa-1', latitude: -16.409, longitude: -71.537);
    return Result.ok(<Parcela>[p]);
  }
}


