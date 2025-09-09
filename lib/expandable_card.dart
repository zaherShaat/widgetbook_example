// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'expandable_card.dart';

class ExpandableFaqCard extends StatefulWidget {
  // final ExpansionTileController controller;

  const ExpandableFaqCard({
    super.key,
    required this.label,
    required this.children,
    // required this.controller,
    this.expandedColor,
  });
  final String label;
  final List<Widget> children;
  final Color? expandedColor;

  @override
  State<ExpandableFaqCard> createState() => _ExpandableFaqCardState();
}

class _ExpandableFaqCardState extends State<ExpandableFaqCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final thisTheme = Theme.of(context);
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              _expanded = !_expanded;
            });
          },
          child: Container(
            height: 52,
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              color: _expanded ? Colors.blueGrey : Colors.white,
            ),
            child: Row(
              children: [
                Text(
                  widget.label,
                  style: thisTheme.textTheme.displayMedium!.copyWith(
                    color: _expanded ? Colors.white : Colors.black,
                  ),
                ),
                const Spacer(),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_down
                      : Icons.keyboard_arrow_right,
                  color: _expanded ? Colors.white : Colors.black,
                ),
              ],
            ),
          ),
        ),
        for (Widget child in widget.children)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.symmetric(
              horizontal: 8,
              vertical: _expanded ? 15 : 0,
            ),
            child: Visibility(visible: _expanded, child: child),
          ),
      ],
    );
  }
}
