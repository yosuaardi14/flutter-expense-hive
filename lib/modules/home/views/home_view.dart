import 'package:flutter/material.dart';
import 'package:flutter_expense_app/modules/base/widgets/base_app_bar.dart';
import 'package:flutter_expense_app/modules/base/widgets/base_drawer.dart';
import 'package:flutter_expense_app/modules/home/controllers/home_controller.dart';
import 'package:flutter_expense_app/utils/global_functions.dart';
import 'package:get/get.dart';

import '../../../models/expense.dart';
import '../../../utils/constant.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BaseAppBar(titleText: "Beranda"),
      drawer: const BaseDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          spacing: 5,
                          children: [
                            Text(Constant.saldo),
                            Icon(Icons.account_balance_wallet),
                            Obx(() {
                              final balance = controller.totalBalance.value;
                              return Text(
                                GF.rupiahFormat(balance, symbol: "Rp"),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: balance > 0
                                      ? Colors.green
                                      : balance == 0
                                      ? Colors.amber
                                      : Colors.redAccent,
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      SizedBox(height: 50, child: VerticalDivider()),
                      Expanded(
                        child: Column(
                          spacing: 5,
                          children: [
                            Text(Constant.pemasukan),
                            Icon(Icons.arrow_downward),
                            Obx(
                              () => Text(
                                GF.rupiahFormat(
                                  controller.totalIncomes.value,
                                  symbol: "Rp",
                                ),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 50, child: VerticalDivider()),
                      Expanded(
                        child: Column(
                          spacing: 5,
                          children: [
                            Text(Constant.pengeluaran),
                            Icon(Icons.arrow_upward),
                            Obx(
                              () => Text(
                                GF.rupiahFormat(
                                  controller.totalExpenses.value,
                                  symbol: "Rp",
                                ),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Sisa Anggaran - ${Constant.dropdownMonthOnly[controller.month.value]} ${controller.year.value}",
                  ),
                  // const SizedBox(height: 5),
                  Obx(
                    () => Text(
                      GF.rupiahFormat(
                        controller.remainderBudget.value,
                        symbol: "Rp",
                      ),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: (controller.percentageBudget.value) <= 0.5
                            ? Colors.green
                            : (controller.percentageBudget.value) <= 1.0
                            ? Colors.amber
                            : Colors.redAccent,
                      ),
                    ),
                  ),
                  Obx(
                    () => LinearProgressIndicator(
                      value: controller.percentageBudget.value,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(5),
                      color: (controller.percentageBudget.value) <= 0.5
                          ? Colors.green
                          : (controller.percentageBudget.value) <= 1.0
                          ? Colors.amber
                          : Colors.redAccent,
                      backgroundColor: Colors.purple.shade200,
                    ),
                  ),
                  Obx(
                    () => Text(
                      "${GF.rupiahFormat(controller.totalExpenses.value, symbol: "Rp")} / ${GF.rupiahFormat(controller.totalBudgets.value, symbol: "Rp")}",
                    ),
                  ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     // Icon(Icons.arrow_upward),
                  //     Expanded(
                  //       child: Column(
                  //         spacing: 5,
                  //         children: [
                  //           // Text(Constant.expense),
                  //           Text(
                  //             GF.rupiahFormat(
                  //               controller.totalExpense.value,
                  //               symbol: "Rp",
                  //             ),
                  //             style: TextStyle(
                  //               // fontSize: 20,
                  //               // fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //     // const SizedBox.shrink(),
                  //     SizedBox(height: 15, child: VerticalDivider()),
                  //     // const SizedBox.shrink(),
                  //     Expanded(
                  //       child: Column(
                  //         spacing: 5,
                  //         children: [
                  //           // Text(Constant.budget),
                  //           Text(
                  //             GF.rupiahFormat(
                  //               controller.totalBudget.value,
                  //               symbol: "Rp",
                  //             ),
                  //             style: TextStyle(
                  //               // fontSize: 20,
                  //               // fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //     // Icon(Icons.account_balance_wallet_outlined),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
          //   child: Card(
          //     child: Obx(
          //       () => Column(
          //         spacing: 10,
          //         children: [
          //           Padding(
          //             padding: const EdgeInsets.only(top: 10.0),
          //             child: Text(
          //               "Total Budget - ${Constant.dropdownMonthOnly[controller.month.value]} ${controller.year.value}",
          //               style: TextStyle(fontWeight: FontWeight.bold),
          //             ),
          //           ),
          //           LinearProgressIndicator(
          //             value: controller.percentageBudget.value,
          //             minHeight: 10,
          //             borderRadius: BorderRadius.circular(5),
          //             color: (controller.percentageBudget.value) <= 0.5
          //                 ? Colors.green
          //                 : (controller.percentageBudget.value) <= 1.0
          //                 ? Colors.amber
          //                 : Colors.redAccent,
          //             backgroundColor: Colors.purple.shade200,
          //           ),
          //           Text(
          //             "${GF.rupiahFormat(controller.totalExpense.value, symbol: "Rp")} / ${GF.rupiahFormat(controller.totalBudget.value, symbol: "Rp")}",
          //           ),
          //           Padding(
          //             padding: const EdgeInsets.only(bottom: 10.0),
          //             child: Text(
          //               "(Sisa: ${GF.rupiahFormat(controller.remainderBudget.value, symbol: "Rp")})",
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
          // SizedBox(
          //   width: double.infinity,
          //   child: Obx(
          //     () => Card(
          //       child: SegmentedButton(
          //         style: ButtonStyle(),
          //         segments: [
          //           ButtonSegment(value: 0, label: Text("Hari Ini")),
          //           ButtonSegment(value: 1, label: Text("Minggu Ini")),
          //           ButtonSegment(value: 2, label: Text("Bulan Ini")),
          //           // ButtonSegment(value: 3, label: Text("Year")),
          //         ],
          //         selected: controller.periodIndex(),
          //         onSelectionChanged: (val) {
          //           controller.onChangePeriod(val);
          //           controller.listDataA();
          //         },
          //         multiSelectionEnabled: false,
          //         showSelectedIcon: false,
          //       ),
          //     ),
          //   ),
          // ),

          Text("Filter by Category"),
          Expanded(
            child: Obx(
              () => controller.categoryExpense.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Data tidak ditemukan"),
                      ),
                    )
                  : ListView(
                      children: controller.categoryExpense.entries.indexed.map((
                        e,
                      ) {
                        final index = e.$1 + 1;
                        final category = e.$2.key;
                        final total = controller.calcTotalSpending(e.$2.value);
                        final percentage =
                            total / controller.totalExpenses.value;
                        return Card(
                          child: ListTile(
                            leading: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 12.5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.purple,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                index.toString(),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              spacing: 10,
                              children: [
                                Text(category),
                                Text(GF.rupiahFormat(total, symbol: "Rp")),
                              ],
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 5.0),
                              child: LinearProgressIndicator(
                                value: percentage,
                                minHeight: 10,
                                borderRadius: BorderRadius.circular(5),
                                color: (percentage) <= 0.5
                                    ? Colors.green
                                    : (percentage) <= 1.0
                                    ? Colors.amber
                                    : Colors.redAccent,
                                backgroundColor: Colors.purple.shade200,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
          ),
          // Expanded(
          //   child: GridView.count(
          //     crossAxisCount: 3,
          //     children: controller.categoryExpense.entries.map((e) {
          //       return Card(
          //         child: Column(
          //           children: [
          //             Text(e.key),
          //             Text(
          //               GF.rupiahFormat(
          //                 controller.totalSpend(e.value),
          //                 symbol: "Rp",
          //               ),
          //             ),
          //           ],
          //         ),
          //       );
          //     }).toList(),
          //   ),
          // ),

          Text("Filter by Payment"),
          Expanded(
            child: Obx(
              () => controller.paymentExpense.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Data tidak ditemukan"),
                      ),
                    )
                  : ListView(
                      children: controller.paymentExpense.entries.indexed.map((
                        e,
                      ) {
                        final index = e.$1 + 1;
                        final category = e.$2.key;
                        final total = controller.calcTotalSpending(e.$2.value);
                        final percentage =
                            total / controller.totalExpenses.value;
                        return Card(
                          child: ListTile(
                            leading: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 12.5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.purple,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                index.toString(),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              spacing: 10,
                              children: [
                                Text(category),
                                Text(GF.rupiahFormat(total, symbol: "Rp")),
                              ],
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 5.0),
                              child: LinearProgressIndicator(
                                value: percentage,
                                minHeight: 10,
                                borderRadius: BorderRadius.circular(5),
                                color: (percentage) <= 0.5
                                    ? Colors.green
                                    : (percentage) <= 1.0
                                    ? Colors.amber
                                    : Colors.redAccent,
                                backgroundColor: Colors.purple.shade200,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
          ),
          // Expanded(
          //   child: GridView.count(
          //     crossAxisCount: 3,
          //     children: controller.paymentExpense.entries.map((e) {
          //       return Card(
          //         child: Column(
          //           children: [
          //             Text(e.key),
          //             Text(
          //               GF.rupiahFormat(
          //                 controller.totalSpend(e.value),
          //                 symbol: "Rp",
          //               ),
          //             ),
          //           ],
          //         ),
          //       );
          //     }).toList(),
          //   ),
          // ),

          // Card(
          //   elevation: 3,
          //   child: Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          //     child: Obx(() {
          //       return Column(
          //         children: controller
          //             .totalSpendMap()
          //             .entries
          //             .where((x) => x.key != "List")
          //             .map(
          //               (e) => Row(
          //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                 children: [
          //                   Text(
          //                     "${e.key}: ",
          //                     style: const TextStyle(
          //                       fontWeight: FontWeight.bold,
          //                     ),
          //                   ),
          //                   Text(GF.rupiahFormat(e.value, symbol: 'Rp')),
          //                 ],
          //               ),
          //             )
          //             .toList(),
          //       );
          //     }),
          //   ),
          // ),
          // Text("Menu", style: TextStyle(fontWeight: FontWeight.bold)),
          // Row(
          //   spacing: 5,
          //   children: [
          //     ...controller.menuList.entries.map((e) {
          //       return Expanded(
          //         child: InkWell(
          //           onTap: () {
          //             Get.offNamed(e.value);
          //           },
          //           child: Card(
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadiusGeometry.circular(10),
          //             ),
          //             child: Container(
          //               decoration: BoxDecoration(
          //                 borderRadius: BorderRadius.circular(10),
          //                 shape: BoxShape.rectangle,
          //               ),
          //               height: 100,
          //               child: Column(
          //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
          //                 children: [
          //                   Icon(
          //                     e.key == "Expense"
          //                         ? Icons.attach_money
          //                         : e.key == "Budget"
          //                         ? Icons.account_balance_wallet
          //                         : Icons.settings,
          //                     size: 48,
          //                     color: Colors.purple,
          //                   ),
          //                   Text(e.key),
          //                 ],
          //               ),
          //             ),
          //           ),
          //         ),
          //       );
          //     }),
          //   ],
          // ),
          // Expanded(
          //   child: Obx(
          //     () => controller.currentListBudget.isEmpty
          //         ? ListView(
          //             children: [
          //               Center(
          //                 child: Padding(
          //                   padding: const EdgeInsets.all(8.0),
          //                   child: Text("Data tidak ditemukan"),
          //                 ),
          //               ),
          //             ],
          //           )
          //         : ListView.builder(
          //             scrollDirection: Axis.vertical,
          //             itemCount: controller.currentListBudget().length,
          //             itemBuilder: (context, index) {
          //               Budget budget = controller.currentListBudget[index];
          //               return SizedBox(
          //                 width: 150,
          //                 // height: 100,
          //                 child: Card(
          //                   child: ListTile(
          //                     // tilePadding: EdgeInsets.only(bottom: 5),
          //                     subtitle: Padding(
          //                       padding: const EdgeInsets.only(top: 5.0),
          //                       child: LinearProgressIndicator(
          //                         value: budget.percentage ?? 0.0,
          //                         minHeight: 10,
          //                         borderRadius: BorderRadius.circular(5),
          //                         color: (budget.percentage ?? 0.0) <= 0.5
          //                             ? Colors.green
          //                             : (budget.percentage ?? 0.0) <= 1.0
          //                             ? Colors.amber
          //                             : Colors.redAccent,
          //                         backgroundColor: Colors.purple.shade200,
          //                       ),
          //                     ),
          //                     title: Column(
          //                       mainAxisSize: MainAxisSize.min,
          //                       spacing: 10,
          //                       children: [
          //                         Text(
          //                           "${budget.type} (${budget.period})",
          //                           style: TextStyle(
          //                             fontWeight: FontWeight.bold,
          //                           ),
          //                         ),
          //                         Text(
          //                           "${GF.rupiahFormat(budget.totalExpense ?? 0, symbol: "Rp")} / ${GF.rupiahFormat(budget.amount, symbol: "Rp")}",
          //                         ),
          //                         Text(
          //                           "(Sisa: ${GF.rupiahFormat(budget.remainder ?? 0, symbol: "Rp")})",
          //                         ),
          //                       ],
          //                     ),
          //                     // children:
          //                     //     (Constant.dropdownBudgetPeriod[controller
          //                     //                     .periodIndex
          //                     //                     .first] ==
          //                     //                 Constant.perBulan
          //                     //             ? controller.getMonthExpenses(
          //                     //                 type: budget.type,
          //                     //               )
          //                     //             : Constant.dropdownBudgetPeriod[controller
          //                     //                       .periodIndex
          //                     //                       .first] ==
          //                     //                   Constant.perMinggu
          //                     //             ? controller.getWeekExpenses(
          //                     //                 type: budget.type,
          //                     //               )
          //                     //             : controller.getDayExpenses(
          //                     //                 type: budget.type,
          //                     //               ))
          //                     //         .map((e) => ItemData(data: e))
          //                     //         .toList(),
          //                     // : [
          //                     //     if (Constant
          //                     //             .dropdownBudgetPeriod[controller
          //                     //             .periodIndex
          //                     //             .first] ==
          //                     //         Constant.perMinggu) ...[
          //                     //       ...controller
          //                     //           .getWeekExpenses(type: budget.type)
          //                     //           .map((e) => ItemData(data: e)),
          //                     //     ],
          //                     //     ...controller.listExpense
          //                     //         .where((tx) {
          //                     //           if (Constant
          //                     //                   .dropdownBudgetPeriod[controller
          //                     //                   .periodIndex
          //                     //                   .first] ==
          //                     //               Constant.perBulan) {
          //                     //             return (tx.type == budget.type) &&
          //                     //                 tx.date.month ==
          //                     //                     DateTime.now().month;
          //                     //           }
          //                     //           if (Constant
          //                     //                   .dropdownBudgetPeriod[controller
          //                     //                   .periodIndex
          //                     //                   .first] ==
          //                     //               Constant.perMinggu) {
          //                     //             return (tx.type == budget.type) &&
          //                     //                 tx.date.day ==
          //                     //                     DateTime.now().day;
          //                     //           }
          //                     //           return (tx.type == budget.type) &&
          //                     //               tx.date.day ==
          //                     //                   DateTime.now().day;
          //                     //           // tx.date.month == now.month &&
          //                     //           // tx.date.year == now.year
          //                     //         })
          //                     //         .map((e) => ItemData(data: e)),
          //                     // ],
          //                   ),
          //                 ),
          //               );
          //             },
          //           ),
          //   ),
          // ),
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Transaksi Hari Ini ${GF.dateFormat(DateTime.now(), format: "EEEE, dd MMMM yyyy")}",
              ),
              // ElevatedButton(onPressed: (){}, child: Text("Tambah"))
            ],
          ),

          Expanded(
            child: Obx(() {
              if (controller.todayExpense.isEmpty) {
                return const Center(child: Text("Data tidak ditemukan"));
              }
              return ListView(
                children: [
                  ...controller.todayExpense.map((e) => ItemData(data: e)),
                ],
              );
            }),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {},
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey.shade700,
        showUnselectedLabels: true,
        // showSelectedLabels: false,
        onTap: (value) {
          if (value > 0) {
            Get.offNamed(controller.menuList[value - 1]);
          }
        },
        iconSize: 24,
        items: [
          BottomNavigationBarItem(label: "Home", icon: Icon(Icons.home)),
          BottomNavigationBarItem(
            label: "Expense",
            icon: Icon(Icons.attach_money),
          ),
          BottomNavigationBarItem(
            label: "Budget",
            icon: Icon(Icons.account_balance_wallet),
          ),
          BottomNavigationBarItem(label: "Setting", icon: Icon(Icons.settings)),
        ],
      ),
    );
  }
}

class ItemData extends StatelessWidget {
  final Expense data;
  const ItemData({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        // title: Text(data.type),
        // subtitle: Text(data.title),
        // leading: Chip(
        //   label: Text(
        //     data.type,
        //     style: const TextStyle(color: Colors.white),
        //   ),
        //   backgroundColor: Colors.purple,
        // ),
        title: Text(data.title),
        subtitle: Text(data.type),
        leading: Container(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12.5),
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            data.payment.substring(0, 1),
            style: const TextStyle(color: Colors.white),
          ),
        ),
        // leading: CircleAvatar(
        //   backgroundColor: Colors.green,
        //   child: Text(
        //     data.payment.substring(0, 1),
        //     style: const TextStyle(color: Colors.white),
        //   ),
        // ),
        // onTap: editData,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Chip(
              label: Text(
                GF.rupiahFormat(data.amount.toDouble(), symbol: 'Rp'),
              ),
            ),
            // IconButton(
            //   onPressed: deleteData,
            //   icon: const Icon(Icons.delete, color: Colors.red),
            // ),
          ],
        ),
      ),
    );
  }
}
