import 'package:flutter/material.dart';

void main() {
  runApp(const CafeGoApp());
}

class CafeGoApp extends StatelessWidget {
  const CafeGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CafeGo Smart Dashboard',
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
        scaffoldBackgroundColor: const Color(0xFFF8F9FD),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

class Product {
  final String name;
  final int price;
  final IconData icon;

  Product({
    required this.name,
    required this.price,
    required this.icon,
  });
}

final List<Product> products = [

  Product(
    name: "Nugget",
    price: 45000,
    icon: Icons.fastfood,
  ),

  Product(
    name: "Bakso",
    price: 32000,
    icon: Icons.ramen_dining,
  ),

  Product(
    name: "Sosis",
    price: 62500,
    icon: Icons.lunch_dining,
  ),

  Product(
    name: "Kentang",
    price: 38500,
    icon: Icons.restaurant,
  ),

  Product(
    name: "Burger",
    price: 48000,
    icon: Icons.lunch_dining,
  ),

  Product(
    name: "Pizza",
    price: 70000,
    icon: Icons.local_pizza,
  ),

  Product(
    name: "Es Teh",
    price: 10000,
    icon: Icons.local_drink,
  ),

  Product(
    name: "Kopi",
    price: 22000,
    icon: Icons.coffee,
  ),

  Product(
    name: "Donat",
    price: 12000,
    icon: Icons.bakery_dining,
  ),

  Product(
    name: "Roti Bakar",
    price: 20000,
    icon: Icons.breakfast_dining,
  ),

  Product(
    name: "Mie Goreng",
    price: 25000,
    icon: Icons.ramen_dining,
  ),

  Product(
    name: "Nasi Goreng",
    price: 35000,
    icon: Icons.restaurant_menu,
  ),
];

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() =>
      _DashboardPageState();
}

class _DashboardPageState
    extends State<DashboardPage> {

  final List<Product> cart = [];

  String searchQuery = '';

  void addToCart(Product product) {

    setState(() {
      cart.add(product);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        backgroundColor:
        const Color(0xFF6C63FF),
        content: Text(
          "${product.name} ditambahkan ke keranjang",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    List<Product> filteredProducts =
    products.where((product) {

      return product.name
          .toLowerCase()
          .contains(
        searchQuery.toLowerCase(),
      );

    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "CafeGo Smart Dashboard",
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(
                    cart: cart,
                  ),
                ),
              );
            },
          ),
        ],
      ),

      body: LayoutBuilder(
            builder:
                (context, constraints) {

              int statsColumns =
              constraints.maxWidth >
                  900
                  ? 4
                  : 2;

              int menuColumns =
              constraints.maxWidth >
                  900
                  ? 6
                  : 2;

              return SingleChildScrollView(
                physics:
                const BouncingScrollPhysics(),

                padding:
                const EdgeInsets.all(
                  16,
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

                  children: [

                  Container(
                  width:
                  double.infinity,

                  padding:
                  const EdgeInsets
                      .all(20),

                  decoration:
                  BoxDecoration(
                    color:
                    const Color(
                        0xFF6C63FF),

                    borderRadius:
                    BorderRadius
                        .circular(
                        20),
                  ),

                  child: const Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      Text(
                        "CafeGo Dashboard",

                        style:
                        TextStyle(
                          color:
                          Colors.white,
                          fontSize:
                          24,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),

                      SizedBox(
                          height: 8),

                      Text(
                        "Ringkasan Penjualan Hari Ini",

                        style:
                        TextStyle(
                          color:
                          Colors
                              .white70,
                        ),
                      ),
                    ],
                  ),
                ),

                    const SizedBox(
                      height: 10,
                    ),

                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      crossAxisCount: statsColumns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,

                      children: const [

                        DashboardCard(
                          icon: Icons.attach_money,
                          title: "Omset",
                          value: "Rp 1,2 Jt",
                        ),

                        DashboardCard(
                          icon: Icons.shopping_cart,
                          title: "Order",
                          value: "152",
                        ),

                        DashboardCard(
                          icon: Icons.coffee,
                          title: "Produk",
                          value: "45",
                        ),

                        DashboardCard(
                          icon: Icons.star,
                          title: "Rating",
                          value: "4.9",
                        ),
                      ],
                    ),

                const SizedBox(
                    height: 20),

                TextField(
                  onChanged:
                      (value) {

                    setState(() {
                      searchQuery =
                          value;
                    });
                  },

                  decoration:
                  InputDecoration(
                    hintText:
                    "Cari menu...",

                    prefixIcon:
                    const Icon(
                      Icons.search,
                    ),

                    border:
                    OutlineInputBorder(
                      borderRadius:
                      BorderRadius
                          .circular(
                          15),
                    ),
                  ),
                ),

                const SizedBox(
                    height: 20),

                const Text(
                  "Grafik Penjualan",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 10),

                const SalesChart(),

                const SizedBox(
                    height: 20),

                const Text(
                  "Produk Terlaris",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 10),

                SizedBox(
                  height: 220,

                  child: ListView(
                    children: const [

                      TopProductTile(
                        rank: "🥇",
                        productName:
                        "Kopi Latte",
                        sold: "120",
                      ),

                      TopProductTile(
                        rank: "🥈",
                        productName:
                        "Burger",
                        sold: "95",
                      ),

                      TopProductTile(
                        rank: "🥉",
                        productName:
                        "Pizza",
                        sold: "87",
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                    height: 20),

                const Text(
                  "Menu CafeGo",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 10),
                    GridView.builder(
                      shrinkWrap: true,

                      physics:
                      const NeverScrollableScrollPhysics(),

                      itemCount:
                      filteredProducts.length,

                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(

                        crossAxisCount:
                        menuColumns,

                        crossAxisSpacing:
                        10,

                        mainAxisSpacing:
                        10,

                        childAspectRatio:
                        0.80,
                      ),

                      itemBuilder:
                          (context, index) {

                        Product product =
                        filteredProducts[index];

                        return ProductCard(
                          product: product,

                          onAdd: () {
                            addToCart(product);
                          },
                        );
                      },
                    ),

                    const SizedBox(
                        height: 30),
                  ],
                ),
              );
                },
        ),
    );
  }
}
class ProductCard
    extends StatelessWidget {

  final Product product;
  final VoidCallback onAdd;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 3,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(15),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(8),

        child: Column(
          children: [

            Expanded(
              child: Container(
                width:
                double.infinity,

                decoration:
                BoxDecoration(
                  color:
                  const Color(
                      0xFFEAE8FF),

                  borderRadius:
                  BorderRadius.circular(
                      12),
                ),

                child: Icon(
                  product.icon,
                  size: 40,
                  color:
                  const Color(
                      0xFF6C63FF),
                ),
              ),
            ),

            const SizedBox(height: 5),

            Text(
              product.name,

              textAlign:
              TextAlign.center,

              style:
              const TextStyle(
                fontSize: 11,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            Text(
              "Rp ${product.price}",

              style:
              const TextStyle(
                color:
                Color(0xFF6C63FF),
                fontSize: 10,
              ),
            ),

            const SizedBox(height: 5),

            SizedBox(
              width:
              double.infinity,

              child:
              ElevatedButton(
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  const Color(
                      0xFFFFD93D),

                  foregroundColor:
                  Colors.black,
                ),

                onPressed: onAdd,

                child:
                const Text(
                  "Tambah",
                  style:
                  TextStyle(
                    fontSize: 10,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class CartScreen extends StatefulWidget {
  final List<Product> cart;

  const CartScreen({
    super.key,
    required this.cart,
  });

  @override
  State<CartScreen> createState() =>
      _CartScreenState();
}

class _CartScreenState
    extends State<CartScreen> {

  double getSubtotal() {
    double total = 0;

    for (var item in widget.cart) {
      total += item.price;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Keranjang Belanja",
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: widget.cart.isEmpty

                ? const Center(
              child: Text(
                "Keranjang masih kosong",
              ),
            )

                : ListView.builder(
              itemCount:
              widget.cart.length,

              itemBuilder:
                  (context, index) {

                Product product =
                widget.cart[index];

                return Card(
                  margin:
                  const EdgeInsets.all(
                      8),

                  child: ListTile(

                    leading:
                    CircleAvatar(
                      backgroundColor:
                      const Color(
                          0xFFEAE8FF),

                      child: Icon(
                        product.icon,
                        color:
                        const Color(
                            0xFF6C63FF),
                      ),
                    ),

                    title:
                    Text(
                      product.name,
                    ),

                    subtitle:
                    Text(
                      "Rp ${product.price}",
                    ),

                    trailing:
                    IconButton(
                      icon:
                      const Icon(
                        Icons.delete,
                        color:
                        Colors.red,
                      ),

                      onPressed:
                          () {

                        setState(() {

                          widget.cart
                              .removeAt(
                              index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding:
            const EdgeInsets.all(
                16),

            decoration:
            const BoxDecoration(
              color: Colors.white,

              boxShadow: [
                BoxShadow(
                  color:
                  Colors.black12,
                  blurRadius: 5,
                ),
              ],
            ),

            child: Column(
              children: [

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,

                  children: [

                    const Text(
                      "Subtotal",

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    Text(
                      "Rp ${getSubtotal().toStringAsFixed(0)}",

                      style:
                      const TextStyle(
                        fontSize: 18,
                        color:
                        Color(0xFF6C63FF),
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height: 15),

                SizedBox(
                  width:
                  double.infinity,

                  child:
                  ElevatedButton(
                    style:
                    ElevatedButton
                        .styleFrom(
                      backgroundColor:
                      const Color(
                          0xFF6C63FF),

                      foregroundColor:
                      Colors.white,
                    ),

                    onPressed:
                    widget.cart.isEmpty
                        ? null
                        : () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              CheckoutScreen(
                                cart:
                                widget
                                    .cart,
                              ),
                        ),
                      );
                    },

                    child:
                    const Text(
                      "Checkout",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class CheckoutScreen extends StatefulWidget {
  final List<Product> cart;

  const CheckoutScreen({
    super.key,
    required this.cart,
  });

  @override
  State<CheckoutScreen> createState() =>
      _CheckoutScreenState();
}

class _CheckoutScreenState
    extends State<CheckoutScreen> {

  final TextEditingController
  promoController =
  TextEditingController();

  String paymentMethod = "QRIS";

  bool discountActive = false;

  double getSubtotal() {
    double total = 0;

    for (var item in widget.cart) {
      total += item.price;
    }

    return total;
  }

  double getTax() {
    return getSubtotal() * 0.10;
  }

  double getDiscount() {
    if (discountActive) {
      return getSubtotal() * 0.10;
    }
    return 0;
  }

  double getGrandTotal() {
    return getSubtotal() +
        getTax() -
        getDiscount();
  }

  void applyPromo() {

    if (promoController.text
        .toUpperCase() ==
        "HEMAT10") {

      setState(() {
        discountActive = true;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Voucher berhasil digunakan",
          ),
        ),
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Voucher tidak valid",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Checkout",
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(
              "Ringkasan Pembayaran",
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                title:
                const Text("Subtotal"),
                trailing: Text(
                  "Rp ${getSubtotal().toStringAsFixed(0)}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                title:
                const Text("Pajak 10%"),
                trailing: Text(
                  "Rp ${getTax().toStringAsFixed(0)}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                title:
                const Text("Diskon"),
                trailing: Text(
                  "Rp ${getDiscount().toStringAsFixed(0)}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                title: const Text(
                  "Total",
                  style: TextStyle(
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
                trailing: Text(
                  "Rp ${getGrandTotal().toStringAsFixed(0)}",
                  style:
                  const TextStyle(
                    color:
                    Color(0xFF6C63FF),
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Voucher Promo",
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller:
                    promoController,
                    decoration:
                    const InputDecoration(
                      hintText:
                      "HEMAT10",
                      border:
                      OutlineInputBorder(),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed:
                  applyPromo,
                  child:
                  const Text(
                    "Gunakan",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "Metode Pembayaran",
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            RadioListTile<String>(
              value: "QRIS",
              groupValue:
              paymentMethod,
              title:
              const Text("QRIS"),
              onChanged: (value) {
                setState(() {
                  paymentMethod =
                  value!;
                });
              },
            ),

            RadioListTile<String>(
              value: "Cash",
              groupValue:
              paymentMethod,
              title:
              const Text("Cash"),
              onChanged: (value) {
                setState(() {
                  paymentMethod =
                  value!;
                });
              },
            ),

            RadioListTile<String>(
              value: "Debit",
              groupValue:
              paymentMethod,
              title:
              const Text("Debit"),
              onChanged: (value) {
                setState(() {
                  paymentMethod =
                  value!;
                });
              },
            ),

            RadioListTile<String>(
              value: "E-Wallet",
              groupValue:
              paymentMethod,
              title:
              const Text(
                  "E-Wallet"),
              onChanged: (value) {
                setState(() {
                  paymentMethod =
                  value!;
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width:
              double.infinity,
              child:
              ElevatedButton(
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  const Color(
                      0xFF6C63FF),
                  foregroundColor:
                  Colors.white,
                ),
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ReportScreen(
                            cart:
                            widget.cart,
                            paymentMethod:
                            paymentMethod,
                            total:
                            getGrandTotal(),
                          ),
                    ),
                  );
                },
                child: const Text(
                  "Lanjut ke Laporan",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class ReportScreen extends StatelessWidget {
  final List<Product> cart;
  final String paymentMethod;
  final double total;

  const ReportScreen({
    super.key,
    required this.cart,
    required this.paymentMethod,
    required this.total,
  });

  int getTotalItems() {
    return cart.length;
  }

  double getAveragePrice() {
    if (cart.isEmpty) return 0;

    double sum = 0;

    for (var item in cart) {
      sum += item.price;
    }

    return sum / cart.length;
  }

  Product getMostExpensive() {
    Product expensive = cart.first;

    for (var item in cart) {
      if (item.price > expensive.price) {
        expensive = item;
      }
    }

    return expensive;
  }

  Product getCheapest() {
    Product cheapest = cart.first;

    for (var item in cart) {
      if (item.price < cheapest.price) {
        cheapest = item;
      }
    }

    return cheapest;
  }

  @override
  Widget build(BuildContext context) {

    Product expensive =
    getMostExpensive();

    Product cheapest =
    getCheapest();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Laporan Belanja",
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(
              "Ringkasan Belanja",
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading:
                const Icon(
                  Icons.shopping_bag,
                ),
                title: const Text(
                  "Jumlah Produk",
                ),
                trailing: Text(
                  "${getTotalItems()}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                const Icon(
                  Icons.payments,
                ),
                title: const Text(
                  "Total Belanja",
                ),
                trailing: Text(
                  "Rp ${total.toStringAsFixed(0)}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                const Icon(
                  Icons.calculate,
                ),
                title: const Text(
                  "Rata-rata Harga",
                ),
                trailing: Text(
                  "Rp ${getAveragePrice().toStringAsFixed(0)}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                Icon(
                  expensive.icon,
                ),
                title: const Text(
                  "Produk Termahal",
                ),
                subtitle: Text(
                  expensive.name,
                ),
                trailing: Text(
                  "Rp ${expensive.price}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                Icon(
                  cheapest.icon,
                ),
                title: const Text(
                  "Produk Termurah",
                ),
                subtitle: Text(
                  cheapest.name,
                ),
                trailing: Text(
                  "Rp ${cheapest.price}",
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width:
              double.infinity,

              padding:
              const EdgeInsets
                  .all(16),

              decoration:
              BoxDecoration(
                color:
                const Color(
                    0xFFEAE8FF),

                borderRadius:
                BorderRadius
                    .circular(15),
              ),

              child: Text(
                "Anda membeli ${getTotalItems()} produk dengan total Rp ${total.toStringAsFixed(0)}.\n\nProduk termahal adalah ${expensive.name} dan produk termurah adalah ${cheapest.name}.",

                style:
                const TextStyle(
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width:
              double.infinity,

              child:
              ElevatedButton(
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  const Color(
                      0xFF6C63FF),

                  foregroundColor:
                  Colors.white,
                ),

                onPressed: () {

                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                          SuccessScreen(
                            paymentMethod:
                            paymentMethod,
                            total: total,
                          ),
                    ),
                  );
                },

                child:
                const Text(
                  "Selesaikan Pesanan",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class SuccessScreen extends StatelessWidget {
  final String paymentMethod;
  final double total;

  const SuccessScreen({
    super.key,
    required this.paymentMethod,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {

    String orderNumber = "CG24001";

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pesanan Berhasil",
        ),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 120,
              ),

              const SizedBox(height: 20),

              const Text(
                "Pesanan Berhasil",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Card(
                elevation: 3,

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      15),
                ),

                child: Padding(
                  padding:
                  const EdgeInsets
                      .all(16),

                  child: Column(
                    children: [

                      ListTile(
                        leading:
                        const Icon(
                          Icons.receipt,
                        ),

                        title:
                        const Text(
                          "Nomor Pesanan",
                        ),

                        trailing:
                        Text(
                          orderNumber,
                        ),
                      ),

                      const Divider(),

                      ListTile(
                        leading:
                        const Icon(
                          Icons.payment,
                        ),

                        title:
                        const Text(
                          "Metode",
                        ),

                        trailing:
                        Text(
                          paymentMethod,
                        ),
                      ),

                      const Divider(),

                      ListTile(
                        leading:
                        const Icon(
                          Icons.attach_money,
                        ),

                        title:
                        const Text(
                          "Total",
                        ),

                        trailing:
                        Text(
                          "Rp ${total.toStringAsFixed(0)}",
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Terima kasih telah berbelanja di CafeGo ☕",
                textAlign:
                TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width:
                double.infinity,

                child:
                ElevatedButton(
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    const Color(
                        0xFF6C63FF),

                    foregroundColor:
                    Colors.white,
                  ),

                  onPressed: () {

                    Navigator.pushAndRemoveUntil(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                        const DashboardPage(),
                      ),

                          (route) => false,
                    );
                  },

                  child:
                  const Text(
                    "Kembali ke Beranda",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class DashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const DashboardCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(15),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(12),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              size: 35,
              color:
              const Color(
                  0xFF6C63FF),
            ),

            const SizedBox(height: 8),

            Text(
              value,

              style:
              const TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            Text(title),
          ],
        ),
      ),
    );
  }
}
class SalesChart extends StatelessWidget {
  const SalesChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 200,

      padding:
      const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(
            15),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.end,

        mainAxisAlignment:
        MainAxisAlignment
            .spaceEvenly,

        children: [

          _bar(80, "Sen"),
          _bar(110, "Sel"),
          _bar(90, "Rab"),
          _bar(140, "Kam"),
          _bar(120, "Jum"),
          _bar(160, "Sab"),
          _bar(180, "Min"),
        ],
      ),
    );
  }

  Widget _bar(
      double height,
      String label) {

    return Column(
      mainAxisAlignment:
      MainAxisAlignment.end,

      children: [

        Container(
          width: 25,
          height: height,

          decoration:
          BoxDecoration(
            color:
            const Color(
                0xFF6C63FF),

            borderRadius:
            BorderRadius
                .circular(8),
          ),
        ),

        const SizedBox(height: 5),

        Text(label),
      ],
    );
  }
}
class TopProductTile
    extends StatelessWidget {

  final String rank;
  final String productName;
  final String sold;

  const TopProductTile({
    super.key,
    required this.rank,
    required this.productName,
    required this.sold,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      child: ListTile(

        leading: Text(
          rank,

          style:
          const TextStyle(
            fontSize: 24,
          ),
        ),

        title:
        Text(productName),

        subtitle:
        Text(
          "$sold terjual",
        ),
      ),
    );
  }
}
