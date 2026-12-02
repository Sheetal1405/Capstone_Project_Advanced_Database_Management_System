// Online Food Ordering System - MongoDB menu demonstration (mongosh)
// Sheetal | MCA (AI & ML) 1st Year | Roll No. 2601940062

use food_ordering_db

db.restaurant_menu.drop()

// 1. Insert menu documents (one per restaurant, menu embedded as array)
db.restaurant_menu.insertMany([
  {
    "restaurant_id": 1,
    "name": "Spice Junction",
    "cuisine": "North Indian",
    "city": "Gurugram",
    "rating": 4.4,
    "menu": [
      {
        "food_id": 1,
        "food_name": "Paneer Tikka",
        "category": "Starters",
        "price": 260,
        "is_veg": true,
        "available": true,
        "spice_level": "Medium",
        "tags": [
          "tandoor",
          "starter"
        ]
      },
      {
        "food_id": 2,
        "food_name": "Paneer Butter Masala",
        "category": "Main Course",
        "price": 280,
        "is_veg": true,
        "available": true,
        "spice_level": "Mild",
        "tags": [
          "creamy",
          "bestseller"
        ]
      },
      {
        "food_id": 3,
        "food_name": "Dal Makhani",
        "category": "Main Course",
        "price": 220,
        "is_veg": true,
        "available": true,
        "tags": [
          "lentils",
          "slow-cooked"
        ]
      },
      {
        "food_id": 4,
        "food_name": "Butter Chicken",
        "category": "Main Course",
        "price": 340,
        "is_veg": false,
        "available": true,
        "spice_level": "Medium",
        "tags": [
          "creamy",
          "bestseller"
        ]
      },
      {
        "food_id": 5,
        "food_name": "Butter Naan",
        "category": "Breads",
        "price": 50,
        "is_veg": true,
        "available": true,
        "tags": [
          "bread"
        ]
      },
      {
        "food_id": 6,
        "food_name": "Jeera Rice",
        "category": "Rice & Biryani",
        "price": 140,
        "is_veg": true,
        "available": true,
        "tags": [
          "rice"
        ]
      }
    ]
  },
  {
    "restaurant_id": 2,
    "name": "Biryani Darbar",
    "cuisine": "Mughlai",
    "city": "Delhi",
    "rating": 4.2,
    "menu": [
      {
        "food_id": 7,
        "food_name": "Chicken Biryani",
        "category": "Rice & Biryani",
        "price": 320,
        "is_veg": false,
        "available": true,
        "spice_level": "Hot",
        "tags": [
          "dum",
          "bestseller"
        ]
      },
      {
        "food_id": 8,
        "food_name": "Mutton Biryani",
        "category": "Rice & Biryani",
        "price": 420,
        "is_veg": false,
        "available": true,
        "spice_level": "Hot",
        "tags": [
          "dum"
        ]
      },
      {
        "food_id": 9,
        "food_name": "Veg Biryani",
        "category": "Rice & Biryani",
        "price": 240,
        "is_veg": true,
        "available": true,
        "spice_level": "Medium",
        "tags": [
          "dum"
        ]
      },
      {
        "food_id": 10,
        "food_name": "Seekh Kebab",
        "category": "Starters",
        "price": 300,
        "is_veg": false,
        "available": true,
        "spice_level": "Hot",
        "tags": [
          "kebab",
          "starter"
        ]
      },
      {
        "food_id": 11,
        "food_name": "Rumali Roti",
        "category": "Breads",
        "price": 30,
        "is_veg": true,
        "available": true,
        "tags": [
          "bread"
        ]
      }
    ]
  },
  {
    "restaurant_id": 3,
    "name": "Pizza Pavilion",
    "cuisine": "Italian",
    "city": "Noida",
    "rating": 4.1,
    "menu": [
      {
        "food_id": 12,
        "food_name": "Margherita Pizza",
        "category": "Fast Food",
        "price": 249,
        "is_veg": true,
        "available": true,
        "sizes": [
          "Regular",
          "Medium",
          "Large"
        ],
        "tags": [
          "cheese"
        ]
      },
      {
        "food_id": 13,
        "food_name": "Farmhouse Pizza",
        "category": "Fast Food",
        "price": 399,
        "is_veg": true,
        "available": true,
        "sizes": [
          "Regular",
          "Medium",
          "Large"
        ],
        "tags": [
          "loaded"
        ]
      },
      {
        "food_id": 14,
        "food_name": "Pepperoni Pizza",
        "category": "Fast Food",
        "price": 449,
        "is_veg": false,
        "available": true,
        "sizes": [
          "Regular",
          "Medium",
          "Large"
        ],
        "tags": [
          "pepperoni"
        ]
      },
      {
        "food_id": 15,
        "food_name": "Garlic Bread",
        "category": "Starters",
        "price": 129,
        "is_veg": true,
        "available": true,
        "tags": [
          "garlic",
          "starter"
        ]
      },
      {
        "food_id": 16,
        "food_name": "Cold Coffee",
        "category": "Beverages",
        "price": 119,
        "is_veg": true,
        "available": true,
        "tags": [
          "coffee",
          "cold"
        ]
      }
    ]
  },
  {
    "restaurant_id": 4,
    "name": "Dragon Wok",
    "cuisine": "Chinese",
    "city": "Gurugram",
    "rating": 4.3,
    "menu": [
      {
        "food_id": 17,
        "food_name": "Veg Manchurian",
        "category": "Starters",
        "price": 180,
        "is_veg": true,
        "available": true,
        "spice_level": "Medium",
        "tags": [
          "indo-chinese"
        ]
      },
      {
        "food_id": 18,
        "food_name": "Chicken Hakka Noodles",
        "category": "Main Course",
        "price": 230,
        "is_veg": false,
        "available": true,
        "spice_level": "Medium",
        "tags": [
          "noodles"
        ]
      },
      {
        "food_id": 19,
        "food_name": "Veg Fried Rice",
        "category": "Rice & Biryani",
        "price": 190,
        "is_veg": true,
        "available": true,
        "tags": [
          "rice",
          "indo-chinese"
        ]
      },
      {
        "food_id": 20,
        "food_name": "Chilli Chicken",
        "category": "Starters",
        "price": 290,
        "is_veg": false,
        "available": true,
        "spice_level": "Hot",
        "tags": [
          "indo-chinese",
          "bestseller"
        ]
      }
    ]
  },
  {
    "restaurant_id": 5,
    "name": "Sweet Tooth Cafe",
    "cuisine": "Desserts & Beverages",
    "city": "Delhi",
    "rating": 4.5,
    "menu": [
      {
        "food_id": 21,
        "food_name": "Chocolate Brownie",
        "category": "Desserts",
        "price": 150,
        "is_veg": true,
        "available": true,
        "calories": 380,
        "tags": [
          "chocolate",
          "sweet"
        ]
      },
      {
        "food_id": 22,
        "food_name": "Gulab Jamun",
        "category": "Desserts",
        "price": 90,
        "is_veg": true,
        "available": true,
        "calories": 210,
        "tags": [
          "sweet",
          "indian"
        ]
      },
      {
        "food_id": 23,
        "food_name": "Mango Shake",
        "category": "Beverages",
        "price": 130,
        "is_veg": true,
        "available": true,
        "tags": [
          "mango",
          "shake"
        ]
      },
      {
        "food_id": 24,
        "food_name": "Cold Coffee",
        "category": "Beverages",
        "price": 140,
        "is_veg": true,
        "available": true,
        "tags": [
          "coffee",
          "cold"
        ]
      }
    ]
  }
])

// 2. Find vegetarian items below Rs. 200
db.restaurant_menu.aggregate([
  { $unwind: "$menu" },
  { $match: { "menu.is_veg": true, "menu.price": { $lt: 200 } } },
  { $project: { _id: 0, restaurant: "$name", item: "$menu.food_name", price: "$menu.price" } }
])

// 3. Restaurants in Gurugram
db.restaurant_menu.find({ city: "Gurugram" }, { _id: 0, name: 1, cuisine: 1, rating: 1 })

// 4. Items tagged 'bestseller' (flexible attributes - tags array)
db.restaurant_menu.aggregate([
  { $unwind: "$menu" },
  { $match: { "menu.tags": "bestseller" } },
  { $project: { _id: 0, restaurant: "$name", item: "$menu.food_name" } }
])

// 5. Update: increase price of 'Paneer Tikka' by Rs. 20
db.restaurant_menu.updateOne(
  { restaurant_id: 1, "menu.food_name": "Paneer Tikka" },
  { $inc: { "menu.$.price": 20 } }
)

// 6. Aggregation: menu analytics per restaurant
db.restaurant_menu.aggregate([
  { $unwind: "$menu" },
  { $group: { _id: "$name", items: { $sum: 1 }, avgPrice: { $avg: "$menu.price" },
              vegItems: { $sum: { $cond: ["$menu.is_veg", 1, 0] } }, maxPrice: { $max: "$menu.price" } } },
  { $sort: { avgPrice: -1 } }
])

// 7. Indexes for search
db.restaurant_menu.createIndex({ city: 1, cuisine: 1 })
db.restaurant_menu.createIndex({ "menu.food_name": 1 })
db.restaurant_menu.createIndex({ name: "text", "menu.food_name": "text" })

// 8. Search using indexes
db.restaurant_menu.find({ "menu.food_name": "Cold Coffee" }, { _id: 0, name: 1 })
db.restaurant_menu.find({ $text: { $search: "biryani coffee" } }, { _id: 0, name: 1 })

// 9. Check that the index is used (look for IXSCAN instead of COLLSCAN)
db.restaurant_menu.find({ city: "Gurugram", cuisine: "Chinese" }).explain("executionStats")
db.restaurant_menu.getIndexes()
