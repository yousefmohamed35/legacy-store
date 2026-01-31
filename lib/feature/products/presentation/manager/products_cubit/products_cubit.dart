import 'package:bloc/bloc.dart';
import 'package:legacy_store/core/data/enums/enums.dart';
import 'package:legacy_store/feature/home/data/repos/home_repo.dart';
import 'package:legacy_store/feature/products/data/repos/product_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../home/data/models/product_model/product_datum.dart';
part 'products_state.dart';
part 'products_cubit.freezed.dart';

@injectable
class ProductsCubit extends Cubit<ProductsState> {
  final HomeRepo _homeRepo;
  final ProductRepo _productRepo;

  ProductsCubit(this._homeRepo, this._productRepo)
    : super(const ProductsState.initial());

  int _page = 1;
  bool _isFetching = false;
  String? _search;
  final List<ProductDatum> _products = [];

  Future<void> getProducts({
    required ProductsSource productsSource,
    bool loadMore = false,
    int? id,
    String? search,
  }) async {
    if (_isFetching) return;
    _isFetching = true;
    if (!loadMore) {
      _page = 1;
      _products.clear();
      _search = search;
      emit(const ProductsState.loading());
    } else {
      _page++;
    }

    final result = productsSource == ProductsSource.search
        ? await _homeRepo.getProductsBySearch(page: _page, search: _search)
        : productsSource == ProductsSource.category
        ? await _homeRepo.getProductsByCategory(id: id!, page: _page)
        : productsSource == ProductsSource.related
        ? await _productRepo.getRelatedProducts(id: id!, page: _page)
        : await _homeRepo.getProducts(page: _page);

    result.fold(
      (fail) {
        if (loadMore && _page > 1) {
          _page--;
        }

        _isFetching = false;
        if (_products.isNotEmpty) {
          emit(
            ProductsState.success(
              data: List<ProductDatum>.from(_products),
              hasMore: false,
            ),
          );
        } else {
          emit(ProductsState.failed(message: fail.message));
        }
      },
      (response) {
        final meta = response.meta;
        int currentPage = _extractPageNumber(meta?.currentPage);
        int lastPage = _extractPageNumber(meta?.lastPage);

        final hasMore = currentPage < lastPage;
        _products.addAll(response.data ?? []);
        _isFetching = false;
        emit(
          ProductsState.success(
            data: List<ProductDatum>.from(_products),
            hasMore: hasMore,
          ),
        );
      },
    );
  }

  int _extractPageNumber(dynamic pageData) {
    if (pageData is int) {
      return pageData;
    } else if (pageData is List && pageData.isNotEmpty) {
      return pageData.first is int ? pageData.first : 1;
    }
    return 1;
  }

  void reset() {
    _page = 1;
    _products.clear();
    _search = '';
    _isFetching = false;
    emit(const ProductsState.initial());
  }

  bool get isFetching => _isFetching;
  int get currentPage => _page;
  String? get currentSearch => _search;
}
