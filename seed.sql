-- Starter data. Run this once, after schema.sql.
-- Every recipe credits where it came from. The steps are written in our own words.
-- There is no added salt or sugar in any recipe.
-- calories, protein (grams) and iron (milligrams) are estimates for one small serving,
-- worked out from the amounts and the USDA FoodData Central values.
-- Iron is empty for the pancakes, because it depends on the brand of baby cereal.

INSERT INTO dapurada_recipes
(name, category, age, chef, ingredients, instructions, video_url, calories, protein, iron) VALUES
(
  'Yogurt Mangga',
  'Snack',
  '1-2 years',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['mango', 'yogurt', 'milk'],
  'Amounts: 1 cup ripe mango, 1 cup plain yogurt with no sugar, 1 to 2 tbsp milk.
Makes 2 small servings.
1. Mash half of the mango until smooth.
2. Stir in the yogurt and milk.
3. Cut the rest of the mango into tiny soft pieces and mix them in.',
  NULL,
  130,
  5,
  0.2
),
(
  'Nasi Ikan Merah Tomato',
  'Rice and pasta',
  '1-2 years',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['rice', 'fish', 'tomato', 'garlic', 'shallot'],
  'Amounts: 3 tbsp rice, 50g fish, 1 small tomato, a little garlic and shallot, 3/4 cup water.
Makes 1 small serving.
1. Check the fish carefully and remove every bone.
2. Cook the rice, fish, garlic and shallot in the water until almost soft.
3. Add the tomato and cook for 5 to 7 minutes.
4. Break it into small pieces and let it cool.',
  NULL,
  200,
  14,
  0.6
),
(
  'Nasi Ayam Labu',
  'Rice and pasta',
  '1-2 years',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['rice', 'chicken', 'pumpkin', 'garlic', 'shallot'],
  'Amounts: 3 tbsp rice, 40g chicken, 1/4 cup pumpkin, a little garlic and shallot, 3/4 cup water.
Makes 1 small serving.
1. Cut the chicken and pumpkin into tiny cubes.
2. Cook the rice, chicken, garlic and shallot in the water until almost soft.
3. Add the pumpkin and cook for 5 to 7 minutes.
4. Mash it a little if needed, then let it cool.',
  NULL,
  190,
  12,
  0.7
),
(
  'Mac and Cheese for Toddlers',
  'Rice and pasta',
  '1-2 years',
  'Che Sayang Kitchen (adapted for toddlers)',
  ARRAY['macaroni', 'milk', 'cheese', 'butter', 'flour'],
  'Amounts: 30g macaroni, 60ml milk, 15g cheddar, 1 tsp butter, 2 tsp flour.
Makes 1 small serving.
1. Boil the macaroni in plain water until very soft.
2. Melt the butter, stir in the flour, then add the milk slowly.
3. Add the cheese and stir until smooth.
4. Mix in the macaroni, cut it small and let it cool.
The video is the family version. This one leaves out the salt, cream and spice mix.',
  'https://www.youtube.com/watch?v=uUyMDjbEgvw',
  260,
  10,
  0.5
),
(
  'Bubur Ayam Halia for Toddlers',
  'Puree and porridge',
  '1-2 years',
  'Che Nom (adapted for toddlers)',
  ARRAY['rice', 'chicken', 'ginger'],
  'Amounts: 2 tbsp rice, 30g chicken, 1 slice of ginger, 1 cup water.
Makes 1 small serving.
1. Simmer the chicken and ginger in the water until cooked.
2. Take both out. Throw away the ginger and shred the chicken finely.
3. Cook the rice in the same water until it is a soft porridge.
4. Mix in the chicken and let it cool.
The video is the family version. This one leaves out the salt, chicken stock, pepper and chilli.',
  'https://www.youtube.com/watch?v=0n3qyrMXlnc',
  125,
  9,
  0.3
),
(
  'Sup Ayam for Toddlers',
  'Soup',
  '1-2 years',
  'Che Nom (adapted for toddlers)',
  ARRAY['chicken', 'potato', 'carrot', 'garlic', 'ginger', 'shallot'],
  'Amounts: 30g chicken, 50g potato, 20g carrot, a little garlic, ginger and shallot, 1 1/2 cups water.
Makes 1 small serving.
1. Simmer the chicken, garlic, ginger and shallot until the chicken is cooked.
2. Add the potato and carrot in small cubes. Cook until very soft.
3. Take out the ginger.
4. Shred the chicken, squash the vegetables a little and let it cool.
The video is the family version. This one leaves out the salt, stock cube, pepper and soup spices.',
  'https://www.youtube.com/watch?v=Z9qzOLAR4nY',
  85,
  8,
  0.6
),
(
  'Bebola Ayam Brokoli',
  'Finger food',
  '9-11 months',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['chicken', 'broccoli', 'carrot', 'potato', 'onion', 'garlic', 'rice'],
  'Amounts: 100g chicken, 1/2 cup broccoli, 1/2 carrot, 1 small potato, 1/4 onion, 1 garlic clove, 2 tbsp soft cooked rice.
Makes 2 small servings.
1. Chop everything very finely.
2. Fry the garlic and onion in 1 tsp oil. Add the chicken, carrot, potato and broccoli.
3. Mix with the rice and a little water, then mash.
4. Roll into small balls and steam for 20 to 25 minutes.
5. Break them into soft pieces before serving.',
  NULL,
  160,
  14,
  0.9
),
(
  'Telur Hancur Bayam',
  'Egg',
  '9-11 months',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['egg', 'spinach'],
  'Amounts: 1 egg, a small handful of spinach, 1/2 tsp oil.
Makes 1 small serving.
1. Chop the spinach very finely and cook it in the oil until soft.
2. Add the beaten egg on low heat.
3. Stir and break it up until the egg is fully cooked.
4. Let it cool.',
  NULL,
  95,
  7,
  1.3
),
(
  'Nasi Lembut Daging Brokoli',
  'Rice and pasta',
  '9-11 months',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['rice', 'beef', 'broccoli'],
  'Amounts: 2 tbsp rice, 30g minced beef, 3 to 4 small broccoli pieces, 1 1/2 cups water.
Makes 2 small servings.
1. Cook the rice and beef in the water until the rice is very soft.
2. Add finely chopped broccoli and cook for 2 to 3 minutes.
3. Mash it roughly and let it cool.',
  NULL,
  80,
  4,
  0.6
),
(
  'Baby Banana Pancakes',
  'Finger food',
  '6-8 months',
  'Ciera Sideri',
  ARRAY['banana', 'egg', 'baby cereal'],
  'Amounts: 1 ripe banana, 1 egg, about 1/2 cup baby cereal, a little water.
Makes 2 small servings.
1. Mash the banana, then mix in the egg and cereal.
2. Add water if it is too thick.
3. Cook small pancakes on low heat until cooked through.
4. Let them cool and cut into soft strips.',
  'https://www.youtube.com/watch?v=6shtySfNukI',
  135,
  5,
  NULL
),
(
  'Ayam Lemak Manis Puree',
  'Puree and porridge',
  '6-8 months',
  'Amalina Mohd Daud',
  ARRAY['chicken', 'sweet potato', 'carrot', 'white radish', 'cheese'],
  'Amounts: 50g minced chicken, 1 sweet potato, 1 carrot, 1 white radish, 25g cheddar, 1 tbsp oil.
Makes 6 small servings.
1. Cook the chicken in the oil until done.
2. Steam the sweet potato, carrot and radish until soft.
3. Blend everything with the cheese until smooth.
4. Let it cool.',
  'https://www.youtube.com/watch?v=J12HWhNoW8k',
  75,
  3,
  0.3
),
(
  'Bubur Ikan Keledek',
  'Puree and porridge',
  '6-8 months',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['rice', 'fish', 'sweet potato'],
  'Amounts: 2 tbsp rice, 2 to 3 tbsp fish, 2 to 3 tbsp sweet potato.
Makes 2 small servings.
1. Cook the rice in plenty of water until it is a soft porridge.
2. Boil the fish, then remove every bone and the skin.
3. Steam the sweet potato until soft.
4. Blend everything until smooth. Add breast milk or formula if it is too thick.',
  NULL,
  80,
  5,
  0.2
),
(
  'Bubur Ayam Labu',
  'Puree and porridge',
  '6-8 months',
  'JomEbook (200 Resipi Baby Real Food)',
  ARRAY['rice', 'chicken', 'pumpkin'],
  'Amounts: 2 tbsp rice, 2 to 3 tbsp chicken, 2 to 3 tbsp pumpkin.
Makes 2 small servings.
1. Cook the rice in plenty of water until it is a soft porridge.
2. Boil the chicken until fully cooked and soft.
3. Steam the pumpkin until soft.
4. Blend everything until smooth. Add breast milk or formula if it is too thick.',
  NULL,
  75,
  5,
  0.3
);

INSERT INTO dapurada_items (name, status) VALUES
('rice', 'have'),
('egg', 'have'),
('chicken', 'have'),
('pumpkin', 'have'),
('potato', 'have'),
('sweet potato', 'have'),
('carrot', 'have'),
('garlic', 'have'),
('shallot', 'have'),
('ginger', 'have'),
('onion', 'have'),
('banana', 'have'),
('tomato', 'have'),
('milk', 'have');
