// Switch to database
use("ecommerce_catalog");

// ============================================================
// OP1: insertMany() — insert all 3 documents from sample_documents.json
// ============================================================
db.products.insertMany([
  {
    _id: "prod_elec_001",
    category: "Electronics",
    product_name: "Samsung 55-inch 4K Smart TV",
    brand: "Samsung",
    price: 52999,
    stock_quantity: 35,
    specifications: {
      display_size_inches: 55,
      resolution: "3840x2160",
      hdmi_ports: 3,
      usb_ports: 2,
      voltage: "100-240V",
      power_consumption_watts: 120
    },
    warranty: {
      years: 2,
      includes_parts_and_labour: true
    },
    tags: ["television", "4K", "smart-tv", "OLED"],
    ratings: {
      average: 4.5,
      total_reviews: 1283
    },
    added_on: "2024-01-10"
  },
  {
    _id: "prod_cloth_001",
    category: "Clothing",
    product_name: "Men's Slim Fit Cotton Shirt",
    brand: "FabIndia",
    price: 1299,
    stock_quantity: 200,
    specifications: {
      material: "100% Cotton",
      fit_type: "Slim Fit",
      sleeve: "Full Sleeve",
      available_sizes: ["S", "M", "L", "XL", "XXL"],
      available_colors: ["Blue", "White", "Grey", "Black"],
      gender: "Male"
    },
    tags: ["shirt", "cotton", "formal", "men"],
    ratings: {
      average: 4.2,
      total_reviews: 562
    },
    added_on: "2023-11-05"
  },
  {
    _id: "prod_groc_001",
    category: "Groceries",
    product_name: "Amul Full Cream Milk",
    brand: "Amul",
    price: 68,
    stock_quantity: 1500,
    specifications: {
      volume_ml: 1000,
      fat_content_percent: 6.0,
      packaging: "Tetra Pack"
    },
    nutritional_info: {
      per_100ml: {
        calories_kcal: 67,
        protein_g: 3.4,
        carbohydrates_g: 4.8,
        fat_g: 3.5,
        calcium_mg: 120
      }
    },
    dates: {
      manufactured_on: "2024-11-01",
      best_before: "2024-12-01",
      expiry_date: "2024-12-15"
    },
    tags: ["dairy", "milk", "amul", "full-cream"],
    ratings: {
      average: 4.7,
      total_reviews: 3801
    },
    added_on: "2024-11-01"
  }
]);

// ============================================================
// OP2: find() — retrieve all Electronics products with price > 20000
// ============================================================
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});

// ============================================================
// OP3: find() — retrieve all Groceries expiring before 2025-01-01
// NOTE: expiry_date is inside "dates" and stored as string
// ============================================================
db.products.find({
  category: "Groceries",
  "dates.expiry_date": { $lt: "2025-01-01" }
});

// ============================================================
// OP4: updateOne() — add a "discount_percent" field to a specific product
// ============================================================
db.products.updateOne(
  { _id: "prod_elec_001" },
  { $set: { discount_percent: 10 } }
);

// ============================================================
// OP5: createIndex() — create an index on category field and explain why
// ============================================================
db.products.createIndex({ category: 1 });

/*
Why:
The "category" field is frequently used in queries (OP2 and OP3).
Creating an index allows MongoDB to quickly filter documents
without scanning the entire collection, improving performance.
*/