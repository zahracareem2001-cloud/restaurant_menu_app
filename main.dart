import 'package:flutter/material.dart';

void main() {
  runApp(const FoodApp());
}

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Ordering App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const MenuPage(),
    );
  }
}

   //MENU PAGE

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  final List<MenuItem> menuItems = const [
    MenuItem('Chicken Noodles', 'Spicy & tasty', 29.05),
    MenuItem('Veg Fried Rice', 'Healthy choice', 24.00),
    MenuItem('Chicken Burger', 'Juicy & crispy', 35.00),
    MenuItem('Cheese Pizza', 'Loaded with cheese', 45.00),
    MenuItem('Pasta Alfredo', 'Creamy delight', 32.00),
    MenuItem('French Fries', 'Crispy snack', 15.00),
    MenuItem('Chicken Shawarma', 'Middle eastern flavour', 34.00),
    MenuItem('Grilled Chicken', 'Protein rich', 40.00),
    MenuItem('Chocolate Milkshake', 'Sweet & cold', 18.00),
    MenuItem('Fresh Lime Juice', 'Refreshing drink', 10.00),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🍽️ Restaurant Menu', style: TextStyle(color: Color.fromARGB(255, 20, 12, 12), fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 168, 125, 110),
        
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          return MenuButton(item: menuItems[index]);
        },
      ),
    );
  }
}

class MenuItem {
  final String name;
  final String desc;
  final double price;

  const MenuItem(this.name, this.desc, this.price);
}

   //MENU BUTTON


class MenuButton extends StatelessWidget {
  final MenuItem item;
  const MenuButton({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: const Color(0xFFFFF3E0), // French fries soft color
        borderRadius: BorderRadius.circular(16),
        elevation: 4,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          splashColor: Colors.orange.withOpacity(0.3),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => OrderPage(item: item),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.desc,
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
                Text(
                  '\$${item.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

   //ORDER PAGE

class OrderPage extends StatefulWidget {
  final MenuItem item;
  const OrderPage({super.key, required this.item});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int quantity = 1;
  String size = 'Medium';
  bool extraCheese = false;
  bool spicy = false;

  final addressCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final noteCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📝 Order Details'),backgroundColor:const Color.fromARGB(255, 168, 125, 110) ,),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.item.name,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Row(
              children: [
                const Text('Quantity:'),
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    if (quantity > 1) setState(() => quantity--);
                  },
                ),
                Text(quantity.toString()),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => setState(() => quantity++),
                ),
              ],
            ),

            const Text('Select Size'),
            DropdownButton<String>(
              value: size,
              items: ['Small', 'Medium', 'Large']
                  .map((e) =>
                      DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => size = v!),
            ),

            CheckboxListTile(
              title: const Text('Extra Cheese'),
              value: extraCheese,
              onChanged: (v) => setState(() => extraCheese = v!),
            ),
            CheckboxListTile(
              title: const Text('Extra Spicy'),
              value: spicy,
              onChanged: (v) => setState(() => spicy = v!),
            ),

            const Divider(),

            TextField(
              controller: addressCtrl,
              decoration:
                  const InputDecoration(labelText: 'Delivery Address'),
            ),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration:
                  const InputDecoration(labelText: 'Phone Number'),
            ),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(
                labelText: 'Note for Delivery Partner',
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text('Confirm Order'),
                onPressed: () {
                  if (addressCtrl.text.isEmpty ||
                      phoneCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            'Please fill delivery address & phone'),
                      ),
                    );
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const OrderConfirmedPage(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//CONFIRMATION PAGE

class OrderConfirmedPage extends StatelessWidget {
  const OrderConfirmedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.check_circle,
                  size: 90, color: Colors.green),
              SizedBox(height: 20),
              Text(
                'Order Confirmed 🎉',
                style:
                    TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'We are preparing your delicious food 🍳\n'
                'Our delivery partner will reach you on time 🚴‍♂️\n\n'
                'Thank you for ordering with us ❤️',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
