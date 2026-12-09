import 'package:doggos_tpv/models/order_response.dart';
import 'package:doggos_tpv/providers/orders_provider.dart';
import 'package:doggos_tpv/screens/order_detail_popup.dart';
import 'package:doggos_tpv/services/orders_service.dart';
import 'package:doggos_tpv/widgets/order_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrdersScreen extends StatefulWidget {
  final OrderDetailService orderDetailService;
  const OrdersScreen({super.key, required this.orderDetailService});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final List<OrderStatus> statuses = [
    OrderStatus.preparing,
    OrderStatus.ready,
    OrderStatus.delivered,
  ];

  final Map<OrderStatus, String> statusNames = {
    OrderStatus.preparing: 'En preparación',
    OrderStatus.ready: 'Listo para servir',
    OrderStatus.delivered: 'Entregado',
  };

  void showOrderDetails(Order order) {
    showDialog<void>(
      context: context,
      builder: (context) => OrdenPopup(
        numeroOrden: order.id,
        nombreCliente: order.customerName,
        productos: order.orderDetails,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<OrdersProvider>().loadOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: SafeArea(
        child: Consumer<OrdersProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading && provider.orders.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.loadError != null && provider.orders.isEmpty) {
              return Center(child: Text('Error: ${provider.loadError}'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: statuses.length,
              itemBuilder: (context, index) {
                final status = statuses[index];

                final filteredOrders = provider.orders
                    .where((order) => order.status == status)
                    .toList();

                return OrderList(
                  title: statusNames[status]!,
                  status: status,
                  orders: filteredOrders,
                  onMoveOrder: provider.moveOrder,
                  onTapOrder: showOrderDetails,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
