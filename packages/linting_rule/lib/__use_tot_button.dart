part of 'my_lints.dart';

/// A lint rule that flags Flutter button widgets and enforces `TotButton`.
class _UseTotButtonRule extends DartLintRule {
  _UseTotButtonRule()
    : super(
        code: LintCode(
          name: 'use_tot_button',
          problemMessage:
              'Use TotButton from tot_design instead of Flutter button widgets.',
          errorSeverity: DiagnosticSeverity.ERROR,
        ),
      );

  @override
  void run(
    CustomLintResolver resolver,
    DiagnosticReporter reporter,
    CustomLintContext context,
  ) {
    context.registry.addInstanceCreationExpression((node) {
      if (!_isForbiddenButtonUsage(node)) return;

      reporter.atNode(node, code);
    });
  }
}

bool _isForbiddenButtonUsage(InstanceCreationExpression node) {
  final typeName = node.constructorName.type.toString();

  const forbiddenButtons = {
    'ElevatedButton',
    'FilledButton',
    'MaterialButton',
    'OutlinedButton',
  };

  return forbiddenButtons.contains(typeName);
}
