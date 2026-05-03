part of 'my_lints.dart';

/// A lint rule that flags direct calls to the `dart:core` `print` function.
///
/// The rule reports an error diagnostic (severity [DiagnosticSeverity.ERROR])
/// under the code name `custom_avoid_print`, and exposes a quick-fix via
/// [_ReplaceWithLogFix] that rewrites the call to use `dart:developer`'s
/// `log` function.
class _AvoidPrintRule extends DartLintRule {
  /// Creates the rule and wires up its diagnostic [LintCode].
  _AvoidPrintRule()
    : super(
        code: LintCode(
          name: "custom_avoid_print",
          problemMessage: "Just don't do it.",
          errorSeverity: DiagnosticSeverity.ERROR,
        ),
      );

  /// Walks the AST of each analyzed Dart file and reports every `print(...)`
  /// call that resolves to the top-level `print` from `dart:core`.
  ///
  /// Method invocations whose name happens to be `print` but that resolve to
  /// a user-defined function are intentionally ignored.
  @override
  void run(
    CustomLintResolver resolver,
    DiagnosticReporter reporter,
    CustomLintContext context,
  ) {
    context.registry.addMethodInvocation((node) {
      if (node.methodName.name != 'print') return;

      final element = node.methodName.element;
      if (!(element?.library?.isDartCore ?? false)) return;

      reporter.atNode(node, code);
    });
  }

  /// Quick-fixes offered by the IDE for each reported diagnostic.
  @override
  List<Fix> getFixes() => [_ReplaceWithLogFix()];
}

/// A quick-fix that replaces `print(...)` with `log(...)` from
/// `dart:developer`, adding the required import if it is missing.
///
/// Registered with a high [priority] so it surfaces above the built-in
/// `avoid_print` fixes shipped with the Dart SDK / `flutter_lints`.
class _ReplaceWithLogFix extends DartFix {
  /// Computes and emits the edit that implements the fix.
  ///
  /// [analysisError] is the diagnostic being fixed; [others] are any
  /// additional diagnostics reported at the same location (unused here).
  /// The fix is only offered for nodes whose source range intersects
  /// the diagnostic's range.
  @override
  void run(
    CustomLintResolver resolver,
    ChangeReporter reporter,
    CustomLintContext context,
    Diagnostic analysisError,
    List<Diagnostic> others,
  ) {
    context.registry.addMethodInvocation((node) {
      if (!analysisError.sourceRange.intersects(node.sourceRange)) return;

      final changeBuilder = reporter.createChangeBuilder(
        message: 'Replace with log',
        priority: 100,
      );
      changeBuilder.addDartFileEdit((builder) {
        builder.importLibrary(Uri.parse('dart:developer'));
        builder.addSimpleReplacement(node.methodName.sourceRange, 'log');
      });
    });
  }
}
