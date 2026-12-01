import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/models/home_response.dart';
import '../../core/models/monthly_store_export.dart';
import '../../core/providers/admin_provider.dart';
import '../../core/services/api_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class MonthlyExportsScreen extends StatefulWidget {
  final int? initialRestaurantId;
  final bool showBackButton;

  const MonthlyExportsScreen({
    super.key,
    this.initialRestaurantId,
    this.showBackButton = true,
  });

  @override
  State<MonthlyExportsScreen> createState() => _MonthlyExportsScreenState();
}

class _MonthlyExportsScreenState extends State<MonthlyExportsScreen> {
  List<MonthlyStoreExport> _exports = const [];
  List<HomeRestaurant> _stores = const [];
  bool _loading = false;
  bool _generating = false;
  String? _error;
  int? _selectedRestaurantId;
  int? _selectedYear;
  int? _selectedMonth;
  String? _selectedStoreType;
  int _page = 1;
  int _totalCount = 0;
  bool _hasNext = false;
  bool _hasPrevious = false;

  @override
  void initState() {
    super.initState();
    _selectedRestaurantId = widget.initialRestaurantId;
    Future.microtask(() {
      _loadStores();
      _load();
    });
  }

  String _formatError(Object e) => e is ApiException ? e.message : e.toString();

  int _asSummaryInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  Future<void> _loadStores() async {
    try {
      final admin = context.read<AdminProvider>();
      final cached = admin.managementRestaurants;
      if (cached.isNotEmpty) {
        if (!mounted) return;
        setState(() => _stores = cached);
        return;
      }

      final collected = <HomeRestaurant>[];
      final seen = <int>{};
      var page = 1;
      while (page <= 10) {
        final res = await admin.apiService.getAdminRestaurants(page: page);
        if (!mounted) return;
        for (final store in res.results) {
          if (seen.add(store.id)) {
            collected.add(store);
          }
        }
        if (res.next == null || res.results.isEmpty) break;
        page += 1;
      }
      if (!mounted) return;
      setState(() => _stores = collected);
    } catch (_) {
      // Optional store list failure should not block viewing exports.
    }
  }

  List<DropdownMenuItem<int?>> _storeDropdownItems(
    AppLocalizations l,
    int? selectedId,
  ) {
    final items = <DropdownMenuItem<int?>>[
      DropdownMenuItem<int?>(
        value: null,
        child: Text(l.allStores, overflow: TextOverflow.ellipsis),
      ),
      ..._stores.map(
        (store) => DropdownMenuItem<int?>(
          value: store.id,
          child: Text(
            '#${store.id} · ${store.name}',
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    ];
    if (selectedId != null && !_stores.any((store) => store.id == selectedId)) {
      items.add(
        DropdownMenuItem<int?>(
          value: selectedId,
          child: Text('#$selectedId', overflow: TextOverflow.ellipsis),
        ),
      );
    }
    return items;
  }

  Future<void> _load({int? page}) async {
    final targetPage = page ?? _page;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = context.read<AdminProvider>().apiService;
      final res = await api.getMonthlyStoreExportsPage(
        restaurantId: _selectedRestaurantId,
        year: _selectedYear,
        month: _selectedMonth,
        storeType: _selectedStoreType,
        page: targetPage,
      );
      if (!mounted) return;
      setState(() {
        _exports = res.results;
        _page = targetPage;
        _totalCount = res.count;
        _hasNext = res.hasNext;
        _hasPrevious = res.hasPrevious || targetPage > 1;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  bool _needsRefresh(MonthlyStoreExport export) {
    final url = export.downloadUrl;
    if (url == null || url.trim().isEmpty) return true;
    final expiresAt = export.downloadUrlExpiresAt;
    if (expiresAt == null) return false;
    return !expiresAt.toUtc().isAfter(
      DateTime.now().toUtc().add(const Duration(seconds: 30)),
    );
  }

  Future<void> _openPdf(MonthlyStoreExport export) async {
    final l = AppLocalizations.of(context);
    var target = export;
    if (_needsRefresh(target)) {
      try {
        final api = context.read<AdminProvider>().apiService;
        final refreshedPage = await api.getMonthlyStoreExportsPage(
          restaurantId: export.restaurantId,
          year: export.year,
          month: export.month,
          page: 1,
        );
        if (!mounted) return;
        for (final candidate in refreshedPage.results) {
          if (candidate.id == export.id) {
            target = candidate;
            setState(() {
              _exports = _exports
                  .map((e) => e.id == candidate.id ? candidate : e)
                  .toList(growable: false);
            });
            break;
          }
        }
      } catch (_) {
        // Fall through to launch check / snackbar below.
      }
    }

    final url = target.downloadUrl;
    if (url == null || url.trim().isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.failedToOpenPdf),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    final uri = Uri.tryParse(url);
    if (uri == null || !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.failedToOpenPdf),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _showGenerateDialog() async {
    final l = AppLocalizations.of(context);
    final now = DateTime.now();
    final prevMonth = DateTime(now.year, now.month - 1, 1);

    final options = await showDialog<_GenerateExportsOptions>(
      context: context,
      builder: (_) => _GenerateExportsDialog(
        initialYear: _selectedYear ?? prevMonth.year,
        initialMonth: _selectedMonth ?? prevMonth.month,
        initialRestaurantId: _selectedRestaurantId,
        stores: _stores,
        maxYear: now.year,
      ),
    );

    if (options == null || !mounted) return;

    setState(() => _generating = true);
    try {
      final api = context.read<AdminProvider>().apiService;
      final res = await api.generateMonthlyStoreExports(
        year: options.year,
        month: options.month,
        restaurantId: options.restaurantId,
        force: options.force,
      );
      if (!mounted) return;
      final summary = res.batchSummary;
      final summaryText = res.singleExport != null
          ? '${res.singleExport!.restaurantName} (${res.singleExport!.periodLabel})'
          : (summary != null
                ? l.exportsGeneratedCounts(
                    _asSummaryInt(summary['created']),
                    _asSummaryInt(summary['skipped']),
                    _asSummaryInt(summary['failed']),
                  )
                : l.monthlyExportsGeneratedSummary);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(summaryText),
          backgroundColor: AppColors.success,
        ),
      );
      await _load(page: 1);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.failed(_formatError(e))),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        leading: widget.showBackButton
            ? IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => context.pop(),
              )
            : null,
        title: Text(l.monthlyPdfExports),
        actions: [
          IconButton(
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh_rounded, size: 20),
            tooltip: l.refresh,
          ),
          const SizedBox(width: 4),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: FilledButton.icon(
              key: const Key('generate-monthly-export-button'),
              onPressed: _generating ? null : _showGenerateDialog,
              icon: _generating
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.picture_as_pdf_outlined, size: 18),
              label: Text(l.generate),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      child: DropdownButtonFormField<int?>(
                        key: const Key('exports-store-picker'),
                        isExpanded: true,
                        initialValue: _selectedRestaurantId,
                        decoration: InputDecoration(
                          labelText: l.selectStore,
                          isDense: true,
                          border: const OutlineInputBorder(),
                        ),
                        items: _storeDropdownItems(l, _selectedRestaurantId),
                        onChanged: (v) {
                          setState(() => _selectedRestaurantId = v);
                          _load(page: 1);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 130,
                      child: DropdownButtonFormField<int?>(
                        isExpanded: true,
                        initialValue: _selectedYear,
                        decoration: InputDecoration(
                          labelText: l.year,
                          isDense: true,
                          border: const OutlineInputBorder(),
                        ),
                        items: [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text(l.all),
                          ),
                          ...List.generate(5, (i) => now.year - i).map(
                            (y) => DropdownMenuItem<int?>(
                              value: y,
                              child: Text('$y'),
                            ),
                          ),
                        ],
                        onChanged: (v) {
                          setState(() => _selectedYear = v);
                          _load(page: 1);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 130,
                      child: DropdownButtonFormField<int?>(
                        isExpanded: true,
                        initialValue: _selectedMonth,
                        decoration: InputDecoration(
                          labelText: l.month,
                          isDense: true,
                          border: const OutlineInputBorder(),
                        ),
                        items: [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text(l.all),
                          ),
                          ...List.generate(12, (i) => i + 1).map(
                            (m) => DropdownMenuItem<int?>(
                              value: m,
                              child: Text(m.toString().padLeft(2, '0')),
                            ),
                          ),
                        ],
                        onChanged: (v) {
                          setState(() => _selectedMonth = v);
                          _load(page: 1);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 190,
                      child: DropdownButtonFormField<String?>(
                        isExpanded: true,
                        initialValue: _selectedStoreType,
                        decoration: InputDecoration(
                          labelText: l.storeType,
                          isDense: true,
                          border: const OutlineInputBorder(),
                        ),
                        items: [
                          DropdownMenuItem<String?>(
                            value: null,
                            child: Text(l.allStoreTypes),
                          ),
                          DropdownMenuItem<String?>(
                            value: 'RESTAURANT',
                            child: Text(l.storeTypeRestaurant),
                          ),
                          DropdownMenuItem<String?>(
                            value: 'GENERAL_MARKET',
                            child: Text(l.storeTypeGeneralMarket),
                          ),
                        ],
                        onChanged: (v) {
                          setState(() => _selectedStoreType = v);
                          _load(page: 1);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _loading && _exports.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : _error != null && _exports.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(_error!),
                              const SizedBox(height: 12),
                              OutlinedButton(
                                onPressed: _load,
                                child: Text(l.retry),
                              ),
                            ],
                          ),
                        )
                      : _exports.isEmpty
                      ? Center(
                          child: Text(
                            l.noMonthlyExportsFound,
                            style: TextStyle(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.55,
                              ),
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: _exports.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final export = _exports[index];
                            final isMarket =
                                export.restaurantStoreType == 'GENERAL_MARKET';
                            final statusColor = export.isCompleted
                                ? AppColors.success
                                : (export.isFailed
                                      ? AppColors.error
                                      : AppColors.warning);
                            return Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: theme.cardTheme.color,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusMedium,
                                ),
                                border: Border.all(color: theme.dividerColor),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 6,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                              '${export.restaurantName} (#${export.restaurantId})',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            _Tag(
                                              label: isMarket
                                                  ? l.storeTypeGeneralMarket
                                                  : l.storeTypeRestaurant,
                                              color: isMarket
                                                  ? AppColors.info
                                                  : AppColors.primary,
                                            ),
                                            _Tag(
                                              label: l.exportStatusLabel(
                                                export.status,
                                              ),
                                              color: statusColor,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          '${export.periodLabel} · ${export.fileFormat} · ${l.exportRowCount(export.rowCount)}'
                                          '${export.grossSalesDisplay != null ? ' · €${export.grossSalesDisplay}' : ''}',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: theme.colorScheme.onSurface
                                                .withValues(alpha: 0.65),
                                          ),
                                        ),
                                        if (export.errorMessage != null) ...[
                                          const SizedBox(height: 4),
                                          Text(
                                            export.errorMessage!,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppColors.error,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  if (export.hasDownload)
                                    OutlinedButton.icon(
                                      onPressed: () => _openPdf(export),
                                      icon: const Icon(
                                        Icons.open_in_new_rounded,
                                        size: 16,
                                      ),
                                      label: Text(l.openPdf),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                if (_totalCount > _exports.length ||
                    _hasNext ||
                    _hasPrevious ||
                    _page > 1)
                  _ExportsPaginationBar(
                    page: _page,
                    totalCount: _totalCount,
                    hasNext: _hasNext,
                    hasPrevious: _hasPrevious,
                    loading: _loading,
                    onPrevious: () => _load(page: _page - 1),
                    onNext: () => _load(page: _page + 1),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GenerateExportsOptions {
  final int year;
  final int month;
  final int? restaurantId;
  final bool force;

  const _GenerateExportsOptions({
    required this.year,
    required this.month,
    required this.restaurantId,
    required this.force,
  });
}

class _GenerateExportsDialog extends StatefulWidget {
  final int initialYear;
  final int initialMonth;
  final int? initialRestaurantId;
  final List<HomeRestaurant> stores;
  final int maxYear;

  const _GenerateExportsDialog({
    required this.initialYear,
    required this.initialMonth,
    required this.initialRestaurantId,
    required this.stores,
    required this.maxYear,
  });

  @override
  State<_GenerateExportsDialog> createState() => _GenerateExportsDialogState();
}

class _GenerateExportsDialogState extends State<_GenerateExportsDialog> {
  late int _year;
  late int _month;
  int? _restaurantId;
  bool _force = false;

  @override
  void initState() {
    super.initState();
    _year = widget.initialYear;
    _month = widget.initialMonth;
    _restaurantId = widget.initialRestaurantId;
  }

  List<DropdownMenuItem<int?>> _buildStoreItems(AppLocalizations l) {
    final items = <DropdownMenuItem<int?>>[
      DropdownMenuItem<int?>(
        value: null,
        child: Text(l.allStores, overflow: TextOverflow.ellipsis),
      ),
      ...widget.stores.map(
        (store) => DropdownMenuItem<int?>(
          value: store.id,
          child: Text(
            '#${store.id} · ${store.name}',
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    ];
    final current = _restaurantId;
    if (current != null &&
        !widget.stores.any((store) => store.id == current)) {
      items.add(
        DropdownMenuItem<int?>(
          value: current,
          child: Text('#$current', overflow: TextOverflow.ellipsis),
        ),
      );
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.generateMonthlyExports),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int>(
                    isExpanded: true,
                    initialValue: _year,
                    decoration: InputDecoration(labelText: l.year),
                    items: List.generate(5, (index) => widget.maxYear - index)
                        .map((y) => DropdownMenuItem(value: y, child: Text('$y')))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _year = v);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<int>(
                    isExpanded: true,
                    initialValue: _month,
                    decoration: InputDecoration(labelText: l.month),
                    items: List.generate(12, (index) => index + 1)
                        .map(
                          (m) => DropdownMenuItem(
                            value: m,
                            child: Text(m.toString().padLeft(2, '0')),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _month = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int?>(
              key: const Key('generate-exports-store-picker'),
              isExpanded: true,
              initialValue: _restaurantId,
              decoration: InputDecoration(
                labelText: '${l.selectStore} (${l.optional})',
              ),
              items: _buildStoreItems(l),
              onChanged: (v) => setState(() => _restaurantId = v),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.forceRegenerate),
              value: _force,
              onChanged: (v) => setState(() => _force = v),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          key: const Key('generate-monthly-export-confirm'),
          onPressed: () => Navigator.pop(
            context,
            _GenerateExportsOptions(
              year: _year,
              month: _month,
              restaurantId: _restaurantId,
              force: _force,
            ),
          ),
          child: Text(l.generate),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final Color color;

  const _Tag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _ExportsPaginationBar extends StatelessWidget {
  final int page;
  final int totalCount;
  final bool hasNext;
  final bool hasPrevious;
  final bool loading;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const _ExportsPaginationBar({
    required this.page,
    required this.totalCount,
    required this.hasNext,
    required this.hasPrevious,
    required this.loading,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    return Container(
      height: 52,
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: theme.dividerColor)),
      ),
      child: Row(
        children: [
          Text(
            '${l.pageNumber(page)} · ${l.totalResults(totalCount)}',
            style: TextStyle(
              fontSize: 12,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const Spacer(),
          IconButton(
            key: const Key('exports-prev-page'),
            onPressed: hasPrevious && !loading ? onPrevious : null,
            icon: const Icon(Icons.chevron_left_rounded),
            tooltip: l.previousPage,
          ),
          IconButton(
            key: const Key('exports-next-page'),
            onPressed: hasNext && !loading ? onNext : null,
            icon: const Icon(Icons.chevron_right_rounded),
            tooltip: l.nextPage,
          ),
        ],
      ),
    );
  }
}
