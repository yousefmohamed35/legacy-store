import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/constants/cache_keys.dart';
import '../../../../../core/data/data_sources/cache_helper.dart';
import '../../../../../di/injection_container.dart';
part 'cart_count_state.dart';
part 'cart_count_cubit.freezed.dart';

@injectable
class CartCountCubit extends Cubit<CartCountState> {
  CartCountCubit() : super(CartCountState.initial());

  final CacheHelper _cache = locater<CacheHelper>();

  Future<void> load({int? newCount}) async {
    emit(const CartCountState.loading());

    final hasKey = await _cache.has(CacheKeys.cartCount);

    if (hasKey) {
      if (newCount != null) {
        await _cache.put(CacheKeys.cartCount, newCount);
      }
      final count = await _cache.get(CacheKeys.cartCount) as int;
      emit(CartCountState.success(count: count));
    } else {
      await _cache.put(CacheKeys.cartCount, newCount ?? 0);
      emit(CartCountState.success(count: newCount ?? 0));
    }
  }

  Future<void> increment({required int count}) async {
    final current = await _cache.get(CacheKeys.cartCount) as int? ?? 0;
    final newCount = current + count;

    await _cache.put(CacheKeys.cartCount, newCount);
    emit(CartCountState.success(count: newCount));
  }

  Future<void> decrement({required int count}) async {
    final current = await _cache.get(CacheKeys.cartCount) as int? ?? 0;
    if (current == 0) return;

    final newCount = current - 1;
    await _cache.put(CacheKeys.cartCount, newCount);
    emit(CartCountState.success(count: newCount));
  }

  Future<void> reset() async {
    await _cache.put(CacheKeys.cartCount, 0);
    emit(const CartCountState.success(count: 0));
  }
}
