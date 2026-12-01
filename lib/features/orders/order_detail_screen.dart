import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/models/admin_order.dart';
import '../../core/providers/admin_provider.dart';
import '../../core/services/api_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../support/create_support_ticket_dialog.dart';

class OrderDetailScreen extends StatefulWidget {
  final int orderId;

  const OrderDetailScreen({super.key, required this.orderId});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  AdminOrder? _order;
  List<OrderStatusHistory> _history = [];
  bool _loading = false;
  bool _historyLoading = false;
  bool _permissionDenied = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(
          _order == null ? l.orderDetails : l.orderNumber(_order!.id),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        titleSpacing: 0,
        actions: [
          IconButton(
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh_rounded, size: 20),
            tooltip: l.refresh,
          ),
        ],
      ),
      body: _buildBody(theme, l),
    );
  }

  Widget _buildBody(ThemeData theme, AppLocalizations l) {
    if (_loading && _order == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_order == null) {
      final title = _permissionDenied
          ? l.ordersPermissionDeniedTitle
          : _error ?? l.connectionError;
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _permissionDenied
                    ? Icons.lock_outline_rounded
                    : Icons.error_outline_rounded,
                size: 44,
                color: _permissionDenied
                    ? AppColors.warning
                    : theme.colorScheme.onSurface.withValues(alpha: 0.2),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: _permissionDenied
                      ? FontWeight.w800
                      : FontWeight.w400,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                ),
              ),
              if (_permissionDenied) ...[
                const SizedBox(height: 8),
                Text(
                  l.ordersPermissionDeniedBody,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.48),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              TextButton(onPressed: _load, child: Text(l.retry)),
            ],
          ),
        ),
      );
    }

    final order = _order!;
    return RefreshIndicator(
      onRefresh: _load,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailHeader(order: order),
            if (order.hasActiveChangeRequest) ...[
              const SizedBox(height: 14),
              _PendingChangeRequestPanel(order: order),
            ],
            const SizedBox(height: 18),
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 940;
                final left = Column(
                  children: [
                    _RoutePanel(order: order),
                    const SizedBox(height: 14),
                    _PeoplePanel(order: order),
                    const SizedBox(height: 14),
                    _OrderContentPanel(order: order),
                    if (!order.isPickup ||
                        (order.deliveryInstructions?.trim().isNotEmpty ??
                            false)) ...[
                      const SizedBox(height: 14),
                      _InstructionsPanel(order: order),
                    ],
                    if (order.hasAttachments) ...[
                      const SizedBox(height: 14),
                      _AttachmentsPanel(order: order),
                    ],
                  ],
                );
                final right = Column(
                  children: [
                    _PricingPanel(order: order),
                    const SizedBox(height: 14),
                    _DispatchPanel(order: order),
                    const SizedBox(height: 14),
                    _HistoryPanel(
                      order: order,
                      history: _history,
                      loading: _historyLoading,
                    ),
                    if (order.resolvedChangeRequests.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _ChangeRequestHistoryPanel(order: order),
                    ],
                  ],
                );

                if (!wide) {
                  return Column(
                    children: [left, const SizedBox(height: 14), right],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: left),
                    const SizedBox(width: 14),
                    Expanded(flex: 2, child: right),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _historyLoading = true;
      _error = null;
      _permissionDenied = false;
    });

    try {
      final api = context.read<AdminProvider>().apiService;
      final order = await api.getAdminOrder(widget.orderId);
      if (!mounted) return;
      setState(() => _order = order);

      try {
        final history = await api.getOrderStatusHistory(widget.orderId);
        if (mounted) setState(() => _history = history.results);
      } catch (_) {
        if (mounted) setState(() => _history = const []);
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _permissionDenied = e.statusCode == 403;
        _error = _permissionDenied ? null : e.message;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _error = AppLocalizations.of(context).connectionError);
      }
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
          _historyLoading = false;
        });
      }
    }
  }
}

class _DetailHeader extends StatelessWidget {
  final AdminOrder order;

  const _DetailHeader({required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final typeColor = _typeColor(order.orderType);
    final statusColor = _statusColor(order.status);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
        border: Border.all(color: theme.dividerColor),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 700;
          final title = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.orderNumber(order.id),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${_typeLabel(order.orderType, l)} · ${_formatDateTime(order.createdAt)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ],
          );
          final badges = Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: [
              _Pill(label: _typeLabel(order.orderType, l), color: typeColor),
              if (order.isGeneralMarket)
                _Pill(label: l.storeTypeGeneralMarket, color: AppColors.primary),
              if (order.isPickup)
                _Pill(label: l.inStorePickup, color: AppColors.info),
              _Pill(
                label: _statusLabel(order.status, l, isPickup: order.isPickup),
                color: statusColor,
              ),
              if (order.hasGiftCardApplied)
                _Pill(
                  label: order.isFullGiftCard
                      ? l.paidInFullWithGiftCard
                      : l.partialGiftCard,
                  color: order.isFullGiftCard
                      ? AppColors.success
                      : AppColors.info,
                ),
              _Pill(
                label: order.isPaid ? l.paid : l.unpaid,
                color: order.isPaid ? AppColors.success : AppColors.warning,
              ),
            ],
          );
          final amount = Text(
            _formatAmount(order.totalAmount),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
              letterSpacing: -0.7,
            ),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                title,
                const SizedBox(height: 16),
                badges,
                const SizedBox(height: 16),
                amount,
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: title),
              const SizedBox(width: 18),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [badges, const SizedBox(height: 12), amount],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PendingChangeRequestPanel extends StatelessWidget {
  final AdminOrder order;

  const _PendingChangeRequestPanel({required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final cr = order.pendingChangeRequest;
    final stateLabel = cr?.isPaymentRequired == true
        ? l.awaitingCustomerPayment
        : l.awaitingCustomerApproval;

    return Container(
      key: const Key('pending-change-request-panel'),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Icon(
                Icons.edit_notifications_outlined,
                size: 18,
                color: AppColors.warning,
              ),
              Text(
                l.pendingChangeRequest,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              _Pill(label: stateLabel, color: AppColors.warning),
            ],
          ),
          if (cr != null) ...[
            const SizedBox(height: 10),
            if (cr.previousTotal != null || cr.proposedTotal != null)
              _InfoRow(
                label: '${l.previousTotal} -> ${l.proposedTotal}',
                value:
                    '${_formatAmount(cr.previousTotal)} -> ${_formatAmount(cr.proposedTotal)}',
                emphasized: true,
              ),
            if (cr.deltaAmount != null)
              _InfoRow(
                label: l.priceDelta,
                value: _formatSignedAmount(cr.deltaAmount),
              ),
            if (cr.reason != null)
              _InfoRow(label: l.changeReason, value: cr.reason!),
            if (cr.expiresAt != null)
              _InfoRow(
                label: l.expiresAt,
                value: _formatDateTime(cr.expiresAt),
              ),
          ],
        ],
      ),
    );
  }
}

class _RoutePanel extends StatelessWidget {
  final AdminOrder order;

  const _RoutePanel({required this.order});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (order.isPickup) {
      return _Panel(
        title: l.pickupLocation,
        icon: Icons.storefront_outlined,
        child: Column(
          children: [
            _AddressRow(
              icon: Icons.storefront_outlined,
              label: l.pickupAddress,
              address: order.pickupAddress ?? order.restaurant?.address,
              color: AppColors.info,
            ),
            const SizedBox(height: 12),
            _InfoRow(label: l.fulfillment, value: l.inStorePickup),
          ],
        ),
      );
    }

    return _Panel(
      title: l.route,
      icon: Icons.route_outlined,
      child: Column(
        children: [
          _AddressRow(
            icon: Icons.trip_origin_rounded,
            label: l.pickupAddress,
            address: order.pickupAddress,
            color: AppColors.primary,
          ),
          const SizedBox(height: 14),
          _AddressRow(
            icon: Icons.place_outlined,
            label: l.dropoffAddress,
            address: order.dropoffAddress,
            color: AppColors.error,
          ),
        ],
      ),
    );
  }
}

class _PeoplePanel extends StatelessWidget {
  final AdminOrder order;

  const _PeoplePanel({required this.order});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _Panel(
      title: l.people,
      icon: Icons.people_outline_rounded,
      child: Column(
        children: [
          _PersonRow(
            icon: Icons.person_outline_rounded,
            label: l.customer,
            name: order.customer?.displayName ?? l.unknownCustomer,
            phone: order.customer?.phone,
          ),
          if (order.restaurant != null) ...[
            const _SoftDivider(),
            _PersonRow(
              icon: Icons.storefront_outlined,
              label: order.isGeneralMarket
                  ? l.storeTypeGeneralMarket
                  : l.restaurant,
              name: order.restaurant!.name.isEmpty
                  ? l.unknownRestaurant
                  : order.restaurant!.name,
              phone: order.restaurant!.phone,
            ),
          ],
          if (!order.isPickup || order.driver != null) ...[
            const _SoftDivider(),
            _PersonRow(
              icon: Icons.local_shipping_outlined,
              label: l.assignedDriver,
              name: order.driver?.displayName ?? l.unassignedDriver,
              phone: order.driver?.phone,
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              key: const Key('order-create-support-ticket'),
              onPressed: () => createSupportTicketFromContext(
                context,
                preset: SupportTicketComposerPreset.order(order),
              ),
              icon: const Icon(Icons.add_comment_outlined, size: 19),
              label: Text(l.createSupportTicket),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 13),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderContentPanel extends StatelessWidget {
  final AdminOrder order;

  const _OrderContentPanel({required this.order});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    if (order.isShipping && order.shippingPackage != null) {
      final package = order.shippingPackage!;
      return _Panel(
        title: l.packageDetails,
        icon: Icons.inventory_2_outlined,
        child: Column(
          children: [
            _InfoRow(label: l.packageSize, value: package.size),
            _InfoRow(label: l.packageWeight, value: package.weightKg),
            _InfoRow(label: l.packageContent, value: package.content),
            if (order.requestedDeliveryType != null)
              _InfoRow(
                label: l.requestedDelivery,
                value: order.requestedDeliveryType!,
              ),
          ],
        ),
      );
    }

    if (order.isTaxi) {
      return _Panel(
        title: l.orderDetails,
        icon: Icons.local_taxi_outlined,
        child: Column(
          children: [
            _InfoRow(
              label: l.requestedVehicle,
              value: order.requestedVehicleType ?? '-',
            ),
            _InfoRow(label: l.carSize, value: order.requestedCarSize ?? '-'),
          ],
        ),
      );
    }

    return _Panel(
      title: l.orderItems,
      icon: Icons.restaurant_menu_outlined,
      child: order.items.isEmpty
          ? _MutedLine(text: l.noItems)
          : Column(
              children: order.items
                  .map((item) => _ItemRow(item: item))
                  .toList(growable: false),
            ),
    );
  }
}

class _InstructionsPanel extends StatelessWidget {
  final AdminOrder order;

  const _InstructionsPanel({required this.order});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _Panel(
      title: order.isPickup ? l.pickupNotes : l.deliveryInstructions,
      icon: Icons.notes_outlined,
      child: Text(
        order.deliveryInstructions?.trim().isNotEmpty == true
            ? order.deliveryInstructions!
            : l.noDeliveryInstructions,
        style: TextStyle(
          fontSize: 13.5,
          height: 1.45,
          color: Theme.of(
            context,
          ).colorScheme.onSurface.withValues(alpha: 0.68),
        ),
      ),
    );
  }
}

class _PricingPanel extends StatelessWidget {
  final AdminOrder order;

  const _PricingPanel({required this.order});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final giftCardBadgeColor = order.isFullGiftCard
        ? AppColors.success
        : AppColors.info;
    return _Panel(
      title: l.pricing,
      icon: Icons.payments_outlined,
      child: Column(
        children: [
          _InfoRow(
            label: l.subtotal,
            value: _formatAmount(order.subtotalAmount),
          ),
          if (!order.isPickup || !_isZeroOrEmpty(order.deliveryFee))
            _InfoRow(
              label: l.deliveryFee,
              value: _formatAmount(order.deliveryFee),
            ),
          _InfoRow(
            label: l.discount,
            value: _formatAmount(order.discountAmount),
          ),
          if (!order.isPickup || !_isZeroOrEmpty(order.tip))
            _InfoRow(label: l.tip, value: _formatAmount(order.tip)),
          if (order.coupon != null)
            _InfoRow(label: l.coupon, value: order.coupon!.displayName),
          const _SoftDivider(),
          _InfoRow(
            label: l.totalAmount,
            value: _formatAmount(order.totalAmount),
            emphasized: true,
          ),
          const _SoftDivider(),
          _InfoRow(
            label: l.payment,
            value: _paymentLabel(order.paymentType, l),
          ),
          _InfoRow(label: l.status, value: order.isPaid ? l.paid : l.unpaid),
          if (order.hasGiftCardApplied) ...[
            Container(
              key: const Key('gift-card-declaration'),
              width: double.infinity,
              margin: const EdgeInsets.only(top: 8, bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: giftCardBadgeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: giftCardBadgeColor.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.card_giftcard_rounded,
                    size: 16,
                    color: giftCardBadgeColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      order.isFullGiftCard
                          ? l.paidInFullWithGiftCard
                          : l.partialGiftCard,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: giftCardBadgeColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _InfoRow(
              label: l.giftCardApplied,
              value: _formatAmount(
                '-${order.giftCardAmountApplied!.replaceFirst('-', '').trim()}',
              ),
            ),
          ],
          if (order.hasCardDue)
            _InfoRow(
              label: l.cardDue,
              value: _formatAmount(order.cardAmountDue),
            ),
          if (order.hasCashDue)
            _InfoRow(
              label: l.cashDue,
              value: _formatAmount(order.cashAmountDue),
              emphasized: true,
            ),
        ],
      ),
    );
  }
}

class _DispatchPanel extends StatelessWidget {
  final AdminOrder order;

  const _DispatchPanel({required this.order});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _Panel(
      title: l.dispatch,
      icon: Icons.alt_route_outlined,
      child: Column(
        children: [
          _InfoRow(
            label: l.orderMode,
            value: order.isManual ? l.manual : l.automatic,
          ),
          if (order.isPickup)
            _InfoRow(label: l.fulfillment, value: l.inStorePickup),
          if (!order.isPickup || order.dispatchStartedAt != null)
            _InfoRow(
              label: l.dispatchStarted,
              value: _formatDateTime(order.dispatchStartedAt),
            ),
          _InfoRow(
            label: l.updatedAt,
            value: _formatDateTime(order.updatedAt),
          ),
        ],
      ),
    );
  }
}

class _AttachmentsPanel extends StatelessWidget {
  final AdminOrder order;

  const _AttachmentsPanel({required this.order});

  String _formatByteSize(int bytes) {
    if (bytes <= 0) return '';
    if (bytes < 1024) return '$bytes B';
    final kb = bytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(kb >= 10 ? 0 : 1)} KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(1)} MB';
  }

  Future<void> _showImagePreview(
    BuildContext context,
    AdminOrderAttachment att,
  ) async {
    final url = att.downloadUrl;
    if (url == null) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        insetPadding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720, maxHeight: 620),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        att.fileName.isEmpty ? att.id : att.fileName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: InteractiveViewer(
                    minScale: 0.5,
                    maxScale: 4.0,
                    child: Image.network(
                      url,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Center(
                        child: Icon(
                          Icons.broken_image_outlined,
                          size: 48,
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return _Panel(
      title: l.attachments,
      icon: Icons.attach_file_rounded,
      child: Column(
        children: order.attachments
            .map(
              (att) {
                final sizeLabel = _formatByteSize(att.byteSize);
                final subtitle = [
                  if (att.contentType.isNotEmpty) att.contentType,
                  if (sizeLabel.isNotEmpty) sizeLabel,
                ].join(' · ');
                final showInlineImage =
                    att.isImage &&
                    att.downloadUrl != null &&
                    att.downloadUrl!.trim().isNotEmpty;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: theme.dividerColor),
                  ),
                  child: Row(
                    children: [
                      if (showInlineImage)
                        InkWell(
                          key: Key('attachment-image-thumb-${att.id}'),
                          onTap: () => _showImagePreview(context, att),
                          borderRadius: BorderRadius.circular(6),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.network(
                              att.downloadUrl!,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                width: 48,
                                height: 48,
                                color: AppColors.primary.withValues(alpha: 0.08),
                                child: const Icon(
                                  Icons.image_outlined,
                                  size: 20,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        Icon(
                          att.isImage
                              ? Icons.image_outlined
                              : (att.isPdf
                                  ? Icons.picture_as_pdf_outlined
                                  : Icons.insert_drive_file_outlined),
                          size: 18,
                          color: AppColors.primary,
                        ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              att.fileName.isEmpty ? att.id : att.fileName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (subtitle.isNotEmpty)
                              Text(
                                subtitle,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: theme.colorScheme.onSurface.withValues(
                                    alpha: 0.55,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (att.downloadUrl != null)
                        IconButton(
                          tooltip: att.isPdf ? l.openPdf : l.openAttachment,
                          onPressed: () async {
                            final uri = Uri.tryParse(att.downloadUrl!);
                            final opened = uri != null &&
                                await launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );
                            if (!opened && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    att.isPdf
                                        ? l.failedToOpenPdf
                                        : l.failedToOpenAttachment,
                                  ),
                                  backgroundColor: AppColors.error,
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.open_in_new_rounded, size: 18),
                        ),
                    ],
                  ),
                );
              },
            )
            .toList(growable: false),
      ),
    );
  }
}

class _HistoryPanel extends StatelessWidget {
  final AdminOrder order;
  final List<OrderStatusHistory> history;
  final bool loading;

  const _HistoryPanel({
    required this.order,
    required this.history,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final entries = history.isEmpty
        ? [OrderStatusHistory(status: order.status, timestamp: order.createdAt)]
        : history;

    return _Panel(
      title: l.statusHistory,
      icon: Icons.timeline_outlined,
      trailing: loading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : null,
      child: Column(
        children: entries.map((entry) {
          final color = _statusColor(entry.status);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _statusLabel(entry.status, l, isPickup: order.isPickup),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      _MutedLine(text: _formatDateTime(entry.timestamp)),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ChangeRequestHistoryPanel extends StatelessWidget {
  final AdminOrder order;

  const _ChangeRequestHistoryPanel({required this.order});

  String _formatItems(List<AdminOrderChangeItemSnapshot> items) {
    return items.map((item) => '${item.quantity}x ${item.name}').join(', ');
  }

  ({String label, Color color}) _badgeFor(
    AdminOrderChangeRequest entry,
    AppLocalizations l,
  ) {
    switch (entry.normalizedStatus) {
      case 'APPLIED':
        if (entry.appliedBySellerOverride) {
          return (
            label: l.changeRequestStatusSellerOverride,
            color: AppColors.warning,
          );
        }
        return (
          label: l.changeRequestStatusAccepted,
          color: AppColors.success,
        );
      case 'DECLINED':
        return (label: l.changeRequestStatusDeclined, color: AppColors.error);
      case 'CANCELLED':
        return (
          label: l.changeRequestStatusCancelled,
          color: AppColors.warning,
        );
      case 'EXPIRED':
        return (label: l.changeRequestStatusExpired, color: AppColors.error);
      case 'PAYMENT_REQUIRED':
        return (label: l.awaitingCustomerPayment, color: AppColors.warning);
      default:
        return (label: l.awaitingCustomerApproval, color: AppColors.warning);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final entries = order.resolvedChangeRequests;

    return _Panel(
      title: l.changeRequestHistory,
      icon: Icons.edit_calendar_outlined,
      child: Column(
        key: const Key('admin-change-request-history-panel'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) Divider(height: 22, color: theme.dividerColor),
            Builder(
              builder: (context) {
                final entry = entries[i];
                final badge = _badgeFor(entry, l);
                final timestamp =
                    entry.appliedAt ?? entry.decidedAt ?? entry.createdAt;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _Pill(label: badge.label, color: badge.color),
                        if (timestamp != null)
                          _MutedLine(text: _formatDateTime(timestamp)),
                      ],
                    ),
                    if (entry.previousTotal != null ||
                        entry.proposedTotal != null) ...[
                      const SizedBox(height: 8),
                      _InfoRow(
                        label: '${l.previousTotal} -> ${l.proposedTotal}',
                        value:
                            '${_formatAmount(entry.previousTotal)} -> ${_formatAmount(entry.proposedTotal)}',
                        emphasized: true,
                      ),
                    ],
                    if (entry.deltaAmount != null)
                      _InfoRow(
                        label: l.priceDelta,
                        value: _formatSignedAmount(entry.deltaAmount),
                      ),
                    if (entry.requestedByName != null)
                      _InfoRow(
                        label: l.requestedBy,
                        value: entry.requestedByName!,
                      ),
                    if (entry.decidedByName != null)
                      _InfoRow(
                        label: l.decidedBy,
                        value: entry.decidedByName!,
                      ),
                    if (entry.reason != null)
                      _InfoRow(label: l.changeReason, value: entry.reason!),
                    if (entry.originalItems.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      _MutedLine(
                        text:
                            '${l.originalItems}: ${_formatItems(entry.originalItems)}',
                      ),
                    ],
                    if (entry.proposedItems.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        '${l.proposedItems}: ${_formatItems(entry.proposedItems)}',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ],
                    if (entry.customerNote != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.info.withValues(alpha: 0.08),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSmall),
                          border: Border.all(
                            color: AppColors.info.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l.customerNote,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.info,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              entry.customerNote!,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final Widget? trailing;

  const _Panel({
    required this.title,
    required this.icon,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final trailingWidget = trailing;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              ?trailingWidget,
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _AddressRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final OrderAddress? address;
  final Color color;

  const _AddressRow({
    required this.icon,
    required this.label,
    required this.address,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final line = address?.displayLine;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                line == null || line.isEmpty ? '-' : line,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PersonRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String name;
  final String? phone;

  const _PersonRow({
    required this.icon,
    required this.label,
    required this.name,
    this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Theme.of(
            context,
          ).colorScheme.onSurface.withValues(alpha: 0.36),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _TwoLine(label: label, value: name, caption: phone),
        ),
      ],
    );
  }
}

class _TwoLine extends StatelessWidget {
  final String label;
  final String value;
  final String? caption;

  const _TwoLine({required this.label, required this.value, this.caption});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.42),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        if (caption != null && caption!.trim().isNotEmpty) ...[
          const SizedBox(height: 1),
          _MutedLine(text: caption!),
        ],
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasized;

  const _InfoRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.48),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value.trim().isEmpty ? '-' : value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: emphasized ? 15 : 13,
                fontWeight: emphasized ? FontWeight.w800 : FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  final OrderItemSummary item;

  const _ItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final total = item.lineTotal == null
        ? item.itemPrice
        : item.lineTotal!.toStringAsFixed(2);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: theme.dividerColor)),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
            ),
            child: Text(
              '${item.quantity}x',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.itemName.isEmpty ? '#${item.item}' : item.itemName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                _MutedLine(
                  text: '${l.unitPrice}: ${_formatAmount(item.itemPrice)}',
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            _formatAmount(total),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color color;

  const _Pill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}

class _MutedLine extends StatelessWidget {
  final String text;

  const _MutedLine({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 12,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.45),
      ),
    );
  }
}

class _SoftDivider extends StatelessWidget {
  const _SoftDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Divider(
        height: 1,
        color: Theme.of(context).dividerColor.withValues(alpha: 0.7),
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

bool _isZeroOrEmpty(String? raw) {
  if (raw == null || raw.trim().isEmpty) return true;
  final parsed = double.tryParse(raw.trim());
  return parsed == null || parsed.abs() < 0.005;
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

String _formatSignedAmount(String? amount) {
  if (amount == null) return '-';
  final trimmed = amount.trim();
  if (trimmed.isEmpty) return '-';
  if (trimmed.startsWith('-')) return _formatAmount(trimmed);
  if (trimmed.startsWith('+')) return '+${_formatAmount(trimmed.substring(1))}';
  final parsed = double.tryParse(trimmed);
  if (parsed != null && parsed > 0) return '+${_formatAmount(trimmed)}';
  return _formatAmount(trimmed);
}

String _formatDateTime(DateTime? date) {
  if (date == null) return '-';
  final local = date.toLocal();
  final day = local.day.toString().padLeft(2, '0');
  final month = local.month.toString().padLeft(2, '0');
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '$day/$month/${local.year} $hour:$minute';
}
