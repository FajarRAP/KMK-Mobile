import 'package:flutter/material.dart';

import '../../../common/widgets/footer_widget.dart';

class SliverFooter extends StatelessWidget {
  const SliverFooter({
    super.key,
    this.text = '-',
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: FooterWidget(text: text),
      ),
    );
  }
}
