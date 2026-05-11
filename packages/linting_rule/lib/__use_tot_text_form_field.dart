part of 'my_lints.dart';

/// A lint rule that flags Flutter text field widgets and enforces
/// `TotTextFormField`.
class _UseTotTextFormFieldRule extends DartLintRule {
  _UseTotTextFormFieldRule()
    : super(
        code: LintCode(
          name: 'use_tot_text_form_field',
          problemMessage:
              'Use TotTextFormField from tot_design instead of Flutter text fields.',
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
      if (!_isForbiddenTextFieldUsage(node)) return;

      reporter.atNode(node, code);
    });
  }
}

bool _isForbiddenTextFieldUsage(InstanceCreationExpression node) {
  final typeName = node.constructorName.type.toString();

  return typeName == 'TextField' ||
      typeName == 'TextFormField' ||
      typeName == 'CupertinoTextField';
}
