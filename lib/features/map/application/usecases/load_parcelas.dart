import '../../domain/repositories/map_repository.dart';
import '../../../../core/types/result.dart';
import '../../domain/entities/parcela.dart';

class LoadParcelas {
  final MapRepository _repository;
  const LoadParcelas(this._repository);

  Future<Result<List<Parcela>>> call() {
    return _repository.fetchParcelas();
  }
}


