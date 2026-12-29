import 'package:flutter/material.dart';
import 'karlink_widgets.dart';

class KarlinkPage extends StatelessWidget {
  const KarlinkPage({
    super.key,
    required this.child,
    this.maxWidth = 540,
    this.padding = const EdgeInsets.all(24),
    this.scrollable = true,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsets padding;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KarlinkBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints viewport) {
              final double width =
                  viewport.maxWidth > maxWidth ? maxWidth : viewport.maxWidth;

              Widget content = SizedBox(
                width: width,
                child: Padding(
                  padding: padding,
                  child: child,
                ),
              );

              if (scrollable) {
                content = SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: viewport.maxHeight,
                    ),
                    child: content,
                  ),
                );
              } else {
                content = SizedBox(
                  width: width,
                  height: viewport.maxHeight,
                  child: Padding(
                    padding: padding,
                    child: child,
                  ),
                );
              }

              return Center(child: content);
            },
          ),
        ),
      ),
    );
  }
}

class KarlinkBackHeader extends StatelessWidget {
  const KarlinkBackHeader({
    super.key,
    this.compact = true,
  });

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        Expanded(
          child: Center(
            child: KarlinkLogo(compact: compact),
          ),
        ),
        const SizedBox(width: 48),
      ],
    );
  }
}
