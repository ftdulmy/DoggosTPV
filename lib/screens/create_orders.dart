
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pedidos',
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'Arial',
      ),
      home: const MenuScreen(),
    );
  }
}

class Product {
  final String name;
  final String description;
  final double price;
  int quantity;

  Product({
    required this.name,
    required this.description,
    required this.price,
    this.quantity = 0,
  });
}

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {

  final Color orange = const Color(0xFFFF781F);
  final Color borderOrange = const Color(0xFFE99A53);

  final List<Product> products = List.generate(
    10,
    (index) => Product(
      name: 'Nombre',
      description: 'Descripción',
      price: 0.0,
    ),
  );

  double get total {
    double sum = 0;
    for (var product in products) {
      sum += product.price * product.quantity;
    }
    return sum;
  }

  void addProduct(int index) {
    setState(() {
      products[index].quantity++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD1DCE2),

      body: SafeArea(
        child: Column(
          children: [

            // ENCABEZADO SUPERIOR
            Container(
              height: 20,
              width: double.infinity,
              color: const Color(0xFFC6D0D6),
            ),

            // CONTENIDO PRINCIPAL
            Expanded(
              child: Container(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [

                    // INFORMACIÓN DEL PEDIDO
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.fromLTRB(7, 10, 7, 5),
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: borderOrange,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text(
                            '#0000',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),

                          const Text(
                            'Juan Perez',
                            style: TextStyle(fontSize: 11),
                          ),

                          const SizedBox(height: 9),

                          const Text(
                            'Total:',
                            style: TextStyle(
                              fontSize: 9,
                              fontStyle: FontStyle.italic,
                            ),
                          ),

                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // LISTA DE PRODUCTOS
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.fromLTRB(7, 0, 7, 5),
                        itemCount: products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 6,
                          mainAxisSpacing: 6,
                          childAspectRatio: 1.65,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];

                          return Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: borderOrange,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                Text(
                                  product.name,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                Text(
                                  product.description,
                                  style: const TextStyle(
                                    fontSize: 10,
                                  ),
                                ),

                                const Spacer(),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                  children: [

                                    Text(
                                      '\$${product.price.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),

                                    InkWell(
                                      onTap: () => addProduct(index),
                                      borderRadius:
                                          BorderRadius.circular(30),
                                      child: Container(
                                        width: 27,
                                        height: 27,
                                        decoration: BoxDecoration(
                                          color: orange,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.add,
                                          color: Colors.white,
                                          size: 23,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                if (product.quantity > 0)
                                  Text(
                                    'Cantidad: ${product.quantity}',
                                    style: const TextStyle(
                                      fontSize: 9,
                                      color: Colors.black54,
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BARRA DE NAVEGACIÓN INFERIOR
            Container(
              height: 42,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              color: orange,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.restaurant,
                      color: Colors.white,
                      size: 23,
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.add_circle,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.egg_alt,
                      color: Colors.white,
                      size: 23,
                    ),
                  ),
                ],
              ),
            ),

            // ESPACIO INFERIOR
            Container(
              height: 20,
              width: double.infinity,
              color: const Color(0xFFC6D0D6),
            ),
          ],
        ),
      ),
    );
  }
}
