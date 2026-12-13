import 'package:flutter/material.dart';

import '../../design.dart';
import '../../models/browser_tab.dart';
import '../../models/library_items.dart';
import '../../state/browser_controller.dart';
import '../navigation.dart';
import '../pages/reader_page.dart';
import 'glass_panel.dart';

class _Shortcut {
  const _Shortcut(this.label, this.url, this.color, this.icon);

  final String label;
  final String url;
  final Color color;
  final IconData icon;
}

const List<_Shortcut> _shortcuts = [
  _Shortcut('Яндекс', 'https://ya.ru', Color(0xFFE5312B), Icons.travel_explore),
  _Shortcut('ВКонтакте', 'https://vk.com', Color(0xFF2A7BFF), Icons.people_alt_rounded),
  _Shortcut('RuTube', 'https://rutube.ru', Color(0xFF3B3B4D), Icons.play_circle_fill_rounded),
  _Shortcut('Ozon', 'https://www.ozon.ru', Color(0xFF3A6BFF), Icons.shopping_bag_rounded),
  _Shortcut('Wildberries', 'https://www.wildberries.ru', Color(0xFFCB11AB), Icons.local_mall_rounded),
  _Shortcut('Avito', 'https://www.avito.ru', Color(0xFF22AAFF), Icons.sell_rounded),
  _Shortcut('Госуслуги', 'https://www.gosuslugi.ru', Color(0xFF4A6BFF), Icons.account_balance_rounded),
  _Shortcut('Кинопоиск', 'https://www.kinopoisk.ru', Color(0xFFFF7A2F), Icons.movie_rounded),
  _Shortcut('Погода', 'https://yandex.ru/pogoda', Color(0xFF5B9BFF), Icons.wb_sunny_rounded),
  _Shortcut('Перевод', 'https://translate.yandex.ru', Color(0xFF9B7BFF), Icons.translate_rounded),
];

class StartPage extends StatefulWidget {
  const StartPage({
    super.key,
    required this.controller,
    required this.tab,
    this.onOpenMenu,
  });

  final BrowserController controller;
  final BrowserTab tab;
  final VoidCallback? onOpenMenu;

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  final TextEditingController _search = TextEditingController();
  final FocusNode _focus = FocusNode();

  @override
  void dispose() {
    _search.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _submit(String value) async {
    if (value.trim().isEmpty) return;
    _search.clear();
    _focus.unfocus();
    await widget.controller.navigate(value, tab: widget.tab);
  }

  @override
  Widget build(BuildContext context) {
    final settings = widget.controller.settings;
    final scheme = Theme.of(context).colorScheme;
    final isCompact = MediaQuery.sizeOf(context).width < 700;
    final bookmarks = widget.controller.bookmarks.take(8).toList();
    final recent = widget.controller.history.take(4).toList();
    final muted = ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.65);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 16 : 36,
        vertical: isCompact ? 20 : 34,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.tab.isPrivate)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: GlassPanel(
                    opacity: 0.26,
                    radius: 20,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Icon(Icons.visibility_off_rounded, size: 20, color: scheme.primary),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'Приватная вкладка: история не сохраняется',
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (widget.controller.reading.isNotEmpty) ...[
                const SizedBox(height: 16),
                GlassPanel(
                  opacity: settings.glassOpacity,
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                  child: Column(
                    children: [
                      ListTile(
                        dense: true,
                        leading: const Icon(Icons.auto_stories_rounded, size: 20),
                        title: const Text(
                          'Продолжить чтение',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                        ),
                        trailing: TextButton(
                          onPressed: () => openLibrary(context, widget.controller),
                          child: const Text('Все'),
                        ),
                      ),
                      ...widget.controller.reading.take(3).map(
                            (ReadingItem item) => ListTile(
                              dense: true,
                              leading: Icon(
                                item.read
                                    ? Icons.check_circle_outline_rounded
                                    : Icons.menu_book_rounded,
                                size: 20,
                                color: muted,
                              ),
                              title: Text(
                                item.title.isEmpty ? item.url : item.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13.5),
                              ),
                              subtitle: Text(
                                '${item.minutes} мин чтения',
                                style: TextStyle(fontSize: 11, color: muted),
                              ),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => ReaderPage(
                                    controller: widget.controller,
                                    item: item,
                                  ),
                                ),
                              ),
                            ),
                          ),
                    ],
                  ),
                ),
              ],
              if (widget.controller.collections.isNotEmpty ||
                  widget.controller.notes.isNotEmpty) ...[
                const SizedBox(height: 16),
                GlassPanel(
                  opacity: settings.glassOpacity,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.folder_special_rounded, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Мои подборки',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: ShubkaDesign.onGlass(
                                  Theme.of(context).brightness,
                                  alpha: 0.9,
                                ),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => openLibrary(context, widget.controller),
                            child: const Text('Открыть'),
                          ),
                        ],
                      ),
                      if (widget.controller.collections.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: widget.controller.collections
                              .take(4)
                              .map(
                                (LinkCollection collection) => ActionChip(
                                  avatar: const Icon(Icons.folder_rounded, size: 16),
                                  label: Text(
                                    '${collection.name} · ${collection.links.length}',
                                    style: const TextStyle(fontSize: 12.5),
                                  ),
                                  onPressed: () =>
                                      openLibrary(context, widget.controller),
                                ),
                              )
                              .toList(),
                        ),
                      if (widget.controller.notes.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        ...widget.controller.sortedNotes.take(2).map(
                              (Note note) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: Icon(
                                  note.pinned ? Icons.push_pin_rounded : Icons.sticky_note_2_outlined,
                                  size: 18,
                                  color: muted,
                                ),
                                title: Text(
                                  note.title.isEmpty ? 'Без названия' : note.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13),
                                ),
                                subtitle: note.body.isEmpty
                                    ? null
                                    : Text(
                                        note.body,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 11, color: muted),
                                      ),
                                onTap: () => openLibrary(context, widget.controller),
                              ),
                            ),
                      ],
                    ],
                  ),
                ),
              ],
              GlassPanel(
                opacity: settings.glassOpacity + 0.04,
                radius: ShubkaDesign.rXl,
                padding: EdgeInsets.all(isCompact ? 20 : 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            gradient: ShubkaDesign.buttonGradient,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: ShubkaDesign.glow(const Color(0xFFA62AFF)),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(
                            'assets/icon/app_icon.png',
                            width: 54,
                            height: 54,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Главная',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              Text(
                                'Библиотека, заметки и подборки',
                                style: TextStyle(fontSize: 12.5, color: muted),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Библиотека',
                          onPressed: () => openLibrary(context, widget.controller),
                          icon: const Icon(Icons.local_library_rounded),
                        ),
                        IconButton(
                          tooltip: 'Загрузки',
                          onPressed: () => openDownloads(context, widget.controller),
                          icon: const Icon(Icons.download_rounded),
                        ),
                        if (widget.onOpenMenu != null)
                          IconButton(
                            tooltip: 'Меню',
                            onPressed: widget.onOpenMenu,
                            icon: const Icon(Icons.more_vert_rounded),
                          ),
                      ],
                    ),
                    SizedBox(height: isCompact ? 20 : 26),
                    TextField(
                      controller: _search,
                      focusNode: _focus,
                      textInputAction: TextInputAction.go,
                      onSubmitted: _submit,
                      style: TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                        hintText: 'Поиск или адрес сайта',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: IconButton(
                          tooltip: 'Открыть',
                          icon: const Icon(Icons.arrow_forward_rounded),
                          onPressed: () => _submit(_search.text),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (settings.startPageShortcuts) ...[
                const SizedBox(height: 16),
                GlassPanel(
                  opacity: settings.glassOpacity,
                  padding: const EdgeInsets.fromLTRB(14, 16, 14, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 6, bottom: 8),
                        child: Text(
                          'Быстрый доступ',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.85),
                          ),
                        ),
                      ),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isCompact ? 4 : 5,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 6,
                          childAspectRatio: 0.92,
                        ),
                        itemCount: _shortcuts.length,
                        itemBuilder: (context, index) {
                          final item = _shortcuts[index];
                          return InkWell(
                            borderRadius: ShubkaDesign.brMd,
                            onTap: () =>
                                widget.controller.navigate(item.url, tab: widget.tab),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.10),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.10),
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(item.icon, color: item.color, size: 24),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 11, color: muted),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
              if (settings.startPageBookmarks && bookmarks.isNotEmpty) ...[
                const SizedBox(height: 16),
                GlassPanel(
                  opacity: settings.glassOpacity,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 18, color: Color(0xFFF5C451)),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Закладки',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                            ),
                          ),
                          TextButton(
                            onPressed: () => openBookmarks(context, widget.controller),
                            child: const Text('Все'),
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: bookmarks
                            .map((Bookmark item) => ActionChip(
                                  backgroundColor:
                                      ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.10),
                                  side: BorderSide(
                                    color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.12),
                                  ),
                                  avatar: Icon(Icons.public_rounded,
                                      size: 16, color: scheme.primary),
                                  label: ConstrainedBox(
                                    constraints: const BoxConstraints(maxWidth: 190),
                                    child: Text(
                                      item.title.isEmpty ? item.url : item.title,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(fontSize: 12.5),
                                    ),
                                  ),
                                  onPressed: () => widget.controller
                                      .navigate(item.url, tab: widget.tab),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ],
              if (settings.startPageRecent && recent.isNotEmpty) ...[
                const SizedBox(height: 16),
                GlassPanel(
                  opacity: settings.glassOpacity,
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                  child: Column(
                    children: [
                      ListTile(
                        dense: true,
                        title: const Text(
                          'Недавно открытые',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                        ),
                        trailing: TextButton(
                          onPressed: () => openHistory(context, widget.controller),
                          child: const Text('История'),
                        ),
                      ),
                      ...recent.map(
                        (HistoryEntry item) => ListTile(
                          dense: true,
                          leading: Icon(Icons.history_rounded,
                              color: ShubkaDesign.onGlass(Theme.of(context).brightness, alpha: 0.5)),
                          title: Text(
                            item.title.isEmpty ? item.url : item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 13.5),
                          ),
                          subtitle: Text(
                            item.url,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 11, color: muted),
                          ),
                          onTap: () =>
                              widget.controller.navigate(item.url, tab: widget.tab),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
