import 'package:animatons/config/config.dart';
import 'package:animatons/screens/create_task_screen.dart';
import 'package:animatons/screens/home_screen.dart';
import 'package:go_router/go_router.dart';

final appRoutes = [
  GoRoute(
    path: RouteLocation.home,
    parentNavigatorKey: navigationKey,
    builder: HomeScreen.builder,
  ),

  GoRoute(
    path: RouteLocation.createTodo,
    parentNavigatorKey: navigationKey,
    builder: CreateTaskScreen.builder,
  ),
];
