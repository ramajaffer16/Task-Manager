import 'package:get_it/get_it.dart';
import '../repositories/task_repository.dart';
import '../cubits/task_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Register Repository
  getIt.registerSingleton<TaskRepository>(TaskRepository());
  
  // Initialize Hive repository
  await getIt<TaskRepository>().init();
  
  // Register Cubit Factory (creates new instance each time)
  getIt.registerFactory<TaskCubit>(
    () => TaskCubit(getIt<TaskRepository>()),
  );
}
