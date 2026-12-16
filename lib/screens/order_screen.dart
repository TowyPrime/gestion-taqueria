import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/models/pedido.dart';
import 'package:gestion_taqueria_lety/services/order_service.dart';
import 'package:gestion_taqueria_lety/utils/action_helper.dart';
import 'package:gestion_taqueria_lety/utils/constants.dart';
import 'package:gestion_taqueria_lety/widgets/advice_banner.dart';
import 'package:gestion_taqueria_lety/widgets/error_screen.dart';
import 'package:gestion_taqueria_lety/widgets/list_panel_pedidos.dart';
import 'package:gestion_taqueria_lety/widgets/order_card.dart';
import 'package:gestion_taqueria_lety/widgets/details_panel_pedido.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  String? selectedOrderId;
  int _cambiosEnCurso = 0;

  final OrderService _orderService = OrderService();
  late final Stream<QuerySnapshot> _ordersStream;

  @override
  void initState() {
    super.initState();
    _ordersStream = FirebaseFirestore.instance
        .collection('orders')
        .where('status', whereIn: estadosDeCocina)
        .orderBy('createdAt')
        .snapshots(includeMetadataChanges: true);
  }

  Future<void> _handleStatusChange(
    Pedido pedidoSeleccionado,
    String nuevoEstado,
  ) async {
    setState(() {
      _cambiosEnCurso++;
    });

    try {
      await ActionHelper.runWithFeedback(
        context,
        action: () async {
          await _orderService.cambiarEstadoPedido(
            orderId: pedidoSeleccionado.id,
            nuevoEstado: nuevoEstado,
          );
        },
        successMessage: 'Estado cambiado con éxito a: $nuevoEstado',
        errorMessage: 'Error al intentar cambiar estado',
      );
    } finally {
      if (mounted) {
        setState(() {
          _cambiosEnCurso--;
        });
      }
    }
  }

  Widget _buildDesktopLayout(List<Pedido> pedidos) {
    final effectiveSelectedId =
        selectedOrderId != null && pedidos.any((p) => p.id == selectedOrderId)
        ? selectedOrderId!
        : pedidos.first.id;

    final pedidoSeleccionado = pedidos.firstWhere(
      (p) => p.id == effectiveSelectedId,
    );

    return Row(
      children: [
        SizedBox(
          width: widthList,
          child: ListPanelPedidos(
            pedidos: pedidos,
            selectedOrderId: effectiveSelectedId,
            onOrderSelected: (orderId) =>
                setState(() => selectedOrderId = orderId),
          ),
        ),
        const VerticalDivider(width: 1, thickness: 1),
        Expanded(
          child: DetailsPanelPedido(
            pedidoSeleccionado: pedidoSeleccionado,
            onStatusChanged: (nuevoEstado) =>
                _handleStatusChange(pedidoSeleccionado, nuevoEstado),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(List<Pedido> pedidos) {
    return ListView.builder(
      itemCount: pedidos.length,
      itemBuilder: (context, index) {
        final pedido = pedidos[index];
        return OrderCard(pedido: pedido);
      },
    );
  }

  Widget _buildOrdersContent(
    BuildContext context,
    AsyncSnapshot<QuerySnapshot> snapshot,
  ) {
    if (snapshot.hasError) {
      debugPrint('Error al cargar los pedidos: ${snapshot.error}');
      return const ErrorScreen(errorMessage: 'Error al cargar los pedidos');
    }

    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    final isFromCache = snapshot.data!.metadata.isFromCache;
    final orders = snapshot.data!.docs;
    final pedidos = orders.map(Pedido.fromFirestore).toList();

    return Column(
      children: [
        if (isFromCache)
          const AdviceBanner(
            message: 'Sin conexión: los pedidos mostrados puede que no estén actualizados',
            backgroundColor: Colors.redAccent,
            icon: Icons.wifi_off,
          ),
        Expanded(
          child: pedidos.isEmpty
              ? const Center(child: Text('No hay pedidos disponibles'))
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final useSplitLayout = constraints.maxWidth >= widthDesign;

                    return useSplitLayout
                        ? _buildDesktopLayout(pedidos)
                        : _buildMobileLayout(pedidos);
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_cambiosEnCurso > 0)
          AdviceBanner(
            message: 'Enviando $_cambiosEnCurso cambio(s)',
            isLoading: true,
          ),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _ordersStream,
            builder: _buildOrdersContent,
          ),
        ),
      ],
    );
  }
}
