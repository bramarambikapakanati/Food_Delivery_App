class ActiveDelivery {
  final int id;
  final String orderId;
  final String restaurant;
  final String customer;
  final String address;
  final int items;
  final String distance;
  final String estimatedTime;
  final DeliveryStatus status;

  ActiveDelivery({
    required this.id,
    required this.orderId,
    required this.restaurant,
    required this.customer,
    required this.address,
    required this.items,
    required this.distance,
    required this.estimatedTime,
    required this.status,
  });
}

enum DeliveryStatus {
  pickedUp,
  ready,
}

// ✅ Sample active deliveries data
List<ActiveDelivery> getActiveDeliveries() {
  return [
    ActiveDelivery(
      id: 1,
      orderId: '#ORD-2847',
      restaurant: 'The Burger House',
      customer: 'Sarah Johnson',
      address: '123 Main St, Apt 4B',
      items: 3,
      distance: '1.2 km',
      estimatedTime: '15 min',
      status: DeliveryStatus.pickedUp,
    ),
    ActiveDelivery(
      id: 2,
      orderId: '#ORD-2848',
      restaurant: 'Pizza Paradise',
      customer: 'Mike Chen',
      address: '456 Oak Avenue',
      items: 2,
      distance: '2.5 km',
      estimatedTime: '8 min',
      status: DeliveryStatus.ready,
    ),
  ];
}
