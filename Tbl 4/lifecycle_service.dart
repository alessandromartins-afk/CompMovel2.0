import 'package:flutter/widgets.dart';
class LifecycleService with WidgetsBindingObserver {
  final void Function(AppLifecycleState) onChange;
  LifecycleService(this.onChange);
  void start() => WidgetsBinding.instance.addObserver(this);
  void stop() => WidgetsBinding.instance.removeObserver(this);
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => onChange(state);
}
