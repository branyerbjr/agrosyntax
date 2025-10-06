import '../../application/usecases/load_parcelas.dart';
import '../../../../core/types/result.dart';
import '../../domain/entities/parcela.dart';

class ParcelasState {
  final bool loading;
  final List<Parcela> parcelas;
  final Object? error;

  const ParcelasState({required this.loading, required this.parcelas, this.error});

  factory ParcelasState.initial() => const ParcelasState(loading: false, parcelas: <Parcela>[]);

  ParcelasState copyWith({bool? loading, List<Parcela>? parcelas, Object? error}) {
    return ParcelasState(
      loading: loading ?? this.loading,
      parcelas: parcelas ?? this.parcelas,
      error: error,
    );
  }
}

class ParcelasController {
  final LoadParcelas _loadParcelas;
  ParcelasState state = ParcelasState.initial();

  ParcelasController(this._loadParcelas);

  Future<void> fetch() async {
    state = state.copyWith(loading: true, error: null);
    final Result<List<Parcela>> res = await _loadParcelas();
    if (res.isSuccess) {
      state = state.copyWith(loading: false, parcelas: res.value);
    } else {
      state = state.copyWith(loading: false, error: res.error);
    }
  }
}


