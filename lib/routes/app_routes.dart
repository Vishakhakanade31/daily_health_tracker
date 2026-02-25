import 'package:get/get.dart';
import 'package:intershipapp/views/login_view.dart';
import 'package:intershipapp/views/dashboard_view.dart';
import 'package:intershipapp/views/activity_view.dart';
import 'package:intershipapp/views/graph_view.dart';

class Routes {
  static const login = '/';
  static const dashboard = '/dashboard';
  static const activity = '/activity';
  static const graph = '/graph';
}

class AppRoutes {
  static final routes = [
    GetPage(name: Routes.login, page: () => LoginView()),
    GetPage(name: Routes.dashboard, page: () => DashboardView()),
    GetPage(name: Routes.activity, page: () => ActivityView()),
    GetPage(name: Routes.graph, page: () => GraphView()),
  ];
}
