import 'package:flutter/material.dart' show BuildContext;
import 'package:locus_school/l10n/app_localizations.dart'
    show AppLocalizations;

extension Localization on BuildContext {
  AppLocalizations get localeString => AppLocalizations.of(this)!;
}
