// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:legacy_store/core/data/data_sources/cache_helper.dart' as _i749;
import 'package:legacy_store/core/data/data_sources/cache_helper_impl.dart'
    as _i362;
import 'package:legacy_store/core/services/navigation/app_router.dart' as _i277;
import 'package:legacy_store/di/app_module.dart' as _i741;
import 'package:legacy_store/feature/cart/data/repo/cart_repo.dart' as _i512;
import 'package:legacy_store/feature/cart/data/services/cart_services.dart'
    as _i160;
import 'package:legacy_store/feature/cart/presentation/manager/add_to_cart/add_to_cart_cubit.dart'
    as _i429;
import 'package:legacy_store/feature/cart/presentation/manager/cart_count/cart_count_cubit.dart'
    as _i986;
import 'package:legacy_store/feature/cart/presentation/manager/cart_product_cubit/cart_product_cubit.dart'
    as _i845;
import 'package:legacy_store/feature/cart/presentation/manager/delete_from_cart/delete_product_from_cart_cubit.dart'
    as _i313;
import 'package:legacy_store/feature/cart/presentation/manager/remove_from_cart/remove_from_cart_cubit.dart'
    as _i11;
import 'package:legacy_store/feature/categories/presentation/manager/category_cubit.dart'
    as _i682;
import 'package:legacy_store/feature/checkout/data/repo/checkout_repo.dart'
    as _i48;
import 'package:legacy_store/feature/checkout/data/services/checkout_services.dart'
    as _i413;
import 'package:legacy_store/feature/checkout/presentation/manager/checkout_cubit/checkout_cubit.dart'
    as _i872;
import 'package:legacy_store/feature/checkout/presentation/manager/copoun_cubit/copound_cubit.dart'
    as _i147;
import 'package:legacy_store/feature/checkout/presentation/manager/dropdown_list_cubit/dropdown_list_cubit.dart'
    as _i372;
import 'package:legacy_store/feature/contact_us/data/repos/contact_us_repo.dart'
    as _i682;
import 'package:legacy_store/feature/contact_us/data/services/contact_us_services.dart'
    as _i884;
import 'package:legacy_store/feature/contact_us/presentation/manager/contact_us_cubit.dart'
    as _i1004;
import 'package:legacy_store/feature/home/data/repos/home_repo.dart' as _i142;
import 'package:legacy_store/feature/home/data/services/home_services.dart'
    as _i705;
import 'package:legacy_store/feature/home/presentation/manager/home_cubit.dart'
    as _i522;
import 'package:legacy_store/feature/products/data/repos/product_repo.dart'
    as _i664;
import 'package:legacy_store/feature/products/data/service/product_services.dart'
    as _i386;
import 'package:legacy_store/feature/products/presentation/manager/product_detailes_cubit/product_detailes_cubit.dart'
    as _i665;
import 'package:legacy_store/feature/products/presentation/manager/products_cubit/products_cubit.dart'
    as _i794;
import 'package:legacy_store/feature/settings/data/repo/settings_repo.dart'
    as _i335;
import 'package:legacy_store/feature/settings/data/services/setting_services.dart'
    as _i464;
import 'package:legacy_store/feature/settings/presentation/manager/setting_cubit.dart'
    as _i752;
import 'package:legacy_store/feature/splash/data/repo/splash_repo.dart' as _i631;
import 'package:legacy_store/feature/splash/data/services/splash_services.dart'
    as _i321;
import 'package:legacy_store/feature/splash/presentation/manager/user_id_cubit.dart'
    as _i542;
import 'package:legacy_store/feature/subscribe/data/repo/subscription_repo.dart'
    as _i353;
import 'package:legacy_store/feature/subscribe/data/services/subscription_services.dart'
    as _i915;
import 'package:legacy_store/feature/subscribe/presentation/manager/subscription_cubit.dart'
    as _i1072;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.factory<_i986.CartCountCubit>(() => _i986.CartCountCubit());
    gh.singleton<_i277.AppRouter>(() => _i277.AppRouter());
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.lazySingleton<_i160.CartServices>(
      () => _i160.CartServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i413.CheckoutServices>(
      () => _i413.CheckoutServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i884.ContactUsServices>(
      () => _i884.ContactUsServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i705.HomeServices>(
      () => _i705.HomeServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i386.ProductServices>(
      () => _i386.ProductServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i464.SettingServices>(
      () => _i464.SettingServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i321.SplashServices>(
      () => _i321.SplashServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i915.SubscriptionServices>(
      () => _i915.SubscriptionServices(gh<_i361.Dio>()),
    );
    gh.singleton<_i749.CacheHelper>(
      () => _i362.CacheHelperImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i682.ContactUsRepo>(
      () => _i682.ContactUsRepo(gh<_i884.ContactUsServices>()),
    );
    gh.lazySingleton<_i48.CheckoutRepo>(
      () => _i48.CheckoutRepo(gh<_i413.CheckoutServices>()),
    );
    gh.factory<_i872.CheckoutCubit>(
      () => _i872.CheckoutCubit(gh<_i48.CheckoutRepo>()),
    );
    gh.factory<_i147.CopoundCubit>(
      () => _i147.CopoundCubit(gh<_i48.CheckoutRepo>()),
    );
    gh.factory<_i372.DropdownListCubit>(
      () => _i372.DropdownListCubit(gh<_i48.CheckoutRepo>()),
    );
    gh.lazySingleton<_i142.HomeRepo>(
      () => _i142.HomeRepo(gh<_i705.HomeServices>()),
    );
    gh.lazySingleton<_i335.SettingsRepo>(
      () => _i335.SettingsRepo(gh<_i464.SettingServices>()),
    );
    gh.lazySingleton<_i631.SplashRepo>(
      () => _i631.SplashRepo(gh<_i321.SplashServices>()),
    );
    gh.lazySingleton<_i353.SubscriptionRepo>(
      () => _i353.SubscriptionRepo(gh<_i915.SubscriptionServices>()),
    );
    gh.factory<_i1072.SubscriptionCubit>(
      () => _i1072.SubscriptionCubit(gh<_i353.SubscriptionRepo>()),
    );
    gh.lazySingleton<_i664.ProductRepo>(
      () => _i664.ProductRepo(gh<_i386.ProductServices>()),
    );
    gh.factory<_i542.UserIdCubit>(
      () => _i542.UserIdCubit(gh<_i631.SplashRepo>()),
    );
    gh.factory<_i682.CategoryCubit>(
      () => _i682.CategoryCubit(gh<_i142.HomeRepo>()),
    );
    gh.factory<_i522.HomeCubit>(() => _i522.HomeCubit(gh<_i142.HomeRepo>()));
    gh.lazySingleton<_i512.CartRepo>(
      () => _i512.CartRepo(gh<_i160.CartServices>()),
    );
    gh.factory<_i665.ProductDetailesCubit>(
      () => _i665.ProductDetailesCubit(gh<_i664.ProductRepo>()),
    );
    gh.factory<_i1004.ContactUsCubit>(
      () => _i1004.ContactUsCubit(gh<_i682.ContactUsRepo>()),
    );
    gh.factory<_i752.SettingCubit>(
      () => _i752.SettingCubit(gh<_i335.SettingsRepo>()),
    );
    gh.factory<_i794.ProductsCubit>(
      () => _i794.ProductsCubit(gh<_i142.HomeRepo>(), gh<_i664.ProductRepo>()),
    );
    gh.factory<_i429.AddToCartCubit>(
      () => _i429.AddToCartCubit(gh<_i512.CartRepo>()),
    );
    gh.factory<_i845.CartProductCubit>(
      () => _i845.CartProductCubit(gh<_i512.CartRepo>()),
    );
    gh.factory<_i313.DeleteProductFromCartCubit>(
      () => _i313.DeleteProductFromCartCubit(gh<_i512.CartRepo>()),
    );
    gh.factory<_i11.RemoveFromCartCubit>(
      () => _i11.RemoveFromCartCubit(gh<_i512.CartRepo>()),
    );
    return this;
  }
}

class _$AppModule extends _i741.AppModule {}
