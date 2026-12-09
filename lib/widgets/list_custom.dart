import 'package:doggos_tpv/models/product_response.dart';
import 'package:doggos_tpv/widgets/add_product.dart';
import 'package:flutter/material.dart';

class ListCustom extends StatelessWidget {
  final String image;
  final String titleProduct;
  final String subtitleProduct;
  final String? trailing;
  final VoidCallback? onTap;
  final Product product;

  const ListCustom({
    super.key,
    required this.image,
    required this.titleProduct,
    required this.subtitleProduct,
    this.trailing,
    this.onTap,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        width: 60,
        height: 60,
        child: Image.network(
          image,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) =>
              const Icon(Icons.image_not_supported_outlined),
        ),
      ),
      title: Text(titleProduct),
      subtitle: Text(subtitleProduct),
      trailing: AddProduct(product: product),
      onTap: onTap,
    );
  }
}
