class MenuItem {
  final String name;
  final double price; // in GHS
  final String category; // Added to make it a richer interface

  const MenuItem(this.name, this.price, this.category);
}

const campusMenu = [
  MenuItem('Jollof Rice & Chicken', 35.00, 'Meals'),
  MenuItem('Waakye Special', 30.00, 'Meals'),
  MenuItem('Banku & Tilapia', 45.00, 'Meals'),
  MenuItem('Meat Pie', 12.00, 'Snacks'),
  MenuItem('Sobolo (500 ml)', 8.00, 'Drinks'),
];