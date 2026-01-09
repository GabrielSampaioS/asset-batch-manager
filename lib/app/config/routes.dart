import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/presentation/screens/auth/forgot_password_screen.dart';
import 'package:db_projeto/presentation/screens/auth/register_email_screen.dart';
import 'package:db_projeto/presentation/screens/auth/login_screen.dart';
import 'package:db_projeto/presentation/screens/auth/login_sso_screen.dart';
import 'package:db_projeto/presentation/screens/batch/batch_form_screen.dart';
import 'package:db_projeto/presentation/screens/home/home_page.dart';
import 'package:go_router/go_router.dart';
import 'package:db_projeto/main.dart';

final routes = GoRouter(
  initialLocation: '/auth/login',

  refreshListenable: authService,
  redirect: (context, state) {
    final isAuthRoute = state.matchedLocation.startsWith('/auth');
    final isAuthenticated = authService.isAuthenticated;

    // se NÃO estiver logado e tentar ir para login → ok
    if (!isAuthenticated && isAuthRoute) {
      return null;
    }

    // se NÃO estiver logado e tentar qualquer rota protegida
    if (!isAuthenticated && !isAuthRoute) {
      return '/auth/login';
    }

    // se estiver logado e tentar login
    if (isAuthenticated && isAuthRoute) {
      return '/home';
    }

    return null;
  },

  routes: [
    //AUTH
    GoRoute(
      path: '/auth/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),

    GoRoute(
      path: '/auth/login/sso',
      name: 'login-sso',
      builder: (context, state) => const LoginSsoScreen(),
    ),

    GoRoute(
      path: '/auth/register',
      name: 'register',
      builder: (context, state) => const RegisterEmailScreen(),
    ),
    GoRoute(
      path: '/auth/forgot-password',
      name: 'forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),

    //HOME
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => HomePage(),
    ),

    //BATCH
    GoRoute(
      path: '/batch/:assetType',
      name: 'batch-form',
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
