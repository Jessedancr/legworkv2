import 'package:flutter/foundation.dart';
import 'package:legworkv2/core/constants/env/dev_env.dart';
import 'package:legworkv2/core/constants/env/env_fields.dart';
import 'package:legworkv2/core/constants/env/prod_env.dart';
import 'package:legworkv2/core/constants/env/staging_env.dart';

abstract interface class AppEnv implements EnvFields {
  factory AppEnv() => _instance;

  static const String _env = String.fromEnvironment(
    'app.env',
    defaultValue: kReleaseMode ? 'prod' : 'dev',
  );

  static String get name => _env;

  static final AppEnv _instance = switch (_env) {
    'dev' => DevEnv(),
    'staging' => StagingEnv(),
    'prod' => ProdEnv(),
    _ => throw StateError("Unknown app.env '$_env'. Use dev, staging or prod."),
  };
}
