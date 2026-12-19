import 'package:flutter/material.dart';

import '../layout/adaptive_catalog.dart';
import 'language_toggle_button.dart';
import 'theme_toggle_button.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.title,
    required this.body,
    this.showBackButton = false,
    this.actions = const [],
    super.key,
  });

  final String title;
  final Widget body;
  final bool showBackButton;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: showBackButton,
        title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
        actions: [
          ...actions,
          if (!showBackButton || !isWideCatalog(context)) ...const [
            LanguageToggleButton(),
            ThemeToggleButton(),
          ],
        ],
      ),
      body: SafeArea(child: body),
    );
  }
}
