import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../models/setting_model/setting_model.dart';
part 'setting_services.g.dart';

@RestApi()
@lazySingleton
abstract class SettingServices {
  @factoryMethod
  factory SettingServices(Dio dio) => _SettingServices(dio);

  @GET('/settings')
  Future<SettingModel> getSettings();
}
