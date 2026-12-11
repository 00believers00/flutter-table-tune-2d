## [0.1.0] - Update 2026-12-11
- **BREAKING**: Migrated from `package:flutter/material.dart` to `package:material_ui/material_ui.dart`, which is deprecated as of Flutter 3.50 (after v3.47.0-0.0.pre). Adds a dependency on `material_ui: ^1.13.0`.
- Raises the minimum SDK to Dart `>=3.13.0` (Flutter >=3.47.0), as required by `material_ui`.
- Apps that still import `package:flutter/material.dart` cannot use this version: the two libraries define distinct classes, so theme, localization and `Material`/`Scaffold` ancestor lookups fail. Migrate the app, or stay on 0.0.14. See https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui (section "Using migrated dependencies in an unmigrated app").

## [0.0.14] - Update 2026-05-23
- Add `settingTextCancel` and `settingTextSave` parameters to `TuningTable2dView` for customizing the cancel and save button widgets in the settings panel.

## ## [0.0.13] - Update 2026-04-10
- Fix Edited TuningTable2dView to add a variable for inverting colors in the table. 
## [0.0.12] - Update 2026-02-15
- Fix bug in SettingLabel mode: when a label is selected and then exiting from SettingLabel mode, the selected label remains active
- Fix bug in SettingLabel mode: when selecting 1 label, the min max values of the Axis do not update
## [0.0.11] - Update 2024-08-28
- Fixed incorrect pointer vertical and horizontal calculator position when length is less than 2
## [0.0.10] - Update 2024-08-28
- Fixed speed pointer vertical and horizontal to loop 10 ms and mul 0.1
## [0.0.9] - Update 2024-08-28
- Update speed pointer vertical and horizontal
## [0.0.8] - Update 2024-08-27
- Fixed incorrect display of vertical sorting type DES of display pointer value 100.
## [0.0.7] - Update 2024-08-27
- Fixed incorrect display of vertical sorting type DES of display pointer data over min-max.
## [0.0.6] - Update 2024-06-22
- Fixed incorrect display of vertical sorting type DES of display pointer data.
## [0.0.5] - Update 2024-05-10
- Fixed setup Horizontal Labels wrong.
## [0.0.4] - Update 2024-04-20
- Adjust label colors to align with table value range.
## [0.0.2] - Update 2023-12-16
- Update Flutter 3.16.4
- Add preview table.
- Add pointer triangle.
- Fixed set setting bypass to set from function only.
- Update current min max.

## [0.0.1+dev] - Update 2023-08-29
- init project.