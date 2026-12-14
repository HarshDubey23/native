// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:hooks/hooks.dart';
import 'package:meta/meta.dart';

/// The doctor validation results produced by a single package's
/// `hook/doctor.dart`.
@experimental
final class PackageDoctorResult {
  /// The name of the package whose `hook/doctor.dart` was run.
  final String packageName;

  /// The validation results produced by this package's doctor hook.
  final List<DoctorValidationResult> validations;

  /// The wall-clock duration of running this package's doctor hook (including
  /// compilation, if needed).
  final Duration duration;

  /// Shortest dependency path from a workspace root package to [packageName],
  /// preferring regular `dependencies` over `dev_dependencies`.
  ///
  /// Starts with a workspace root and ends with [packageName] (so
  /// `[packageName]` when [packageName] itself is a workspace root), or empty
  /// when `package_graph.json` does not record workspace roots.
  final List<String> dependencyPath;

  /// Whether [packageName] is reachable only via a workspace root's
  /// `dev_dependencies`.
  final bool isDevDependency;

  /// Sorted names of all workspace root packages that can reach [packageName].
  final List<String> retainingRoots;

  /// Creates a [PackageDoctorResult].
  PackageDoctorResult({
    required this.packageName,
    required this.validations,
    required this.duration,
    this.dependencyPath = const [],
    this.isDevDependency = false,
    this.retainingRoots = const [],
  });
}

/// The result of executing the doctor hooks from packages in the dependency
/// graph.
@experimental
final class DoctorResult {
  /// The doctor results produced by each package.
  final List<PackageDoctorResult> packageResults;

  /// All validation results produced by the doctor hooks.
  List<DoctorValidationResult> get validations => [
    for (final result in packageResults) ...result.validations,
  ];

  /// Creates a [DoctorResult].
  DoctorResult({List<PackageDoctorResult>? packageResults})
    : packageResults = packageResults ?? const [];
}
