// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'expandable_card.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

class ExpandableFaqCard extends StatefulWidget {
  // final ExpansionTileController controller;

  const ExpandableFaqCard({
    super.key,
    required this.label,
    required this.description,
    // required this.controller,
    this.expandedColor,
  });
  final String label;
  final String description;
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
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 0),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              color: _expanded ? Colors.blueGrey : Colors.white,
            ),
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Text(
                  widget.label,
                  style: thisTheme.textTheme.displayMedium!.copyWith(
                    color: _expanded ? Colors.white : Colors.black,
                    fontSize: 16,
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

        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: _expanded ? 8 : 0,
          ),
          child: Visibility(
            visible: _expanded,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

@UseCase(name: 'expandaple faq card', type: ExpandableFaqCard)
Widget buildFaqCardUsecase(BuildContext context) {
  return Center(
    child: ExpandableFaqCard(
      label: context.knobs.string(label: "label-default"),
      description: context.knobs.string(
        label: "Lorem Ipsum ",
        initialValue:
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
        maxLines: context.knobs.int.input(label: "Max-lines", initialValue: 3),
      ),
    ),
  );
}
