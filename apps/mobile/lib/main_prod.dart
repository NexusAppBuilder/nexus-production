import 'app/bootstrap.dart';
import 'core/env.dart';

void main() => bootstrap(AppEnv.fromDefines(flavor: AppFlavor.prod));
