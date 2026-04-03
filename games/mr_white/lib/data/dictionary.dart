import 'dart:math';
import '../domain/models.dart';

class Dictionary {
  static const List<WordThemes> _themes = [
    // Food & Drink
    WordThemes(theme: 'Fruit', primaryWord: 'Apple', imposterWord: 'Pear'),
    WordThemes(theme: 'Fruit', primaryWord: 'Banana', imposterWord: 'Plantain'),
    WordThemes(theme: 'Fruit', primaryWord: 'Orange', imposterWord: 'Tangerine'),
    WordThemes(theme: 'Fruit', primaryWord: 'Strawberry', imposterWord: 'Grapefruit'),
    WordThemes(theme: 'Fruit', primaryWord: 'Peach', imposterWord: 'Plum'),
    WordThemes(theme: 'Vegetable', primaryWord: 'Carrot', imposterWord: 'Parsnip'),
    WordThemes(theme: 'Vegetable', primaryWord: 'Potato', imposterWord: 'Sweet Potato'),
    WordThemes(theme: 'Vegetable', primaryWord: 'Broccoli', imposterWord: 'Cauliflower'),
    WordThemes(theme: 'Vegetable', primaryWord: 'Tomato', imposterWord: 'Yam'),
    WordThemes(theme: 'Drink', primaryWord: 'Coffee', imposterWord: 'Tea'),
    WordThemes(theme: 'Drink', primaryWord: 'Water', imposterWord: 'Juice'),
    WordThemes(theme: 'Drink', primaryWord: 'Beer', imposterWord: 'Wine'),
    WordThemes(theme: 'Drink', primaryWord: 'Milk', imposterWord: 'Milkshake'),
    WordThemes(theme: 'Dessert', primaryWord: 'Cake', imposterWord: 'Pie'),
    WordThemes(theme: 'Dessert', primaryWord: 'Ice Cream', imposterWord: 'Gelato'),
    WordThemes(theme: 'Dessert', primaryWord: 'Cookie', imposterWord: 'Brownie'),
    WordThemes(theme: 'Dessert', primaryWord: 'Chocolate', imposterWord: 'Fudge'),

    // Technology
    WordThemes(theme: 'Technology', primaryWord: 'Laptop', imposterWord: 'Tablet'),
    WordThemes(theme: 'Technology', primaryWord: 'Smartphone', imposterWord: 'Smartwatch'),
    WordThemes(theme: 'Technology', primaryWord: 'Keyboard', imposterWord: 'Mouse'),
    WordThemes(theme: 'Technology', primaryWord: 'Monitor', imposterWord: 'Television'),
    WordThemes(theme: 'Technology', primaryWord: 'Headphones', imposterWord: 'Earbuds'),
    WordThemes(theme: 'Technology', primaryWord: 'Camera', imposterWord: 'Camcorder'),
    WordThemes(theme: 'Technology', primaryWord: 'Robot', imposterWord: 'Cyborg'),
    WordThemes(theme: 'Technology', primaryWord: 'Drone', imposterWord: 'Helicopter'),
    WordThemes(theme: 'Technology', primaryWord: 'Battery', imposterWord: 'Charger'),
    WordThemes(theme: 'Technology', primaryWord: 'Wifi', imposterWord: 'Bluetooth'),

    // Nature & Environment
    WordThemes(theme: 'Nature', primaryWord: 'Mountain', imposterWord: 'Volcano'),
    WordThemes(theme: 'Nature', primaryWord: 'Ocean', imposterWord: 'Lake'),
    WordThemes(theme: 'Nature', primaryWord: 'Forest', imposterWord: 'Jungle'),
    WordThemes(theme: 'Nature', primaryWord: 'Desert', imposterWord: 'Wasteland'),
    WordThemes(theme: 'Nature', primaryWord: 'River', imposterWord: 'Stream'),
    WordThemes(theme: 'Nature', primaryWord: 'Island', imposterWord: 'Peninsula'),
    WordThemes(theme: 'Nature', primaryWord: 'Cave', imposterWord: 'Cavern'),
    WordThemes(theme: 'Nature', primaryWord: 'Waterfall', imposterWord: 'Geyser'),
    WordThemes(theme: 'Weather', primaryWord: 'Rain', imposterWord: 'Snow'),
    WordThemes(theme: 'Weather', primaryWord: 'Hurricane', imposterWord: 'Tornado'),
    WordThemes(theme: 'Weather', primaryWord: 'Thunder', imposterWord: 'Lightning'),
    WordThemes(theme: 'Weather', primaryWord: 'Cloud', imposterWord: 'Fog'),

    // Animals
    WordThemes(theme: 'Animal', primaryWord: 'Dog', imposterWord: 'Wolf'),
    WordThemes(theme: 'Animal', primaryWord: 'Cat', imposterWord: 'Fox'),
    WordThemes(theme: 'Animal', primaryWord: 'Lion', imposterWord: 'Tiger'),
    WordThemes(theme: 'Animal', primaryWord: 'Elephant', imposterWord: 'Rhino'),
    WordThemes(theme: 'Animal', primaryWord: 'Bear', imposterWord: 'Hippo'),
    WordThemes(theme: 'Animal', primaryWord: 'Horse', imposterWord: 'Bear'),
    WordThemes(theme: 'Animal', primaryWord: 'Eagle', imposterWord: 'Hawk'),
    WordThemes(theme: 'Animal', primaryWord: 'Owl', imposterWord: 'Falcon'),
    WordThemes(theme: 'Animal', primaryWord: 'Shark', imposterWord: 'Dolphin'),
    WordThemes(theme: 'Animal', primaryWord: 'Whale', imposterWord: 'Orca'),
    WordThemes(theme: 'Animal', primaryWord: 'Penguin', imposterWord: 'Seal'),
    WordThemes(theme: 'Animal', primaryWord: 'Spider', imposterWord: 'Scorpion'),
    WordThemes(theme: 'Animal', primaryWord: 'Snake', imposterWord: 'Tarantula'),
    WordThemes(theme: 'Animal', primaryWord: 'Frog', imposterWord: 'Toad'),
    WordThemes(theme: 'Animal', primaryWord: 'Turtle', imposterWord: 'Lizard'),
    WordThemes(theme: 'Animal', primaryWord: 'Butterfly', imposterWord: 'Moth'),
    WordThemes(theme: 'Animal', primaryWord: 'Bee', imposterWord: 'Wasp'),
    WordThemes(theme: 'Animal', primaryWord: 'Ant', imposterWord: 'Beetle'),

    // Vehicles & Transportation
    WordThemes(theme: 'Vehicle', primaryWord: 'Car', imposterWord: 'Truck'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Bus', imposterWord: 'Van'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Motorcycle', imposterWord: 'Scooter'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Bicycle', imposterWord: 'Tricycle'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Airplane', imposterWord: 'Helicopter'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Rocket', imposterWord: 'Missile'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Train', imposterWord: 'Subway'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Boat', imposterWord: 'Ship'),
    WordThemes(theme: 'Vehicle', primaryWord: 'Submarine', imposterWord: 'Torpedo'),

    // Buildings & Places
    WordThemes(theme: 'Building', primaryWord: 'House', imposterWord: 'Apartment'),
    WordThemes(theme: 'Building', primaryWord: 'Castle', imposterWord: 'Palace'),
    WordThemes(theme: 'Building', primaryWord: 'Hospital', imposterWord: 'Clinic'),
    WordThemes(theme: 'Building', primaryWord: 'Library', imposterWord: 'Bookstore'),
    WordThemes(theme: 'Building', primaryWord: 'School', imposterWord: 'University'),
    WordThemes(theme: 'Building', primaryWord: 'Museum', imposterWord: 'Gallery'),
    WordThemes(theme: 'Building', primaryWord: 'Restaurant', imposterWord: 'Cafe'),
    WordThemes(theme: 'Building', primaryWord: 'Hotel', imposterWord: 'Motel'),
    WordThemes(theme: 'Building', primaryWord: 'Church', imposterWord: 'Temple'),
    WordThemes(theme: 'Building', primaryWord: 'Stadium', imposterWord: 'Arena'),
    WordThemes(theme: 'Place', primaryWord: 'Space', imposterWord: 'Galaxy'),
    WordThemes(theme: 'Place', primaryWord: 'Park', imposterWord: 'Garden'),
    WordThemes(theme: 'Place', primaryWord: 'Beach', imposterWord: 'Coast'),

    // Objects & Tools
    WordThemes(theme: 'Instrument', primaryWord: 'Guitar', imposterWord: 'Bass'),
    WordThemes(theme: 'Instrument', primaryWord: 'Piano', imposterWord: 'Keyboard'),
    WordThemes(theme: 'Instrument', primaryWord: 'Violin', imposterWord: 'Cello'),
    WordThemes(theme: 'Instrument', primaryWord: 'Drums', imposterWord: 'Bongos'),
    WordThemes(theme: 'Tool', primaryWord: 'Hammer', imposterWord: 'Mallet'),
    WordThemes(theme: 'Tool', primaryWord: 'Screwdriver', imposterWord: 'Wrench'),
    WordThemes(theme: 'Tool', primaryWord: 'Saw', imposterWord: 'Drill'),
    WordThemes(theme: 'Tool', primaryWord: 'Knife', imposterWord: 'Dagger'),
    WordThemes(theme: 'Tool', primaryWord: 'Scissors', imposterWord: 'Scalpel'),
    WordThemes(theme: 'Tool', primaryWord: 'Axe', imposterWord: 'Hatchet'),

    // Characters & Mythical
    WordThemes(theme: 'Mythical', primaryWord: 'Ghost', imposterWord: 'Spirit'),
    WordThemes(theme: 'Mythical', primaryWord: 'Vampire', imposterWord: 'Zombie'),
    WordThemes(theme: 'Mythical', primaryWord: 'Dragon', imposterWord: 'Dinosaur'),
    WordThemes(theme: 'Mythical', primaryWord: 'Wizard', imposterWord: 'Sorcerer'),
    WordThemes(theme: 'Mythical', primaryWord: 'Witch', imposterWord: 'Fairy'),
    WordThemes(theme: 'Mythical', primaryWord: 'Giant', imposterWord: 'Troll'),
    WordThemes(theme: 'Mythical', primaryWord: 'Alien', imposterWord: 'Martian'),
    WordThemes(theme: 'Character', primaryWord: 'Pirate', imposterWord: 'Bandit'),
    WordThemes(theme: 'Character', primaryWord: 'Ninja', imposterWord: 'Assassin'),
    WordThemes(theme: 'Character', primaryWord: 'Knight', imposterWord: 'Samurai'),
    WordThemes(theme: 'Character', primaryWord: 'King', imposterWord: 'Emperor'),
    WordThemes(theme: 'Character', primaryWord: 'Queen', imposterWord: 'Princess'),
    WordThemes(theme: 'Character', primaryWord: 'Doctor', imposterWord: 'Nurse'),
    WordThemes(theme: 'Character', primaryWord: 'Police', imposterWord: 'Detective'),
    WordThemes(theme: 'Character', primaryWord: 'Teacher', imposterWord: 'Professor'),
    WordThemes(theme: 'Character', primaryWord: 'Chef', imposterWord: 'Cook'),
    WordThemes(theme: 'Character', primaryWord: 'Pilot', imposterWord: 'Captain'),
  ];

  static WordThemes getRandomTheme() {
    final random = Random();
    return _themes[random.nextInt(_themes.length)];
  }
}
