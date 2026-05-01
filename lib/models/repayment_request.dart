class RepaymentRequest {
  final int farmerId;
  final int kgReceived;
  final int commodityRate;

  RepaymentRequest({
    required this.farmerId,
    required this.kgReceived,
    required this.commodityRate,
  });

  Map<String, dynamic> toJson() => {
    'farmer_id': farmerId,
    'kg_received': kgReceived,
    'commodity_rate': commodityRate,
  };
}
