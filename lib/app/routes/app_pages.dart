import 'package:get/get.dart';
import 'package:to_do_list/app/routes/app_routes.dart';
import 'package:to_do_list/app/pages/home_page.dart';
import 'package:to_do_list/app/pages/add_task_page.dart';
import 'package:to_do_list/app/pages/task_detail_page.dart';
import 'package:to_do_list/app/pages/calendar_view_page.dart';
import 'package:to_do_list/app/bindings/task_binding.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: TaskBinding(),
    ),
    GetPage(
      name: AppRoutes.addTask,
      page: () => const AddTaskPage(),
      binding: TaskBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.taskDetail,
      page: () => TaskDetailPage(task: Get.arguments),
      binding: TaskBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.calendar,
      page: () => const CalendarViewPage(),
      binding: TaskBinding(),
      transition: Transition.downToUp,
    ),
  ];
}
