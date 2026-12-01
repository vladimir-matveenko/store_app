import 'package:material_ui/material_ui.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.onTap,
    this.tabBar,
    this.useScroll = false,
  });

  final List<Widget> tabs;
  final ValueChanged<int> onTap;
  final Widget Function(Widget child)? tabBar;
  final bool useScroll;

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4.0,
      children: [
        for (int i = 0; i < tabs.length; i++)
          useScroll
              ? GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(i),
                  child: tabs[i],
                )
              : Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onTap(i),
                    child: tabs[i],
                  ),
                ),
      ],
    );

    final child = useScroll
        ? SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const ClampingScrollPhysics(),
            child: content,
          )
        : content;

    return tabBar?.call(child) ?? child;
  }
}
