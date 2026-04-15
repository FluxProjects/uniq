import '../../../../utils/basic_screen_imports.dart';
import '../../../../utils/responsive_layout.dart';
import '../schedule_book/schedule_book_screen_mobile.dart';

class ScheduleBookScreen extends StatelessWidget {
  const ScheduleBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobileScaffold: ScheduleBookScreenMobile());
  }
}
