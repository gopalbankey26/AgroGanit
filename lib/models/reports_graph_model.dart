class ReportsGraphModel {
  int? month;
  int? year;
  dynamic? overallChangePercent;
  FinancialSummary? financialSummary;
  List<GraphData>? graphData;

  ReportsGraphModel(
      {this.month,
        this.year,
        this.overallChangePercent,
        this.financialSummary,
        this.graphData});

  ReportsGraphModel.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    year = json['year'];
    overallChangePercent = json['overall_change_percent'];
    financialSummary = json['financial_summary'] != null
        ? FinancialSummary.fromJson(json['financial_summary'])
        : null;
    if (json['graph_data'] != null) {
      graphData = <GraphData>[];
      json['graph_data'].forEach((v) {
        graphData!.add(GraphData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['month'] = month;
    data['year'] = year;
    data['overall_change_percent'] = overallChangePercent;
    if (financialSummary != null) {
      data['financial_summary'] = financialSummary!.toJson();
    }
    if (graphData != null) {
      data['graph_data'] = graphData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FinancialSummary {
  Revenue? revenue;
  Revenue? expenses;
  Revenue? profit;

  FinancialSummary({this.revenue, this.expenses, this.profit});

  FinancialSummary.fromJson(Map<String, dynamic> json) {
    revenue =
    json['revenue'] != null ? Revenue.fromJson(json['revenue']) : null;
    expenses = json['expenses'] != null
        ? Revenue.fromJson(json['expenses'])
        : null;
    profit =
    json['profit'] != null ? Revenue.fromJson(json['profit']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (revenue != null) {
      data['revenue'] = revenue!.toJson();
    }
    if (expenses != null) {
      data['expenses'] = expenses!.toJson();
    }
    if (profit != null) {
      data['profit'] = profit!.toJson();
    }
    return data;
  }
}

class Revenue {
  dynamic? amount;
  dynamic? percentChange;

  Revenue({this.amount, this.percentChange});

  Revenue.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    percentChange = json['percent_change'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['amount'] = amount;
    data['percent_change'] = percentChange;
    return data;
  }
}

class GraphData {
  String? month;
  int? year;
  dynamic? revenue;
  dynamic? expenses;
  dynamic? profit;

  GraphData({this.month, this.year, this.revenue, this.expenses, this.profit});

  GraphData.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    year = json['year'];
    revenue = json['revenue'];
    expenses = json['expenses'];
    profit = json['profit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['month'] = month;
    data['year'] = year;
    data['revenue'] = revenue;
    data['expenses'] = expenses;
    data['profit'] = profit;
    return data;
  }
}
