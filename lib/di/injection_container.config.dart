// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:legacy_store/core/data/data_sources/cache_helper.dart' as _i980;
import 'package:legacy_store/core/data/data_sources/cache_helper_impl.dart'
    as _i673;
import 'package:legacy_store/core/services/navigation/app_router.dart' as _i283;
import 'package:legacy_store/di/app_module.dart' as _i893;
import 'package:legacy_store/feature/cart/data/repo/cart_repo.dart' as _i100;
import 'package:legacy_store/feature/cart/data/services/cart_services.dart'
    as _i871;
import 'package:legacy_store/feature/cart/presentation/manager/add_to_cart/add_to_cart_cubit.dart'
    as _i210;
import 'package:legacy_store/feature/cart/presentation/manager/cart_count/cart_count_cubit.dart'
    as _i348;
import 'package:legacy_store/feature/cart/presentation/manager/cart_product_cubit/cart_product_cubit.dart'
    as _i199;
import 'package:legacy_store/feature/cart/presentation/manager/delete_from_cart/delete_product_from_cart_cubit.dart'
    as _i637;
import 'package:legacy_store/feature/cart/presentation/manager/remove_from_cart/remove_from_cart_cubit.dart'
    as _i666;
import 'package:legacy_store/feature/categories/presentation/manager/category_cubit.dart'
    as _i79;
import 'package:legacy_store/feature/checkout/data/repo/checkout_repo.dart'
    as _i209;
import 'package:legacy_store/feature/checkout/data/services/checkout_services.dart'
    as _i581;
import 'package:legacy_store/feature/checkout/presentation/manager/checkout_cubit/checkout_cubit.dart'
    as _i117;
import 'package:legacy_store/feature/checkout/presentation/manager/copoun_cubit/copound_cubit.dart'
    as _i728;
import 'package:legacy_store/feature/checkout/presentation/manager/dropdown_list_cubit/dropdown_list_cubit.dart'
    as _i515;
import 'package:legacy_store/feature/contact_us/data/repos/contact_us_repo.dart'
    as _i884;
import 'package:legacy_store/feature/contact_us/data/services/contact_us_services.dart'
    as _i347;
import 'package:legacy_store/feature/contact_us/presentation/manager/contact_us_cubit.dart'
    as _i631;
import 'package:legacy_store/feature/home/data/repos/home_repo.dart' as _i888;
import 'package:legacy_store/feature/home/data/services/home_services.dart'
    as _i366;
import 'package:legacy_store/feature/home/presentation/manager/home_cubit.dart'
    as _i454;
import 'package:legacy_store/feature/products/data/repos/product_repo.dart'
    as _i257;
import 'package:legacy_store/feature/products/data/service/product_services.dart'
    as _i957;
import 'package:legacy_store/feature/products/presentation/manager/product_detailes_cubit/product_detailes_cubit.dart'
    as _i74;
import 'package:legacy_store/feature/products/presentation/manager/products_cubit/products_cubit.dart'
    as _i1025;
import 'package:legacy_store/feature/settings/data/repo/settings_repo.dart'
    as _i401;
import 'package:legacy_store/feature/settings/data/services/setting_services.dart'
    as _i373;
import 'package:legacy_store/feature/settings/presentation/manager/setting_cubit.dart'
    as _i898;
import 'package:legacy_store/feature/splash/data/repo/splash_repo.dart'
    as _i871;
import 'package:legacy_store/feature/splash/data/services/splash_services.dart'
    as _i956;
import 'package:legacy_store/feature/splash/presentation/manager/user_id_cubit.dart'
    as _i567;
import 'package:legacy_store/feature/subscribe/data/repo/subscription_repo.dart'
    as _i652;
import 'package:legacy_store/feature/subscribe/data/services/subscription_services.dart'
    as _i557;
import 'package:legacy_store/feature/subscribe/presentation/manager/subscription_cubit.dart'
    as _i450;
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
    gh.factory<_i348.CartCountCubit>(() => _i348.CartCountCubit());
    gh.singleton<_i283.AppRouter>(() => _i283.AppRouter());
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.singleton<_i980.CacheHelper>(
      () => _i673.CacheHelperImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i871.CartServices>(
      () => _i871.CartServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i581.CheckoutServices>(
      () => _i581.CheckoutServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i347.ContactUsServices>(
      () => _i347.ContactUsServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i366.HomeServices>(
      () => _i366.HomeServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i957.ProductServices>(
      () => _i957.ProductServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i373.SettingServices>(
      () => _i373.SettingServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i956.SplashServices>(
      () => _i956.SplashServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i557.SubscriptionServices>(
      () => _i557.SubscriptionServices(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i871.SplashRepo>(
      () => _i871.SplashRepo(gh<_i956.SplashServices>()),
    );
    gh.lazySingleton<_i888.HomeRepo>(
      () => _i888.HomeRepo(gh<_i366.HomeServices>()),
    );
    gh.lazySingleton<_i257.ProductRepo>(
      () => _i257.ProductRepo(gh<_i957.ProductServices>()),
    );
    gh.lazySingleton<_i652.SubscriptionRepo>(
      () => _i652.SubscriptionRepo(gh<_i557.SubscriptionServices>()),
    );
    gh.lazySingleton<_i100.CartRepo>(
      () => _i100.CartRepo(gh<_i871.CartServices>()),
    );
    gh.factory<_i79.CategoryCubit>(
      () => _i79.CategoryCubit(gh<_i888.HomeRepo>()),
    );
    gh.factory<_i454.HomeCubit>(() => _i454.HomeCubit(gh<_i888.HomeRepo>()));
    gh.lazySingleton<_i884.ContactUsRepo>(
      () => _i884.ContactUsRepo(gh<_i347.ContactUsServices>()),
    );
    gh.lazySingleton<_i209.CheckoutRepo>(
      () => _i209.CheckoutRepo(gh<_i581.CheckoutServices>()),
    );
    gh.factory<_i74.ProductDetailesCubit>(
      () => _i74.ProductDetailesCubit(gh<_i257.ProductRepo>()),
    );
    gh.lazySingleton<_i401.SettingsRepo>(
      () => _i401.SettingsRepo(gh<_i373.SettingServices>()),
    );
    gh.factory<_i1025.ProductsCubit>(
      () => _i1025.ProductsCubit(gh<_i888.HomeRepo>(), gh<_i257.ProductRepo>()),
    );
    gh.factory<_i567.UserIdCubit>(
      () => _i567.UserIdCubit(gh<_i871.SplashRepo>()),
    );
    gh.factory<_i450.SubscriptionCubit>(
      () => _i450.SubscriptionCubit(gh<_i652.SubscriptionRepo>()),
    );
    gh.factory<_i631.ContactUsCubit>(
      () => _i631.ContactUsCubit(gh<_i884.ContactUsRepo>()),
    );
    gh.factory<_i210.AddToCartCubit>(
      () => _i210.AddToCartCubit(gh<_i100.CartRepo>()),
    );
    gh.factory<_i199.CartProductCubit>(
      () => _i199.CartProductCubit(gh<_i100.CartRepo>()),
    );
    gh.factory<_i637.DeleteProductFromCartCubit>(
      () => _i637.DeleteProductFromCartCubit(gh<_i100.CartRepo>()),
    );
    gh.factory<_i666.RemoveFromCartCubit>(
      () => _i666.RemoveFromCartCubit(gh<_i100.CartRepo>()),
    );
    gh.factory<_i898.SettingCubit>(
      () => _i898.SettingCubit(gh<_i401.SettingsRepo>()),
    );
    gh.factory<_i117.CheckoutCubit>(
      () => _i117.CheckoutCubit(gh<_i209.CheckoutRepo>()),
    );
    gh.factory<_i728.CopoundCubit>(
      () => _i728.CopoundCubit(gh<_i209.CheckoutRepo>()),
    );
    gh.factory<_i515.DropdownListCubit>(
      () => _i515.DropdownListCubit(gh<_i209.CheckoutRepo>()),
    );
    return this;
  }
}

class _$AppModule extends _i893.AppModule {}
