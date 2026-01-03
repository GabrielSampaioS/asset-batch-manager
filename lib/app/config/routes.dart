import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/ui/screens/auth/login_screen.dart';
import 'package:db_projeto/ui/screens/auth/login_sso.screen.dart';
import 'package:db_projeto/ui/screens/batch/batch_form_screen.dart';
import 'package:db_projeto/ui/screens/home/home_page.dart';
import 'package:go_router/go_router.dart';

final routes = GoRouter(
  initialLocation: '/',

  routes: [
    GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/auth', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/authSSO', builder: (context, state) => const LoginSsoScreen()),
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    GoRoute(
      path: '/batch/:assetType',
      builder: (context, state) {
        final assetTypeParam = state.pathParameters['assetType'];
        if (assetTypeParam == null) {
          throw Exception('assetType não informado na rota');
        }
        final assetType = AssetType.values.firstWhere(
          (e) => e.name == assetTypeParam,
        );

        return BatchFormScreen(assetType: assetType);
      },
    ),
  ],
);
