import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/models/admin_order.dart';
import '../../core/providers/admin_provider.dart';
import '../../core/providers/country_filter_provider.dart';
import '../../core/services/api_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final _searchController = TextEditingController();

  List<AdminOrder> _orders = [];
  int _total = 0;
  int _page = 1;
  String? _next;
  String? _previous;
  String? _error;
  bool _loading = false;
  bool _permissionDenied = false;
  String _search = '';
  String _status = '';
  String _orderType = '';
  String _fulfillmentType = '';
  String _storeType = '';
  bool _searchOpen = false;
  int _countryRevision = 0;
  int _requestVersion = 0;
  late final CountryFilterProvider _countryFilter;

  @override
  void initState() {
    super.initState();
    _countryFilter = context.read<CountryFilterProvider>();
    _countryRevision = _countryFilter.revision;
    _countryFilter.registerConsumer('orders');
    _countryFilter.addListener(_handleCountryChanged);
    Future.microtask(_fetchOrders);
  }

  @override
  void dispose() {
    _countryFilter.removeListener(_handleCountryChanged);
    _countryFilter.unregisterConsumer('orders');
    _searchController.dispose();
    super.dispose();
  }

  void _handleCountryChanged() {
    final countryFilter = context.read<CountryFilterProvider>();
    if (_countryRevision == countryFilter.revision) return;
    _countryRevision = countryFilter.revision;
    final revision = countryFilter.revision;
    unawaited(
      _fetchOrders(
        page: 1,
      ).whenComplete(() => countryFilter.completeRefresh('orders', revision)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final restricted = _permissionDenied && _orders.isEmpty;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(28, 10, 28, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(theme, l),
            const SizedBox(height: 8),
            if (restricted)
              Expanded(
                child: _OrdersPermissionState(
                  onRetry: _loading ? null : () => _fetchOrders(page: 1),
                ),
              )
            else ...[
              _buildFilters(theme, l),
              const SizedBox(height: 12),
              _OrderSummary(orders: _orders, total: _total, loading: _loading),
              const SizedBox(height: 12),
              Expanded(child: _buildContent(theme, l)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, AppLocalizations l) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.ordersTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: compact ? 20 : 24,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onSurface,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _permissionDenied && _orders.isEmpty
                            ? l.ordersPermissionDeniedSubtitle
                            : l.ordersSubtitle(_orders.length, _total),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: compact ? 12 : 14,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => setState(() => _searchOpen = !_searchOpen),
                  icon: Icon(
                    _searchOpen ? Icons.close_rounded : Icons.search_rounded,
                    size: 20,
                  ),
                  tooltip: _searchOpen ? l.clear : l.searchOrders,
                  style: IconButton.styleFrom(
                    foregroundColor: _searchOpen || _search.isNotEmpty
                        ? AppColors.primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                IconButton(
                  onPressed: _loading ? null : () => _fetchOrders(page: _page),
                  icon: _loading && _orders.isNotEmpty
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh_rounded, size: 19),
                  tooltip: l.refresh,
                  style: IconButton.styleFrom(
                    foregroundColor: theme.colorScheme.onSurface.withValues(
                      alpha: 0.6,
                    ),
                    disabledForegroundColor: theme.colorScheme.onSurface
                        .withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              child: _searchOpen
                  ? Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        textInputAction: TextInputAction.search,
                        onChanged: (_) => setState(() {}),
                        onSubmitted: (_) => _applySearch(),
                        style: const TextStyle(fontSize: 13),
                        decoration: InputDecoration(
                          hintText: l.searchOrders,
                          filled: true,
                          fillColor: theme.colorScheme.onSurface.withValues(
                            alpha: 0.035,
                          ),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            size: 18,
                          ),
                          suffixIcon: _searchController.text.trim().isEmpty
                              ? null
                              : IconButton(
                                  onPressed: _clearSearch,
                                  icon: const Icon(Icons.close, size: 17),
                                  tooltip: l.clear,
                                ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFilters(ThemeData theme, AppLocalizations l) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760;
        final itemWidth = compact
            ? (constraints.maxWidth - 10) / 2
            : null;
        final type = _filterDropdown(
          label: l.orderType,
          icon: Icons.category_outlined,
          value: _orderType,
          items: {
            '': l.allTypes,
            'FOOD': l.food,
            'SHIPPING': l.shipping,
            'TAXI': l.taxi,
          },
          onChanged: (value) {
            setState(() => _orderType = value ?? '');
            _fetchOrders(page: 1);
          },
        );
        final status = _filterDropdown(
          label: l.status,
          icon: Icons.tune_rounded,
          value: _status,
          items: {
            '': l.allOrderStatuses,
            'PENDING': l.pending,
            'SEARCHING_FOR_DRIVER': l.searchingForDriver,
            'ACCEPTED': l.accepted,
            'ON_THE_WAY': l.onTheWay,
            'DELIVERED': l.delivered,
            'RESTAURANT_DELIVERED': l.restaurantDelivered,
            'COMPLETED': l.completed,
            'REJECTED': l.rejected,
            'EXPIRED': l.expired,
            'CANCELLED': l.cancelled,
          },
          onChanged: (value) {
            setState(() => _status = value ?? '');
            _fetchOrders(page: 1);
          },
        );
        final fulfillment = _filterDropdown(
          fieldKey: const Key('orders-fulfillment-filter'),
          label: l.fulfillment,
          icon: Icons.local_shipping_outlined,
          value: _fulfillmentType,
          items: {
            '': l.allFulfillmentTypes,
            'DELIVERY': l.delivery,
            'PICKUP': l.pickup,
          },
          onChanged: (value) {
            setState(() => _fulfillmentType = value ?? '');
            _fetchOrders(page: 1);
          },
        );
        final storeType = _filterDropdown(
          fieldKey: const Key('orders-store-type-filter'),
          label: l.storeType,
          icon: Icons.storefront_outlined,
          value: _storeType,
          items: {
            '': l.allStoreTypes,
            'RESTAURANT': l.storeTypeRestaurant,
            'GENERAL_MARKET': l.storeTypeGeneralMarket,
          },
          onChanged: (value) {
            setState(() => _storeType = value ?? '');
            _fetchOrders(page: 1);
          },
        );

        return Wrap(
          spacing: compact ? 10 : 12,
          runSpacing: 10,
          children: [
            SizedBox(width: itemWidth ?? 190, child: type),
            SizedBox(width: itemWidth ?? 215, child: status),
            SizedBox(width: itemWidth ?? 190, child: fulfillment),
            SizedBox(width: itemWidth ?? 200, child: storeType),
          ],
        );
      },
    );
  }

  Widget _filterDropdown({
    Key? fieldKey,
    required String label,
    required IconData icon,
    required String value,
    required Map<String, String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      key: fieldKey,
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18),
      ),
      items: items.entries
          .map(
            (entry) => DropdownMenuItem<String>(
              value: entry.key,
              child: Text(entry.value, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: _loading ? null : onChanged,
    );
  }

  Widget _buildContent(ThemeData theme, AppLocalizations l) {
    if (_loading && _orders.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _orders.isEmpty) {
      return _OrdersEmptyState(
        icon: Icons.cloud_off_outlined,
        title: _error!,
        action: TextButton(onPressed: _fetchOrders, child: Text(l.retry)),
      );
    }

    if (_orders.isEmpty) {
      return _OrdersEmptyState(
        icon: Icons.receipt_long_outlined,
        title: l.noOrdersFound,
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            itemCount: _orders.length,
            separatorBuilder: (context, index) =>
                Divider(color: theme.dividerColor, height: 1),
            itemBuilder: (context, index) {
              final order = _orders[index];
              return _OrderRow(
                order: order,
                onTap: () => context.go('/orders/${order.id}'),
              );
            },
          ),
        ),
        _PaginationBar(
          page: _page,
          hasNext: _next != null,
          hasPrevious: _previous != null,
          onNext: _loading ? null : () => _fetchOrders(page: _page + 1),
          onPrevious: _loading || _page <= 1
              ? null
              : () => _fetchOrders(page: _page - 1),
        ),
      ],
    );
  }

  Future<void> _fetchOrders({int? page}) async {
    final requestVersion = ++_requestVersion;
    final countryId = context.read<CountryFilterProvider>().selectedCountryId;
    setState(() {
      _loading = true;
      _error = null;
      _permissionDenied = false;
    });

    try {
      final result = await context
          .read<AdminProvider>()
          .apiService
          .getAdminOrders(
            page: page ?? _page,
            countryId: countryId,
            search: _search,
            status: _status,
            orderType: _orderType,
            fulfillmentType: _fulfillmentType,
            storeType: _storeType,
          );
      if (!mounted) return;
      if (requestVersion != _requestVersion) return;
      final filteredOrders = _applyClientFilters(result.results);
      setState(() {
        _orders = filteredOrders;
        _total = (_fulfillmentType.isNotEmpty || _storeType.isNotEmpty) &&
                result.results.length != filteredOrders.length
            ? filteredOrders.length
            : result.count;
        _next = result.next;
        _previous = result.previous;
        _page = page ?? _page;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      if (requestVersion != _requestVersion) return;
      setState(() {
        _permissionDenied = e.statusCode == 403;
        if (_permissionDenied) {
          _orders = const [];
          _total = 0;
          _next = null;
          _previous = null;
          _page = 1;
          _error = null;
        } else {
          _error = e.message;
        }
      });
    } catch (_) {
      if (mounted && requestVersion == _requestVersion) {
        setState(() => _error = AppLocalizations.of(context).connectionError);
      }
    } finally {
      if (mounted && requestVersion == _requestVersion) {
        setState(() => _loading = false);
      }
    }
  }

  void _applySearch() {
    setState(() => _search = _searchController.text.trim());
    _fetchOrders(page: 1);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _search = '');
    _fetchOrders(page: 1);
  }

  List<AdminOrder> _applyClientFilters(List<AdminOrder> raw) {
    if (_fulfillmentType.isEmpty && _storeType.isEmpty) {
      return raw;
    }
    return raw.where((order) {
      if (_fulfillmentType == 'PICKUP' && !order.isPickup) return false;
      if (_fulfillmentType == 'DELIVERY' && order.isPickup) return false;
      if (_storeType.isNotEmpty) {
        final rawStoreType = order.restaurant?.storeType?.trim().toUpperCase();
        if (rawStoreType != null &&
            rawStoreType.isNotEmpty &&
            rawStoreType != _storeType) {
          return false;
        }
      }
      return true;
    }).toList(growable: false);
  }
}

class _OrdersPermissionState extends StatelessWidget {
  final VoidCallback? onRetry;

  const _OrdersPermissionState({this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
            border: Border.all(color: theme.dividerColor),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  color: AppColors.warning,
                  size: 24,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l.ordersPermissionDeniedTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l.ordersPermissionDeniedBody,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.56),
                ),
              ),
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(l.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  final List<AdminOrder> orders;
  final int total;
  final bool loading;

  const _OrderSummary({
    required this.orders,
    required this.total,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final completed = orders.where((o) => o.status == 'COMPLETED').length;
    final active = orders
        .where(
          (o) => const {
            'PENDING',
            'SEARCHING_FOR_DRIVER',
            'DRIVER_NOTIFICATION_SENT',
            'ACCEPTED',
            'ON_THE_WAY',
            'DELIVERED',
            'RESTAURANT_DELIVERED',
          }.contains(o.status),
        )
        .length;
    final revenue = orders.fold<double>(
      0,
      (sum, order) => sum + order.totalValue,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 6.0;
        final compact = constraints.maxWidth < 620;
        final width = (constraints.maxWidth - gap * 3) / 4;
        return Row(
          children: [
            _MetricTile(
              width: width,
              compact: compact,
              label: l.totalOrders,
              value: '$total',
              icon: Icons.receipt_long_outlined,
              color: AppColors.primary,
            ),
            const SizedBox(width: gap),
            _MetricTile(
              width: width,
              compact: compact,
              label: l.activeOrders,
              value: '$active',
              icon: Icons.local_shipping_outlined,
              color: AppColors.info,
            ),
            const SizedBox(width: gap),
            _MetricTile(
              width: width,
              compact: compact,
              label: l.completed,
              value: '$completed',
              icon: Icons.check_circle_outline_rounded,
              color: AppColors.success,
            ),
            const SizedBox(width: gap),
            _MetricTile(
              width: width,
              compact: compact,
              label: l.visibleAmount,
              value: _formatAmount(revenue.toStringAsFixed(2)),
              icon: Icons.payments_outlined,
              color: AppColors.warning,
            ),
          ],
        );
      },
    );
  }
}

class _MetricTile extends StatelessWidget {
  final double width;
  final bool compact;
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricTile({
    required this.width,
    this.compact = false,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: width,
      child: Container(
        height: compact ? 50 : 58,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
          border: Border.all(color: theme.dividerColor),
        ),
        child: compact
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        value,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: color,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 9.5,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.45,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  Container(
                    width: 27,
                    height: 27,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, color: color, size: 15),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: color,
                            height: 1,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _OrderRow extends StatefulWidget {
  final AdminOrder order;
  final VoidCallback onTap;

  const _OrderRow({required this.order, required this.onTap});

  @override
  State<_OrderRow> createState() => _OrderRowState();
}

class _OrderRowState extends State<_OrderRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final statusColor = _statusColor(order.status);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
          color: _hovered
              ? theme.colorScheme.onSurface.withValues(alpha: 0.025)
              : Colors.transparent,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 760;
              if (compact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _OrderRowLead(order: order),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _SubtleText(
                            '${order.customer?.displayName ?? l.unknownCustomer} · ${order.restaurant?.name ?? order.driver?.displayName ?? l.unassignedDriver}',
                          ),
                        ),
                        const SizedBox(width: 12),
                        _StatusPill(
                          label: _statusLabel(
                            order.status,
                            l,
                            isPickup: order.isPickup,
                          ),
                          color: statusColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _SubtleText(_formatDate(order.createdAt)),
                        const Spacer(),
                        Text(
                          _formatAmount(order.totalAmount),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(flex: 3, child: _OrderRowLead(order: order)),
                  Expanded(
                    flex: 2,
                    child: _TwoLineCell(
                      title: order.customer?.displayName ?? l.unknownCustomer,
                      subtitle: order.customer?.phone ?? '',
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: _TwoLineCell(
                      title:
                          order.restaurant?.name ??
                          order.driver?.displayName ??
                          l.unassignedDriver,
                      subtitle:
                          order.pickupAddress?.city ??
                          order.dropoffAddress?.city ??
                          '',
                    ),
                  ),
                  SizedBox(
                    width: 150,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _StatusPill(
                        label: _statusLabel(
                          order.status,
                          l,
                          isPickup: order.isPickup,
                        ),
                        color: statusColor,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 110,
                    child: Text(
                      _formatAmount(order.totalAmount),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  SizedBox(
                    width: 96,
                    child: _SubtleText(_formatDate(order.createdAt)),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.28),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _OrderRowLead extends StatelessWidget {
  final AdminOrder order;

  const _OrderRowLead({required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final color = _typeColor(order.orderType);

    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
          ),
          child: Icon(_typeIcon(order.orderType), color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${l.orderNumber(order.id)} · ${_typeLabel(order.orderType, l)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 3),
              _SubtleText(_paymentLabel(order.paymentType, l)),
              if (order.isPickup ||
                  order.isGeneralMarket ||
                  order.hasGiftCardApplied ||
                  order.hasAttachments ||
                  order.hasActiveChangeRequest) ...[
                const SizedBox(height: 5),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    if (order.isPickup)
                      _MiniBadge(
                        label: l.inStorePickup,
                        color: AppColors.info,
                      ),
                    if (order.isGeneralMarket)
                      _MiniBadge(
                        label: l.storeTypeGeneralMarket,
                        color: AppColors.primary,
                      ),
                    if (order.hasGiftCardApplied)
                      _MiniBadge(
                        label: order.isFullGiftCard
                            ? l.paidInFullWithGiftCard
                            : l.partialGiftCard,
                        color: order.isFullGiftCard
                            ? AppColors.success
                            : AppColors.info,
                      ),
                    if (order.hasAttachments)
                      _MiniBadge(
                        icon: Icons.attach_file_rounded,
                        label: '${order.attachments.length}',
                        color: AppColors.info,
                      ),
                    if (order.hasActiveChangeRequest)
                      _MiniBadge(
                        icon: Icons.edit_notifications_outlined,
                        label: l.pendingChangeRequest,
                        color: AppColors.warning,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _MiniBadge extends StatelessWidget {
  final IconData? icon;
  final String label;
  final Color color;

  const _MiniBadge({this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: color),
            const SizedBox(width: 3),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _TwoLineCell extends StatelessWidget {
  final String title;
  final String subtitle;

  const _TwoLineCell({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
            ),
          ),
          const SizedBox(height: 3),
          _SubtleText(subtitle.isEmpty ? '-' : subtitle),
        ],
      ),
    );
  }
}

class _SubtleText extends StatelessWidget {
  final String text;

  const _SubtleText(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 12,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _PaginationBar extends StatelessWidget {
  final int page;
  final bool hasNext;
  final bool hasPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;

  const _PaginationBar({
    required this.page,
    required this.hasNext,
    required this.hasPrevious,
    this.onNext,
    this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: theme.dividerColor)),
      ),
      child: Row(
        children: [
          Text(
            l.pageNumber(page),
            style: TextStyle(
              fontSize: 12,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: hasPrevious ? onPrevious : null,
            icon: const Icon(Icons.chevron_left_rounded),
            tooltip: l.previousPage,
          ),
          IconButton(
            onPressed: hasNext ? onNext : null,
            icon: const Icon(Icons.chevron_right_rounded),
            tooltip: l.nextPage,
          ),
        ],
      ),
    );
  }
}

class _OrdersEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? action;

  const _OrdersEmptyState({
    required this.icon,
    required this.title,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 42,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.18),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.52),
            ),
          ),
          if (action != null) ...[const SizedBox(height: 12), action!],
        ],
      ),
    );
  }
}

Color _statusColor(String status) {
  switch (status) {
    case 'PENDING':
    case 'SEARCHING_FOR_DRIVER':
    case 'DRIVER_NOTIFICATION_SENT':
      return AppColors.warning;
    case 'ACCEPTED':
    case 'ON_THE_WAY':
    case 'DELIVERED':
    case 'RESTAURANT_DELIVERED':
      return AppColors.info;
    case 'COMPLETED':
      return AppColors.success;
    case 'REJECTED':
    case 'EXPIRED':
    case 'CANCELLED':
      return AppColors.error;
    default:
      return AppColors.offline;
  }
}

Color _typeColor(String orderType) {
  switch (orderType) {
    case 'FOOD':
      return AppColors.primary;
    case 'SHIPPING':
      return AppColors.info;
    case 'TAXI':
      return const Color(0xFF7C3AED);
    default:
      return AppColors.offline;
  }
}

IconData _typeIcon(String orderType) {
  switch (orderType) {
    case 'FOOD':
      return Icons.restaurant_outlined;
    case 'SHIPPING':
      return Icons.inventory_2_outlined;
    case 'TAXI':
      return Icons.local_taxi_outlined;
    default:
      return Icons.receipt_long_outlined;
  }
}

String _typeLabel(String type, AppLocalizations l) {
  switch (type) {
    case 'FOOD':
      return l.food;
    case 'SHIPPING':
      return l.shipping;
    case 'TAXI':
      return l.taxi;
    default:
      return type;
  }
}

String _statusLabel(
  String status,
  AppLocalizations l, {
  bool isPickup = false,
}) {
  switch (status) {
    case 'PENDING':
      return l.pending;
    case 'SEARCHING_FOR_DRIVER':
      return l.searchingForDriver;
    case 'DRIVER_NOTIFICATION_SENT':
      return l.driverNotificationSent;
    case 'ACCEPTED':
      return l.accepted;
    case 'ON_THE_WAY':
      return l.onTheWay;
    case 'DELIVERED':
      return isPickup ? l.pickedUp : l.delivered;
    case 'RESTAURANT_DELIVERED':
      return isPickup ? l.readyForPickup : l.restaurantDelivered;
    case 'COMPLETED':
      return l.completed;
    case 'REJECTED':
      return l.rejected;
    case 'EXPIRED':
      return l.expired;
    case 'CANCELLED':
      return l.cancelled;
    default:
      return status;
  }
}

String _paymentLabel(String paymentType, AppLocalizations l) {
  switch (paymentType) {
    case 'CASH':
      return l.cash;
    case 'CARD':
      return l.card;
    case 'OTHER':
      return l.other;
    default:
      return paymentType.isEmpty ? '-' : paymentType;
  }
}

String _formatAmount(String? amount) {
  if (amount == null) return '-';
  final trimmed = amount.trim();
  if (trimmed.isEmpty) return '-';
  if (trimmed.startsWith('€')) return trimmed;
  if (trimmed.startsWith('-')) {
    final rest = trimmed.substring(1).trim();
    return rest.startsWith('€') ? '-$rest' : '-€$rest';
  }
  return '€$trimmed';
}

String _formatDate(DateTime? date) {
  if (date == null) return '-';
  final local = date.toLocal();
  final day = local.day.toString().padLeft(2, '0');
  final month = local.month.toString().padLeft(2, '0');
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '$day/$month $hour:$minute';
}
