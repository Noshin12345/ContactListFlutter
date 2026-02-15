import 'package:flutter/material.dart';
import 'package:flutter_14/widget/buildsummary.dart';

class MoneyManagement extends StatefulWidget {
  const MoneyManagement({super.key});

  @override
  State<MoneyManagement> createState() => _MoneyManagementState();
}

class _MoneyManagementState extends State<MoneyManagement>
    with SingleTickerProviderStateMixin {

  late TabController tabController;

  List<Map<String, dynamic>> earnings = [];
  List<Map<String, dynamic>> expenses = [];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  bool isEarning = true;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  /// FAB → option sheet
  void openAddOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_upward),
                label: const Text('Add Earning',
                style: TextStyle(),),
                onPressed: () {
                  Navigator.pop(context);
                  openForm(true);
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_downward),
                label: const Text('Add Expense'),
                onPressed: () {
                  Navigator.pop(context);
                  openForm(false);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  /// Form sheet
  void openForm(bool earning) {
    isEarning = earning;
    titleController.clear();
    amountController.clear();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 15,
            right: 15,
            top: 15,
            bottom: MediaQuery.of(context).viewInsets.bottom + 15,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                earning ? 'Add Earning' : 'Add Expense',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Amount'),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: addItem,
                child: const Text('Add'),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Add item
  void addItem() {
    if (titleController.text.isEmpty ||
        amountController.text.isEmpty) return;

    setState(() {
      final item = {
        'title': titleController.text,
        'amount': amountController.text,
        'date': DateTime.now().toString().split(' ')[0],
      };

      if (isEarning) {
        earnings.add(item);
      } else {
        expenses.add(item);
      }
    });

    Navigator.pop(context);
  }

  int getTotal(List<Map<String, dynamic>> list) {
    int total = 0;
    for (var item in list) {
      total += int.parse(item['amount']);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Money Management'),
        bottom: TabBar(
          controller: tabController,
          tabs: const [
            Tab(text: 'Earning'),
            Tab(text: 'Expense'),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openAddOptions,
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [

            /// Summary cards
            Row(
              children: [
                Expanded(
                  child: BuildSummary(
                    title: 'Earning',
                    amount: getTotal(earnings).toString(),
                    cardColor: Colors.green,
                  ),
                ),
                Expanded(
                  child: BuildSummary(
                    title: 'Expense',
                    amount: getTotal(expenses).toString(),
                    cardColor: Colors.red,
                  ),
                ),
                Expanded(
                  child: BuildSummary(
                    title: 'Balance',
                    amount:
                    (getTotal(earnings) - getTotal(expenses)).toString(),
                    cardColor: Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Expanded(
              child: TabBarView(
                controller: tabController,
                children: [
                  buildList(earnings, Colors.green, Icons.arrow_upward),
                  buildList(expenses, Colors.red, Icons.arrow_downward),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildList(
      List<Map<String, dynamic>> items,
      Color color,
      IconData icon,
      ) {
    if (items.isEmpty) {
      return const Center(child: Text('No data'));
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (_, index) {
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: color,
              child: Icon(icon, color: Colors.white),
            ),
            title: Text(items[index]['title']),
            subtitle: Text(items[index]['date']),
            trailing: Text(
              items[index]['amount'],
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}
