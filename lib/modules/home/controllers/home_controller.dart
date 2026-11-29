import 'package:flutter/material.dart' show DateUtils;
import 'package:flutter_expense_app/models/budget.dart';
import 'package:flutter_expense_app/models/expense.dart';
import 'package:flutter_expense_app/modules/base/controllers/expense_base_controller.dart';
import 'package:flutter_expense_app/routes/app_pages.dart';
import 'package:flutter_expense_app/utils/global_functions.dart';
import 'package:get/get.dart';

class HomeController extends ExpenseBaseController {
  final totalBalance = 0.0.obs;
  final totalBudgets = 0.0.obs;
  final totalExpenses = 0.0.obs;
  final totalIncomes = 0.0.obs;
  final percentageBudget = 0.0.obs;
  final remainderBudget = 0.0.obs;
  final todayExpense = <Expense>[].obs;
  final categoryExpense = <String, dynamic>{}.obs;
  final paymentExpense = <String, dynamic>{}.obs;

  final periodIndex = <int>{0}.obs;
  final weekday = "1".obs;
  final day = "1".obs;
  final week = "1".obs;
  final month = "0".obs;
  final year = "2024".obs;

  final totalSpendMap = <String, double>{
    "Hari ini": 0.0,
    "Minggu ini": 0.0,
    "Bulan ini": 0.0,
    "Bulan lalu": 0.0,
    "Tahun ini": 0.0,
    "List": 0.0,
  }.obs;

  final List<String> menuList = [Routes.EXPENSE, Routes.BUDGET, Routes.SETTING];

  // @override
  // void onInit() {
  //   super.onInit();
  // }

  @override
  void onInit() {
    super.onInit();
    DateTime now = DateTime(2025, 11, 28); //.now();
    weekday.value = now.weekday.toString();
    month.value = now.month.toString();
    year.value = now.year.toString();
    day.value = now.day.toString();
    listYear.addAll(GF.listYear());
    // dateRange.value = DateTimeRange(
    //   start: DateTime(now.year, now.month, 1),
    //   end: now,
    // );
  }

  @override
  void onReady() {
    // super.onReady();
    listData();
  }

  Future<void> listData() async {
    final selected = DateTime(2025, 11, 28);
    listExpense.value = await expenseService.fetchListFilterData(
      true,
      null,
      null,
      DateTime(int.parse(year.value), int.parse(month.value), 1),
      DateTime(int.parse(year.value), int.parse(month.value) + 1, 1),
    );
    // await listData();
    // listExpense.value = await expenseService.fetchListData();
    // listBudget.value = await budgetService.fetchListDataBudget();
    // total["Income"] = await totalExpensePerMonth(false);
    // total["Expense"] = await totalExpensePerMonth(true);
    // total["Budget"] = totalBudgetPerMonth();
    totalBudgets.value = totalIncomes.value = await totalExpensePerMonth(
      false,
      selected: selected,
    );
    totalExpenses.value = await totalExpensePerMonth(true, selected: selected);
    totalBalance.value = totalIncomes.value - totalExpenses.value;
    // final today = DateUtils.dateOnly(DateTime.now());
    // final today = DateTime(now.year, now.month, now.day);
    todayExpense.value = getDayExpenses(selected: selected);

    // await expenseService.fetchListFilterData(
    //   true,
    //   null,
    //   null,
    //   today,
    //   today.add(Duration(days: 1)),
    // );
    List<Expense> expense = periodIndex.first == 0
        ? getDayExpenses(selected: selected)
        : periodIndex.first == 1
        ? getWeekExpenses(selected: selected)
        : getMonthExpenses(selected: selected);
    groupByCategory(expense, categoryExpense);
    groupByPayment(expense, paymentExpense);
    // print(todayExpense.length);
    // print(" ${expense.length} - ${categoryExpense.length}");
    // print(" ${expense.length} - ${paymentExpense.length}");
    // print(total);

    // totalSpendMap.value = {
    //   "Hari ini": await expenseService.sumRange(
    //     mode.value == Constant.pengeluaran,
    //     now,
    //     now.add(Duration(days: 1)),
    //   ),
    //   "Minggu ini": await expenseService.sumRange(
    //     mode.value == Constant.pengeluaran,
    //     startOfWeek,
    //     endOfWeek,
    //   ),
    //   "Bulan ini": await expenseService.sumRange(
    //     mode.value == Constant.pengeluaran,
    //     DateTime(now.year, now.month, 1),
    //     DateTime(now.year, now.month + 1),
    //   ),
    //   "Bulan lalu": await expenseService.sumRange(
    //     mode.value == Constant.pengeluaran,
    //     DateTime(now.year, now.month - 1, 1),
    //     DateTime(now.year, now.month, 1),
    //   ),
    //   "Tahun ini": await expenseService.sumRange(
    //     mode.value == Constant.pengeluaran,
    //     DateTime(now.year, 1, 1),
    //     DateTime(now.year + 1, 1, 1),
    //   ),
    //   "List": calcTotalSpending(listExpense),
    // };
    // update();
  }

  Future<double> totalExpensePerMonth(
    bool isExpense, {
    DateTime? selected,
  }) async {
    DateTime now = selected ?? DateTime.now();
    return await expenseService.sumRange(
      isExpense,
      DateTime(now.year, now.month, 1),
      DateTime(now.year, now.month + 1),
    );
  }

  List<Expense> getDayExpenses({String? type, DateTime? selected}) {
    DateTime now = DateUtils.dateOnly(selected ?? DateTime.now());
    return listExpense.where((tx) {
      return (type != null ? tx.type == type : true) &&
          // tx.type != Constant.pemasukan &&
          tx.date.day == now.day;
      // tx.date.month == now.month &&
      // tx.date.year == now.year
    }).toList();
  }

  List<Expense> getWeekExpenses({String? type, DateTime? selected}) {
    DateTime now = DateUtils.dateOnly(selected ?? DateTime.now());
    DateTime startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    DateTime endOfWeek = startOfWeek
        .add(const Duration(days: 7))
        .subtract(Duration(microseconds: 1));
    return listExpense.where((tx) {
      return (type != null ? tx.type == type : true) &&
          // tx.type != Constant.pemasukan &&
          tx.date.isAfter(startOfWeek) &&
          tx.date.isBefore(endOfWeek);
      //  &&
      // tx.date.month == now.month;
    }).toList();
  }

  List<Expense> getMonthExpenses({String? type, DateTime? selected}) {
    // DateTime now = DateUtils.dateOnly(selected ?? DateTime.now());
    return listExpense.where((tx) {
      return (type != null ? tx.type == type : true); //&&
      // tx.type != Constant.pemasukan &&
      // tx.date.month == now.month &&
      // tx.date.year == now.year;
    }).toList();
  }

  void onChangePeriod(Set<int> val) {
    periodIndex(val);
    // onChangeTab(tabIndex.value);
  }

  // void calculateTotalBudget({DateTime? selectedDate}) {
  //   totalExpense.value = totalSpend(getMonthExpenses(selected: selectedDate));
  //   List<Budget> monthBudget = listBudget;

  //   List<Budget> currentMonthBudget = [
  //     ...convertDailyAsMonthBudget(monthBudget, selectedDate),
  //     ...convertWeekAsMonthBudget(monthBudget),
  //     ...monthBudget.where(
  //       (e) => e.parentid == null && e.period == Constant.perBulan,
  //     ),
  //   ];

  //   totalBudgets.value = totalSpend(currentMonthBudget);
  //   remainderBudget.value = totalBudget.value - totalExpense.value;
  //   if (totalBudget.value < 1.0) {
  //     percentageBudget.value = totalExpense.value > 0.0 ? 100.0 : 0.0;
  //   } else {
  //     percentageBudget.value = totalExpense.value / totalBudget.value;
  //   }
  // }

  // List<Budget> convertDailyAsMonthBudget(
  //   List<Budget> source,
  //   DateTime? selectedDate,
  // ) {
  //   List<Budget> result = source
  //       .where(
  //         (element) =>
  //             element.parentid == null && element.period == Constant.perHari,
  //       )
  //       .map((e) {
  //         Budget budget = Budget(
  //           id: e.id,
  //           month: e.month,
  //           year: e.year,
  //           type: e.type,
  //           period: e.period,
  //           amount: e.amount,
  //           param: e.param,
  //           children: e.children,
  //           totalExpense: 0,
  //           percentage: 0,
  //         );
  //         budget.amount = calculateDailyToMonthly(
  //           budget,
  //           selectedDate: selectedDate,
  //         );
  //         return budget;
  //       })
  //       .toList();
  //   return result;
  // }

  // List<Budget> convertWeekAsMonthBudget(List<Budget> source) {
  //   List<Budget> result = source
  //       .where(
  //         (element) =>
  //             element.parentid == null && element.period == Constant.perMinggu,
  //       )
  //       .map((e) {
  //         Budget budget = Budget(
  //           id: e.id,
  //           month: e.month,
  //           year: e.year,
  //           type: e.type,
  //           period: e.period,
  //           amount: e.amount,
  //           param: e.param,
  //           children: e.children,
  //           totalExpense: 0,
  //           percentage: 0,
  //         );
  //         budget.amount = calculateWeeklyToMonthly(budget);
  //         return budget;
  //       })
  //       .toList();
  //   return result;
  // }

  // Future<void> getCurrentPeriodListBudgetExpense({
  //   DateTime? selectedDate,
  //   int? currentWeek,
  // }) async {
  //   currentListBudget.value = listBudget
  //       .where(
  //         (element) =>
  //             // element.parentid == null &&
  //             Constant.dropdownBudgetPeriod.reversed
  //                 .toList()
  //                 .sublist(2 - periodIndex.first)
  //                 .contains(element.period),
  //         // &&
  //         // element.month.toString() == month.value &&
  //         // element.year.toString() == year.value,
  //       )
  //       .map((e) {
  //         Budget budget = Budget(
  //           id: e.id,
  //           month: e.month,
  //           year: e.year,
  //           type: e.type,
  //           period: e.period,
  //           amount: e.amount,
  //           param: e.param,
  //           children: e.children,
  //           totalExpense: 0,
  //           percentage: 0,
  //         );
  //         if (Constant.dropdownBudgetPeriod[periodIndex.first] ==
  //             Constant.perBulan) {
  //           budget.totalExpense = calcTotalSpending(
  //             getMonthExpenses(type: e.type, selected: selectedDate),
  //           );
  //           if (e.period == Constant.perMinggu) {
  //             budget.amount = calculateWeeklyToMonthly(budget);
  //           } else if (e.period == Constant.perHari) {
  //             budget.amount = calculateDailyToMonthly(
  //               budget,
  //               selectedDate: selectedDate,
  //             );
  //           }
  //           budget.remainder = budget.amount - (budget.totalExpense ?? 0);
  //           budget.percentage = calculatePercentage(budget);
  //         }
  //         if (Constant.dropdownBudgetPeriod[periodIndex.first] ==
  //             Constant.perMinggu) {
  //           budget.totalExpense = calcTotalSpending(
  //             getWeekExpenses(type: e.type, selected: selectedDate),
  //           );
  //           if (e.period == Constant.perHari) {
  //             budget.amount = calculateDailyToWeekly(
  //               budget,
  //               selectedDate: selectedDate,
  //             );
  //           } else {
  //             budget.amount =
  //                 budget.children
  //                     .firstWhereOrNull(
  //                       (e) => e.param == (currentWeek ?? getCurrentWeek()),
  //                     )
  //                     ?.amount ??
  //                 budget.amount;
  //           }
  //           budget.remainder = budget.amount - (budget.totalExpense ?? 0);
  //           budget.percentage = calculatePercentage(budget);
  //         }
  //         if (Constant.dropdownBudgetPeriod[periodIndex.first] ==
  //             Constant.perHari) {
  //           budget.amount =
  //               budget.children
  //                   .firstWhereOrNull(
  //                     (e) => e.param.toString() == weekday.value,
  //                   )
  //                   ?.amount ??
  //               budget.amount;
  //           budget.totalExpense = calcTotalSpending(
  //             getDayExpenses(type: e.type, selected: selectedDate),
  //           );
  //           budget.remainder = budget.amount - (budget.totalExpense ?? 0);
  //           budget.percentage = calculatePercentage(budget);
  //         }
  //         return budget;
  //       })
  //       .toList();
  // }

  double calculateDailyToWeekly(Budget budget, {DateTime? selectedDate}) {
    double sum = 0.0;
    int children = budget.children.length;
    if (selectedDate != null) {
      //
      DateTime startOfWeek = selectedDate.subtract(
        Duration(days: selectedDate.weekday - 1),
      );
      DateTime endOfWeek = startOfWeek
          .add(const Duration(days: 7))
          .subtract(Duration(microseconds: 1));
      //
      DateTime firstDayOfMonth = DateTime(
        selectedDate.year,
        selectedDate.month,
        1,
      );
      DateTime lastDayOfMonth = DateTime(
        selectedDate.year,
        selectedDate.month + 1,
        1,
      ).subtract(Duration(microseconds: 1));
      if (startOfWeek.isBefore(firstDayOfMonth)) {
        startOfWeek = firstDayOfMonth;
      }
      if (endOfWeek.isAfter(lastDayOfMonth)) {
        endOfWeek = lastDayOfMonth;
      }
      for (var i = startOfWeek.weekday; i <= endOfWeek.weekday; i++) {
        sum +=
            budget.children.firstWhereOrNull((e) => e.param == i)?.amount ??
            budget.amount;
      }
    } else {
      for (var i = 0; i < 7; i++) {
        if (i < children) {
          sum += budget.children[i].amount;
        } else {
          sum += budget.amount;
        }
      }
    }

    return sum;
  }

  double calculateDailyToMonthly(Budget budget, {DateTime? selectedDate}) {
    double sum = 0.0;
    int children = budget.children.length;
    if (selectedDate != null) {
      DateTime lastDayOfMonth = DateTime(
        selectedDate.year,
        selectedDate.month + 1,
        1,
      ).subtract(Duration(microseconds: 1));
      for (var i = 1; i <= lastDayOfMonth.day; i++) {
        DateTime currentDate = DateTime(
          selectedDate.year,
          selectedDate.month,
          i,
        );
        sum +=
            budget.children
                .firstWhereOrNull((e) => e.param == currentDate.weekday)
                ?.amount ??
            budget.amount;
      }
    } else {
      for (var i = 0; i < 7; i++) {
        if (i < children) {
          sum += budget.children[i].amount;
        } else {
          sum += budget.amount;
        }
      }
    }

    return sum;
  }

  double calculateWeeklyToMonthly(Budget budget, {DateTime? selectedDate}) {
    int weeks = totalWeeksInMonth();
    double sum = 0.0;
    int children = budget.children.length;
    for (var i = 0; i < weeks; i++) {
      if (i < children) {
        sum += budget.children[i].amount;
      } else {
        sum += budget.amount;
      }
    }
    return sum;
  }

  int totalWeeksInMonth({DateTime? date}) {
    DateTime now = date ?? DateTime.now();
    int selectedMonth = int.tryParse(month.value) ?? now.month;
    int selectedYear = int.tryParse(year.value) ?? now.year;

    DateTime selected = DateTime(selectedYear, selectedMonth, 1);
    DateTime after = DateTime(selectedYear, selectedMonth + 1, 1);
    DateTime selectedLastDay = after.subtract(Duration(days: 1));
    int totalDays = selectedLastDay.difference(selected).inDays + 1;
    int startWeekDay = selected.weekday - 1;
    int weeks = ((startWeekDay + totalDays) / 7).ceil();
    return weeks;
  }

  double calculatePercentage(Budget budget) {
    if (budget.amount < 1.0) {
      return 0.0;
    }
    return (budget.totalExpense ?? 0) / budget.amount;
  }

  // double totalAmount(List data) {
  //   return data.fold(0.0, (sum, item) => sum + item.amount);
  // }

  double totalSpend(List<Budget> data) {
    return data.fold(0.0, (sum, item) => sum + item.amount);
  }
}
