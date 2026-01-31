import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection_container.config.dart';

GetIt locater = GetIt.instance;

@injectableInit
Future<void> configure() => locater.init();
