/// Public entry point of the `my_lints` package.
///
/// Declares the single [createPlugin] function that the `custom_lint` runner
/// discovers, and aggregates every lint rule and assist shipped by this
/// package into one plugin.
library;

import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/diagnostic/diagnostic.dart' show Diagnostic;
import 'package:analyzer/error/error.dart' show DiagnosticSeverity;
import 'package:analyzer/error/listener.dart';
import 'package:custom_lint_builder/custom_lint_builder.dart';

part '__avoid_print_rule.dart';
part '__use_tot_button.dart';
part '__use_tot_text_form_field.dart';

/// Entry point discovered by `custom_lint` at analysis time.
///
/// The runner calls this top-level function to obtain the plugin instance
/// that registers every rule and assist in this package.
PluginBase createPlugin() => _MyLintsPlugin();

/// The aggregate plugin that bundles every lint rule and assist exposed
/// by this package. Add new rules to [getLintRules] and new assists to
/// [getAssists] as the package grows.
class _MyLintsPlugin extends PluginBase {
  /// Returns the full set of lint rules contributed by this package.
  ///
  /// [configs] carries the user's `custom_lint` configuration from
  /// `analysis_options.yaml`, which can be used to enable or tune rules.
  @override
  List<LintRule> getLintRules(CustomLintConfigs configs) => [_AvoidPrintRule(),    _UseTotButtonRule(),
    _UseTotTextFormFieldRule(),];
}
