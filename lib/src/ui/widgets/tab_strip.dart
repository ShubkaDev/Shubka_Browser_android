import 'package:flutter/material.dart';

import '../../design.dart';
import '../../state/browser_controller.dart';
import 'address_bar.dart';

class TabStrip extends StatelessWidget {
  const TabStrip({super.key, required this.controller});

  final BrowserController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final settings = controller.settings;
    final tabs = controller.tabs;
    final duration = settings.animationsEnabled
        ? const Duration(milliseconds: 160)
        : Duration.zero;

    return SizedBox(
      height: 36,
      child: Row(
        children: [
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, index) {
                final tab = tabs[index];
                final isActive = index == controller.activeIndex;
                return InkWell(
                  onTap: () => controller.selectTab(index),
                  borderRadius: ShubkaDesign.brSm,
                  child: AnimatedContainer(
                    duration: duration,
                    constraints: const BoxConstraints(minWidth: 120, maxWidth: 230),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: isActive
                          ? ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.16)
                          : ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.05),
                      borderRadius: ShubkaDesign.brSm,
                      border: Border.all(
                        color: isActive
                            ? scheme.primary.withValues(alpha: 0.7)
                            : ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.08),
                      ),
                    ),
                    child: Row(
                      children: [
                        if (tab.isPrivate)
                          Icon(Icons.visibility_off_rounded,
                              size: 14, color: scheme.primary)
                        else if (tab.faviconUrl != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: Image.network(
                              tab.faviconUrl!,
                              width: 15,
                              height: 15,
                              errorBuilder: (_, __, ___) => Icon(
                                Icons.public_rounded,
                                size: 14,
                                color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.5),
                              ),
                            ),
                          )
                        else
                          Icon(Icons.public_rounded,
                              size: 14, color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.5)),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            tabLabel(tab),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: ShubkaDesign.onGlass(Theme.of(context).brightness).withValues(alpha: isActive ? 1 : 0.65),
                              fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                            ),
                          ),
                        ),
                        const SizedBox(width: 2),
                        InkWell(
                          onTap: () => controller.closeTab(index),
                          borderRadius: BorderRadius.circular(20),
                          child: Padding(
                            padding: const EdgeInsets.all(3),
                            child: Icon(
                              Icons.close_rounded,
                              size: 14,
                              color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.55),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            tooltip: 'Новая вкладка (Ctrl+T)',
            visualDensity: VisualDensity.compact,
            onPressed: () => controller.newTab(),
            color: ShubkaDesign.onGlass(Theme.of(context).brightness),
            icon: const Icon(Icons.add_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}
