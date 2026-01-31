import 'package:legacy_store/feature/subscribe/data/models/subscription_request_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
part 'subscription_services.g.dart';

@RestApi()
@lazySingleton
abstract class SubscriptionServices {
  @factoryMethod
  factory SubscriptionServices(Dio dio) => _SubscriptionServices(dio);

  @POST('/subscribe')
  Future<void> subscribe({
    @Body() required SubscriptionRequestModel subscriptionRequestModel,
  });
}
