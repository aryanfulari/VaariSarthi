import 'package:flutter/widgets.dart';
import '../repositories/lost_found_repository.dart';

class LostFoundScope extends InheritedNotifier<LostFoundRepository> {
  const LostFoundScope({
    super.key,
    required LostFoundRepository repository,
    required super.child,
  }) : super(notifier: repository);

  static LostFoundRepository of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LostFoundScope>();
    assert(scope != null, 'No LostFoundScope found in context');
    return scope!.notifier!;
  }

  static LostFoundRepository? maybeOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LostFoundScope>();
    return scope?.notifier;
  }
}
