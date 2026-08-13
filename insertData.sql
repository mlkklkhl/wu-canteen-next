-- ==========================================================
-- ล้างข้อมูลเก่าทั้งหมดก่อน กันปัญหาข้อมูลซ้ำ/ค้างจากรอบก่อน
-- ==========================================================
truncate table dish_allergens, dish_ingredients, dishes, chefs, categories
  restart identity cascade;

-- Categories
insert into categories (slug, name, description) values
  ('thai-classics', 'Thai Classics', 'Our most-loved dishes, made fresh every day.'),
  ('exclusive-specials', 'Exclusive Specials', 'Our most-loved dishes, made fresh every day.'),
  ('dessert-delights', 'Dessert Delights', 'Our most-loved dishes, made fresh every day.'),
  ('drinks-beverages', 'Drinks & Beverages', 'Our most-loved dishes, made fresh every day.');


-- Chefs
insert into chefs (name, initials, avatar_color) values
  ('Ilham', 'IH', 'purple'),
  ('Jutaporn', 'JP', 'blue'),
  ('Pawarit', 'PR', 'green'),
  ('Saokee', 'SK', 'purple'),
  ('Sutthiwong', 'SW', 'blue'),
  ('Attaporn', 'PR', 'purple'),
  ('Apisit', 'AS', 'purple'),
  ('Achira', 'AC', 'blue'),
  ('Hasuwan', 'HW', 'red'),
  ('Taofix', 'TF', 'purple'),
  ('Kritchanon', 'KN', 'blue');


-- Dishes
insert into dishes (
  category_id,
  chef_id,
  name,
  price,
  description,
  image_url,
  calories,
  spice_level,
  sugar_level,
  sort_order
) values

  -- Thai Classics
  (
    (select id from categories where slug = 'thai-classics'),
    (select id from chefs where name = 'Ilham'),
    'Pad Kra Pao Kai',
    55,
    'Stir-fried minced chicken with holy basil, served with rice and a fried egg.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/pad-kra-pao-kai.jpg',
    620,
    1,
    null,
    1
  ),
  (
    (select id from categories where slug = 'thai-classics'),
    (select id from chefs where name = 'Jutaporn'),
    'Vegetable Fried Rice',
    49,
    'Stir-fried vegetables with tofu, served with rice and a fried egg.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/vegetable-fried-rice.jpg',
    210,
    0,
    null,
    2
  ),
  (
    (select id from categories where slug = 'thai-classics'),
    (select id from chefs where name = 'Pawarit'),
    'Green Curry Chicken',
    60,
    'Coconut curry with chicken, Thai eggplant, and sweet basil.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/green-curry-chicken.jpg',
    480,
    1,
    null,
    3
  ),

  -- Exclusive Specials
  (
    (select id from categories where slug = 'exclusive-specials'),
    (select id from chefs where name = 'Pawarit'),
    'Massaman Curry',
    89,
    'A rich, flavorful curry made with coconut milk, potatoes, peanuts, and your choice of meat or tofu.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/massaman-curry.jpg',
    800,
    1,
    null,
    1
  ),
  (
    (select id from categories where slug = 'exclusive-specials'),
    (select id from chefs where name = 'Saokee'),
    'Pad Thai',
    79,
    'A delicious stir-fried noodle dish with a perfect balance of sweet, sour, and savory flavors.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/pad-thai.jpg',
    450,
    0,
    null,
    2
  ),
  (
    (select id from categories where slug = 'exclusive-specials'),
    (select id from chefs where name = 'Sutthiwong'),
    'Tom Yum Goong',
    65,
    'Hot and sour soup with prawns, lemongrass, and lime leaves.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/tom-yum-goong.jpg',
    480,
    2,
    null,
    3
  ),

  -- Dessert Delights
  (
    (select id from categories where slug = 'dessert-delights'),
    (select id from chefs where name = 'Attaporn'),
    'Mango Sticky Rice',
    69,
    'A sweet and creamy Thai dessert made with sticky rice, fresh mango, and coconut milk.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/mango-sticky-rice.jpg',
    500,
    null,
    2,
    1
  ),
  (
    (select id from categories where slug = 'dessert-delights'),
    (select id from chefs where name = 'Apisit'),
    'Khanom Krok',
    19,
    'A delicious sweet rice cake with a crispy exterior and soft, creamy interior.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/khanom-krok.jpg',
    250,
    null,
    1,
    2
  ),
  (
    (select id from categories where slug = 'dessert-delights'),
    (select id from chefs where name = 'Achira'),
    'Lod Chong',
    25,
    'A refreshing Thai dessert made with pandan-flavored rice noodles, coconut milk, and crushed ice.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/lod-chong.jpg',
    350,
    null,
    1,
    3
  ),

  -- Drinks & Beverages
  (
    (select id from categories where slug = 'drinks-beverages'),
    (select id from chefs where name = 'Hasuwan'),
    'Thai Iced Tea',
    39,
    'A sweet and creamy Thai beverage made with black tea, milk, and sugar.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/thai-iced-tea.jpg',
    300,
    null,
    2,
    1
  ),
  (
    (select id from categories where slug = 'drinks-beverages'),
    (select id from chefs where name = 'Taofix'),
    'Tala Cocoa',
    59,
    'A highly popular, viral craft cocoa brand and vintage food truck cafe based in Nakhon Si Thammarat, Thailand.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/tala-cocoa.jpg',
    250,
    null,
    1,
    2
  ),
  (
    (select id from categories where slug = 'drinks-beverages'),
    (select id from chefs where name = 'Kritchanon'),
    'Nam Kek Huay',
    15,
    'A refreshing, sweet floral beverage made by boiling dried yellow chrysanthemum flowers and sweetening them with cane or rock sugar.',
    'https://YOUR-PROJECT-REF.supabase.co/storage/v1/object/public/dish-images/nam-kek-huay.jpg',
    150,
    null,
    1,
    3
  );


-- Ingredients
insert into dish_ingredients (dish_id, ingredient) values
  ((select id from dishes where name = 'Pad Kra Pao Kai'), 'Minced chicken'),
  ((select id from dishes where name = 'Pad Kra Pao Kai'), 'Holy basil'),
  ((select id from dishes where name = 'Pad Kra Pao Kai'), 'Chili & garlic'),

  ((select id from dishes where name = 'Vegetable Fried Rice'), 'Vegetables'),
  ((select id from dishes where name = 'Vegetable Fried Rice'), 'Tofu'),
  ((select id from dishes where name = 'Vegetable Fried Rice'), 'Carrots & garlic'),

  ((select id from dishes where name = 'Green Curry Chicken'), 'Chicken'),
  ((select id from dishes where name = 'Green Curry Chicken'), 'Coconut milk'),
  ((select id from dishes where name = 'Green Curry Chicken'), 'Thai eggplant'),

  ((select id from dishes where name = 'Massaman Curry'), 'Beef'),
  ((select id from dishes where name = 'Massaman Curry'), 'Coconut milk'),
  ((select id from dishes where name = 'Massaman Curry'), 'Peanuts & potatoes'),

  ((select id from dishes where name = 'Pad Thai'), 'Rice noodles'),
  ((select id from dishes where name = 'Pad Thai'), 'Shrimp'),
  ((select id from dishes where name = 'Pad Thai'), 'Peanuts & eggs'),

  ((select id from dishes where name = 'Tom Yum Goong'), 'Prawns'),
  ((select id from dishes where name = 'Tom Yum Goong'), 'Lemongrass'),
  ((select id from dishes where name = 'Tom Yum Goong'), 'Kaffir lime leaves'),

  ((select id from dishes where name = 'Mango Sticky Rice'), 'Sticky rice'),
  ((select id from dishes where name = 'Mango Sticky Rice'), 'Coconut milk'),
  ((select id from dishes where name = 'Mango Sticky Rice'), 'Fresh mango'),

  ((select id from dishes where name = 'Khanom Krok'), 'Sticky rice'),
  ((select id from dishes where name = 'Khanom Krok'), 'Coconut milk'),
  ((select id from dishes where name = 'Khanom Krok'), 'Sugar'),

  ((select id from dishes where name = 'Lod Chong'), 'Flour'),
  ((select id from dishes where name = 'Lod Chong'), 'Pandan'),
  ((select id from dishes where name = 'Lod Chong'), 'Coconut milk'),

  ((select id from dishes where name = 'Thai Iced Tea'), 'Black tea'),
  ((select id from dishes where name = 'Thai Iced Tea'), 'Milk'),
  ((select id from dishes where name = 'Thai Iced Tea'), 'Sugar'),

  ((select id from dishes where name = 'Tala Cocoa'), 'Cocoa'),
  ((select id from dishes where name = 'Tala Cocoa'), 'Milk'),
  ((select id from dishes where name = 'Tala Cocoa'), 'Sugar'),

  ((select id from dishes where name = 'Nam Kek Huay'), 'Chrysanthemum'),
  ((select id from dishes where name = 'Nam Kek Huay'), 'Sugar');


-- Allergens
insert into dish_allergens (dish_id, allergen) values
  ((select id from dishes where name = 'Pad Kra Pao Kai'), 'Egg'),
  ((select id from dishes where name = 'Vegetable Fried Rice'), 'Egg'),
  ((select id from dishes where name = 'Green Curry Chicken'), 'Milk (coconut)'),

  ((select id from dishes where name = 'Massaman Curry'), 'Peanuts'),
  ((select id from dishes where name = 'Massaman Curry'), 'Shellfish'),
  ((select id from dishes where name = 'Massaman Curry'), 'Eggs'),

  ((select id from dishes where name = 'Pad Thai'), 'Peanuts'),
  ((select id from dishes where name = 'Pad Thai'), 'Shellfish'),
  ((select id from dishes where name = 'Pad Thai'), 'Eggs'),

  ((select id from dishes where name = 'Tom Yum Goong'), 'Milk (coconut)'),
  ((select id from dishes where name = 'Tom Yum Goong'), 'Shrimp'),

  ((select id from dishes where name = 'Mango Sticky Rice'), 'Coconut'),
  ((select id from dishes where name = 'Khanom Krok'), 'Coconut'),
  ((select id from dishes where name = 'Lod Chong'), 'Coconut'),

  ((select id from dishes where name = 'Thai Iced Tea'), 'Milk'),
  ((select id from dishes where name = 'Tala Cocoa'), 'Milk'),
  ((select id from dishes where name = 'Nam Kek Huay'), 'Chrysanthemum');
