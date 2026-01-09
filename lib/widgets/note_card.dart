import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../providers/notes_provider.dart';

Widget noteCard(
  BuildContext context,
  UserDataProvider provider,
  List<Map<String, dynamic>> list,
  int index,
) {
  final theme = Theme.of(context);
  final data = list[index];

  return InkWell(
    borderRadius: BorderRadius.circular(16),
    onTap: () {
      final noteId = data['id'];
      provider.openDetailsById(context, noteId);
    },
    onLongPress: () {
      provider.setSelectedIndex(index);
    },
    child: Card(
      elevation: provider.selectedIndexForColor == index ? 4 : 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              data['userTitle'] ?? '',
              style: theme.textTheme.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              data['userContent'] ?? '',
              style: theme.textTheme.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.bottomRight,
              child: Text(
                data['createdAt'] ?? '',
                style: theme.textTheme.labelSmall,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
