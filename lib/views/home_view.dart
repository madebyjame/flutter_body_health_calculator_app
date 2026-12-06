import 'package:material_ui/material_ui.dart';

class BodyHealthApp extends StatelessWidget {
  const BodyHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Body Health Calculator',
      theme: ThemeData(),
      home: const Scaffold(body: SizedBox.shrink()),
    );
  }
}
