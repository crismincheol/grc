import 'package:flutter/material.dart';
import 'package:grc/functions/functions.dart';
import 'package:grc/global.dart';
import 'package:grc/models/menu.dart';

class MenuGridView extends StatefulWidget {
  const MenuGridView(
      {super.key, required this.label, required this.itemOption, this.isAdmin, this.mainAxisExtent, this.physics});
  final List<Menu> itemOption;
  final String label;
  final bool? isAdmin;
  final double? mainAxisExtent;
  final ScrollPhysics? physics;
  @override
  State<MenuGridView> createState() => _MenuGridViewState();
}

class _MenuGridViewState extends State<MenuGridView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.isAdmin == true) ...[
          spaceSm,
          Text(
            widget.label,
            style: Theme.of(context).textTheme.labelSmall!.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                  fontWeight: FontWeight.w400,
                  fontSize: fsMd,
                ),
          ),
          spaceXs,
          const Divider(
            indent: 0,
            endIndent: 0,
          ),
          spaceMd,
        ],
        GridView.builder(
          physics: widget.physics ?? const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisExtent: widget.mainAxisExtent,
            crossAxisCount: 5,
          ),
          itemCount: widget.itemOption.length,
          itemBuilder: (context, index) {
            return tile(
              context,
              widget.itemOption[index].icon,
              widget.itemOption[index].label,
              widget.itemOption[index].onTap,
              widget.itemOption[index].key,
            );
          },
        ),
      ],
    );
  }
}
