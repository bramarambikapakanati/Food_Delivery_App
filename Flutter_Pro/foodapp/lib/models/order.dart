class NearbyOrder {
  final int id;
  final String orderId;
  final String restaurant;
  final String restaurantImage;
  final String distance;
  final String earnings;
  final int items;
  final String category;

  NearbyOrder({
    required this.id,
    required this.orderId,
    required this.restaurant,
    required this.restaurantImage,
    required this.distance,
    required this.earnings,
    required this.items,
    required this.category,
  });
}
// Sample nearby orders data
List<NearbyOrder> getNearbyOrders() {
  return [
    NearbyOrder(
      id: 3,
      orderId: '#ORD-2849',
      restaurant: 'Sushi Station',
      restaurantImage: 'https://images.unsplash.com/photo-1700324822763-956100f79b0d',
      distance: '0.8 km',
      earnings: '\$8.50',
      items: 4,
      category: 'Sushi',
    ),
  
  
    NearbyOrder(
      id: 4,
      orderId: '#ORD-2850',
      restaurant: 'Noodle Bar',
      restaurantImage: 'https://images.unsplash.com/photo-1679310289744-ac822d59cb0a',
      distance: '1.5 km',
      earnings: '\$12.00',
      items: 2,
      category: 'Asian',
),
    NearbyOrder(
      id: 5,
      orderId: '#ORD-2851',
      restaurant: 'Gourmet Burgers',
      restaurantImage: 'https://images.unsplash.com/photo-1722125680299-783f98369451',
      distance: '2.1 km',
      earnings: '\$9.75',
      items: 5,
      category: 'Burgers',
    ),
    NearbyOrder(
      id: 6,
      orderId: '#ORD-2852',
      restaurant: 'Italian Corner',
      restaurantImage: 'https://images.unsplash.com/photo-1563245738-9169ff58eccf',
      distance: '1.8 km',
      earnings: '\$11.25',
      items: 3,
      category: 'Pizza',
    ),
}


 
