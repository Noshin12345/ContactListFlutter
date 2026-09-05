import 'package:flutter/material.dart';
import '../model/ProductModel.dart';
import 'product_controller.dart';


class Crud extends StatefulWidget {
  const Crud({super.key});

  @override
  State<Crud> createState() => _CrudState();
}

class _CrudState extends State<Crud> {

  ProductController productController = ProductController();

  Future fetchData() async {
    await productController.getProducts();
    if (mounted) {
      setState(() {});
    }
  }

  productDialog(bool isUpdate, {Data? data}) {

    TextEditingController productNameController = TextEditingController();
    TextEditingController productIMGController = TextEditingController();
    TextEditingController productQTYController = TextEditingController();
    TextEditingController productUnitPriceController = TextEditingController();
    TextEditingController productTotalPriceController = TextEditingController();

    if (isUpdate) {
      productNameController.text = data!.productName.toString();
      productIMGController.text = data.img.toString();
      productQTYController.text = data.qty.toString();
      productUnitPriceController.text = data.unitPrice.toString();
      productTotalPriceController.text = data.totalPrice.toString();
    }

    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(isUpdate ? "Update Product" : "Add Product"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
                  controller: productNameController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: productIMGController,
                  decoration: const InputDecoration(labelText: "Image URL"),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: productQTYController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "QTY"),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: productUnitPriceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Unit Price"),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: productTotalPriceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Total Price"),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [

                    TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel")),

                    ElevatedButton(
                        onPressed: () async {

                          if (isUpdate) {

                            await productController.updateProducts(
                                data!.sId.toString(),
                                Data(
                                  productName: productNameController.text,
                                  img: productIMGController.text,
                                  qty: int.parse(productQTYController.text),
                                  unitPrice: int.parse(productUnitPriceController.text),
                                  totalPrice: int.parse(productTotalPriceController.text),
                                ));

                          } else {

                            await productController.createProducts(
                                Data(
                                  productName: productNameController.text,
                                  img: productIMGController.text,
                                  qty: int.parse(productQTYController.text),
                                  unitPrice: int.parse(productUnitPriceController.text),
                                  totalPrice: int.parse(productTotalPriceController.text),
                                ));
                          }

                          await fetchData();
                          Navigator.pop(context);
                        },
                        child: const Text("Submit")),
                  ],
                )
              ],
            ),
          ),
        ));
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product CRUD"),
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(10),

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            childAspectRatio: 0.65),

        itemCount: productController.products.length,

        itemBuilder: (context, index) {

          final item = productController.products[index];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(8),

              child: Column(
                children: [

                  SizedBox(
                    height: 140,
                    child: Image.network(
                      item.img.toString(),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.image_not_supported);
                      },
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    item.productName.toString(),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),

                  Text("Price : ${item.unitPrice}"),

                  const SizedBox(height: 5),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        onPressed: () {
                          productDialog(true, data: item);
                        },
                        icon: const Icon(Icons.edit, color: Colors.orange),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialog(false);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}