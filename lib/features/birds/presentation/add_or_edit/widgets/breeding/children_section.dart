import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/widgets/section_card.dart';
import 'package:birdbreeder/features/ressourcen_center/widgets/resource_bird_row.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/icons.dart';

class ChildrenSection extends StatelessWidget {
  const ChildrenSection(this.bird, {super.key});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      collapsible: true,
      icon: AppIcons.birdSectionChildren,
      title:
          '${context.tr.bird.sections.children.title} (${bird.childrenResolved.length})',
      subtitle: context.tr.bird.sections.children.sub_title,
      children: [
        for (final (index, child) in bird.childrenResolved.indexed)
          ResourceBirdRow(
            bird: child,
            last: index == bird.childrenResolved.length - 1,
            trailing: Text(
              child.hatchedAt?.toDateFormat(context) ?? '',
              style: context.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}
