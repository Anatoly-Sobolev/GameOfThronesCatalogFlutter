import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/character/presentation/view/character_list_screen.dart';

bool isWideCatalog(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= 840;

void openCatalogRoute(BuildContext context, String location) {
  if (isWideCatalog(context)) {
    context.go(location);
  } else {
    context.push(location);
  }
}

class AdaptiveCatalog extends StatelessWidget {
  const AdaptiveCatalog({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!isWideCatalog(context)) return child;
    return Row(
      children: [
        SizedBox(
          width: (MediaQuery.sizeOf(context).width * 0.44).clamp(360, 490),
          child: const CharacterListScreen(),
        ),
        const VerticalDivider(width: 1),
        Expanded(child: ScaffoldMessenger(child: child)),
      ],
    );
  }
}
