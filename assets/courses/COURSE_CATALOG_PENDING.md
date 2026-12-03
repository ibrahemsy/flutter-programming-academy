# Pending curriculum restoration

## Current branch status

The course index intentionally contains only the 28 curriculum JSON files currently present in this branch. This prevents the application and its automated tests from failing while trying to load missing assets.

## Original curricula still required

The following 40 indexed curricula were referenced by the previous catalogue but their source JSON files are not present in this branch:

- `bash.json`
- `c_lang.json`
- `c_libs.json`
- `computer_basics.json`
- `cpp_libs.json`
- `dart_libs.json`
- `data_entry.json`
- `digital_literacy.json`
- `django.json`
- `email_professional.json`
- `go_libs.json`
- `html_css.json`
- `internet_skills.json`
- `java_libs.json`
- `js_libs.json`
- `kotlin_libs.json`
- `nodejs.json`
- `office_excel.json`
- `office_powerpoint.json`
- `office_word.json`
- `pc_maintenance.json`
- `php_libs.json`
- `r_lang.json`
- `r_libs.json`
- `react.json`
- `react_native.json`
- `ruby.json`
- `ruby_libs.json`
- `rust.json`
- `rust_libs.json`
- `scala.json`
- `scala_libs.json`
- `solidity.json`
- `solidity_libs.json`
- `spring.json`
- `swift.json`
- `swift_libs.json`
- `typescript_libs.json`
- `typing_skills.json`
- `vue.json`

These are **not** replaced with empty files, sample-only curricula, or invented lessons. Restore them only from the original curriculum archive or verified source files.

## Restore procedure

1. Supply `SPA_Programming_CURRICULUM_COMPLETE.zip` or the original missing JSON files.
2. Verify archive integrity and each curriculum's schema, lesson counts, quiz data, and unique identifiers.
3. Add the restored files to `assets/courses/`.
4. Add each verified filename back to `assets/courses/index.json`.
5. Run Flutter analysis, curriculum tests, and Android release build.

## Current verified scope

- 24 existing programming and digital-skills curricula.
- 4 additional curricula: Accounting 1, Accounting 2, Cost Accounting, and Al-Ameen.
- 28 indexed curriculum files total.
