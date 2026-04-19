class Plant {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  Plant({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
    );
  }

  // Simulated API data
  static List<Plant> get dummyData {
    return [
      Plant(
        id: '1',
        name: 'Monstera Deliciosa',
        description:
            'Known as the "Swiss Cheese Plant", it has striking perforated leaves. Thrives in bright, indirect light and needs moderate watering.',
        price: 35.00,
        imageUrl:
            'https://images.unsplash.com/photo-1614594975525-e45190c55d0b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      ),
      Plant(
        id: '2',
        name: 'Snake Plant',
        description:
            'A very resilient plant with upright, sword-like leaves. Excellent for air purification and tolerates low light.',
        price: 24.50,
        imageUrl:
            'https://th.bing.com/th/id/OIP.8KduqBqn3AGpuujp8AjcpQHaHa?w=192&h=193&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
      ),
      Plant(
        id: '3',
        name: 'Fiddle Leaf Fig',
        description:
            'Features large, leathery, prominently veined leaves. Requires bright, indirect sunlight and consistent moisture.',
        price: 45.00,
        imageUrl:
            'https://th.bing.com/th/id/OIP.6VGOPwfBiatQVDpUNHnWswHaLH?w=204&h=306&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
      ),
      Plant(
        id: '4',
        name: 'Peace Lily',
        description:
            'A beautiful indoor plant with elegant white blooms. It prefers low to medium light and needs its soil to be kept moist.',
        price: 28.00,
        imageUrl:
            'https://th.bing.com/th/id/OIP.TB99NIg00XRq2U5PWVf52AHaHa?w=188&h=188&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
      ),
      Plant(
        id: '5',
        name: 'Aloe Vera',
        description:
            'A popular succulent known for its soothing gel. Loves bright, direct sunlight and requires infrequent watering.',
        price: 18.00,
        imageUrl:
            'https://th.bing.com/th/id/OIP.nqd0lyJOdGNO4PWXmlgXTAHaFf?w=263&h=195&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
      ),
      Plant(
        id: '6',
        name: 'Spider Plant',
        description:
            'One of the most adaptable house plants, it produces "spiderettes" that dangle down. Great for hanging baskets.',
        price: 15.50,
        imageUrl:
            'https://th.bing.com/th/id/OIP.Fx1frAo0ac5sh3kgDNIXsQAAAA?w=180&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
      ),
    ];
  }
}
