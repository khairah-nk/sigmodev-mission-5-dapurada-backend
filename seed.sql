-- Starter data. Run this once, after schema.sql.
-- Every recipe credits where it came from. The steps are written in our own words.
-- We leave out added salt and sugar. Cheese has a little salt of its own.
-- calories, protein (grams) and iron (milligrams) are estimates for one small serving,
-- worked out from the amounts and the USDA FoodData Central values.
-- The risotto calories and protein are the ones shown in its own video.
-- Iron is empty for the pancakes, because it depends on the brand of baby cereal.

INSERT INTO dapurada_recipes
(name, category, age, chef, ingredients, instructions, video_url, calories, protein, iron) VALUES
(
  'Mango Yogurt',
  'Snack',
  '9-11 months',
  'c4cooking',
  ARRAY['mango', 'yogurt'],
  'Amounts: 1/4 cup mango, 1/4 cup plain yogurt with no sugar, 2 tbsp water.
Makes 1 small serving.
1. Cut the mango into pieces and cook it in the water until soft.
2. Mash or blend it until smooth, then let it cool.
3. Stir in the yogurt.
The video shows 8 fruit yogurts for ages 6 months and up. This is the first one.',
  'https://www.youtube.com/watch?v=GTFv3YmVuEo',
  60,
  2,
  0.1
),
(
  'Risotto Ayam Labu',
  'Rice and pasta',
  '1-2 years',
  'Sajian Sedap',
  ARRAY['rice', 'chicken', 'pumpkin', 'cheese', 'shallot'],
  'Amounts: 40g rice, 50g chicken, 30g pumpkin, 20g grated cheddar, 1 shallot, 1 tsp oil, 300ml chicken stock with no salt.
Makes 2 small servings.
1. Chop the chicken finely and cut the pumpkin into tiny cubes.
2. Fry the shallot in the oil, then add the chicken and cook it through.
3. Add the rice and stock. Cook slowly until the rice is very soft.
4. Add the pumpkin and cook until soft.
5. Stir in the cheese and let it cool.
The video also uses a bay leaf and a little celery leaf.',
  'https://www.youtube.com/watch?v=b89Ac3bcVDA',
  155,
  9,
  0.4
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
  'Baked Chicken Veggie Meatballs',
  'Finger food',
  '9-11 months',
  'Bento Noods',
  ARRAY['chicken', 'egg', 'carrot', 'broccoli', 'breadcrumbs', 'cheese'],
  'Amounts: 450g minced chicken, 1 egg, 1/4 cup grated carrot, 1/3 cup chopped broccoli, 1/3 cup breadcrumbs, 3 tbsp grated parmesan.
Makes 8 small servings.
1. Mix everything in a bowl.
2. Roll into small balls, about 2.5cm wide.
3. Bake at 175C for 15 minutes, until cooked in the middle.
4. Let them cool and break them into small soft pieces. Do not serve them whole.',
  'https://www.youtube.com/watch?v=oQ67thSdfh0',
  110,
  12,
  0.8
),
(
  'Steamed Egg and Spinach',
  'Egg',
  '9-11 months',
  'Baby Led Weaning Baby Kaiya''s Tummy',
  ARRAY['egg', 'spinach', 'tomato', 'onion', 'cheese'],
  'Amounts: 4 eggs, 1/2 tomato, 1/2 onion, a handful of spinach, 1 tbsp grated parmesan.
Makes 6 small servings.
1. Chop the tomato, onion and spinach very finely.
2. Beat everything together with the eggs in a small dish.
3. Steam until the egg is fully set in the middle.
4. Let it cool and cut into soft strips.
The video also uses a little black pepper and garlic powder.',
  'https://www.youtube.com/watch?v=YDNWBidkjr0',
  60,
  5,
  0.8
),
(
  'Nasi Daging Brokoli',
  'Rice and pasta',
  '9-11 months',
  'Cerita Jasmine (adapted for babies)',
  ARRAY['rice', 'beef', 'broccoli', 'garlic', 'ginger'],
  'Amounts: 75g cooked rice, 50g minced beef, a few small broccoli pieces, a little garlic and ginger, 1 tbsp oil.
Makes 2 small servings.
1. Fry the chopped garlic and ginger in the oil.
2. Add the beef and cook until it is no longer pink.
3. Add a little water and simmer until soft. Add the broccoli and cook until very soft.
4. Mix with the rice, mash or chop it finely, and let it cool.
The video uses bottled oyster sauce. This one leaves it out, because it is salty.',
  'https://www.youtube.com/watch?v=5HLJVfeJA08',
  145,
  7,
  0.8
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
  'Bubur Ikan Tomato',
  'Puree and porridge',
  '6-8 months',
  'NikomoguBaby&Kids',
  ARRAY['rice', 'fish', 'tomato'],
  'Amounts: 100ml plain rice porridge, 40g white fish, 1/4 ripe tomato.
Makes 1 small serving.
1. Steam the fish for about 10 minutes.
2. Shred it very finely. Check for bones twice with your fingers.
3. Peel the tomato, take out the seeds and chop it finely.
4. Cook the fish and tomato in the porridge until it boils, then let it cool.
The video is for babies aged 7 to 8 months.',
  'https://www.youtube.com/watch?v=uUCAHyw1lCg',
  80,
  9,
  0.2
),
(
  'Puree Salmon Keledek',
  'Puree and porridge',
  '6-8 months',
  'c4cooking',
  ARRAY['salmon', 'sweet potato'],
  'Amounts: 100g salmon with no skin or bones, 100g sweet potato, 1 cup water.
Makes 4 small servings.
1. Check the salmon and remove every bone.
2. Cook the sweet potato and salmon in the water until soft and cooked through.
3. Blend until smooth and let it cool.',
  'https://www.youtube.com/watch?v=v9NimbJiaY0',
  75,
  5,
  0.2
),
(
  'Bubur Ayam Labu',
  'Puree and porridge',
  '6-8 months',
  'Dapur Emak Benjamin di Jerman',
  ARRAY['rice', 'chicken', 'pumpkin'],
  'Amounts: 85g rice, 1 chicken breast, 1/2 small pumpkin.
Makes 8 small servings.
1. Cook the rice in plenty of water until very soft.
2. Boil the chicken until fully cooked. Cook the pumpkin until soft.
3. Blend everything until smooth. Add water if it is too thick.
4. Let it cool. Freeze the extra in small portions.',
  'https://www.youtube.com/watch?v=1A3NZKdnT6s',
  80,
  7,
  0.6
),
(
  'Bebola Tauhu Sayur',
  'Finger food',
  '1-2 years',
  'Madam Y',
  ARRAY['tofu', 'egg', 'carrot', 'broccoli', 'shallot', 'tapioca flour'],
  'Amounts: 300g firm tofu, 1 egg, 40g grated carrot, 40g chopped broccoli, 1 shallot, about 4 tbsp tapioca flour, 1 tbsp oil.
Makes 4 small servings.
1. Squeeze the water out of the tofu, then mash it.
2. Mix in the egg, vegetables and flour until it holds together.
3. Roll into small balls.
4. Cook in the oil on medium heat, turning often, until cooked in the middle.
5. Let them cool and break them into small soft pieces. Do not serve them whole.
The video does not give amounts, so these are our own. It fries in more oil and adds homemade seasoning.',
  'https://www.youtube.com/watch?v=I_Lm2Fgwe2M',
  145,
  8,
  1.7
),
(
  'Sup Ayam Jagung',
  'Soup',
  '9-11 months',
  'IZZLY Baby Food Channel',
  ARRAY['chicken', 'corn', 'broccoli', 'carrot', 'tomato', 'onion', 'garlic'],
  'Amounts: 50g chicken breast, 1 corn cob, 1/2 small broccoli, a little carrot, 1/2 tomato, 1/2 small onion, a little garlic, 1 tsp oil, water to cover.
Makes 2 small servings.
1. Fry the onion and garlic in the oil until soft.
2. Add the carrot, broccoli, chicken and water.
3. Cut the corn off the cob and add it. Simmer until everything is very soft.
4. Take the skin off the tomato, chop it and cook it in the soup.
5. Shred the chicken finely, mash the corn and vegetables, and let it cool.
The video is for babies from 10 months. It serves the corn on the cob and uses whole cherry tomatoes, which can cause choking, so we cut and mash them.',
  'https://www.youtube.com/watch?v=-RFSP5ZUAuQ',
  120,
  9,
  0.8
),
(
  'Veggie Egg Muffins',
  'Egg',
  '9-11 months',
  'Hello Spoonful',
  ARRAY['egg', 'cheese', 'broccoli'],
  'Amounts: 4 eggs, 30g grated cheddar, 1/2 cup very finely chopped broccoli.
Makes 5 small servings.
1. Beat the eggs, then stir in the cheese.
2. Steam the broccoli until soft, mash it and mix it in.
3. Pour into a greased mini muffin tin.
4. Bake at 190C for 12 to 15 minutes, until the egg is fully set.
5. Let them cool and cut into soft strips.
This is the first recipe in the video. It uses cauliflower, and says any vegetable works. It also adds cumin and garlic powder.',
  'https://www.youtube.com/watch?v=oi0uvk9_jn8',
  85,
  7,
  0.8
),
(
  'Bubur Ayam Bayam',
  'Puree and porridge',
  '9-11 months',
  'Heni at Singapore',
  ARRAY['rice', 'chicken', 'carrot', 'spinach', 'garlic', 'ginger'],
  'Amounts: 6 tbsp rice, 1 chicken breast, 1 carrot, 1 cup spinach, 1 garlic clove, 2 slices of ginger, 600ml water.
Makes 6 small servings.
1. Simmer the chicken, garlic and ginger in the water until cooked.
2. Take them out. Throw away the ginger and shred the chicken finely.
3. Cook the rice in the same water until very soft. Add more water if needed.
4. Add the chopped carrot and cook until soft.
5. Add the spinach and chicken. Cook for 5 to 7 minutes, then let it cool.
The video is for babies aged 8 to 12 months.',
  'https://www.youtube.com/watch?v=A8aE74g-mPU',
  90,
  9,
  0.4
),
(
  'Bubur Oat Epal',
  'Puree and porridge',
  '9-11 months',
  'c4cooking',
  ARRAY['oats', 'apple'],
  'Amounts: 2 tbsp oats, 1/2 apple, 1 1/2 cups water.
Makes 1 small serving.
1. Peel the apple, take out the seeds and chop it.
2. Cook the apple in the water until very soft, then mash it.
3. Add the oats and cook until thick and soft.
4. Let it cool.
The video is for babies aged 7 to 12 months.',
  'https://www.youtube.com/watch?v=XNUTY-Z1j8s',
  75,
  2,
  0.5
),
(
  'Puree Betik',
  'Puree and porridge',
  '6-8 months',
  'Nutritionist Penang',
  ARRAY['papaya'],
  'Amounts: about 60g ripe papaya.
Makes 1 small serving.
1. Wash and peel the papaya, and take out all the seeds.
2. Cut it into small pieces.
3. Press it through a sieve with a spoon until smooth.
The video does not give an amount, so this one is our own.',
  'https://www.youtube.com/watch?v=nb4_ALX0jhU',
  25,
  0,
  0.1
),
(
  'Puree Avokado Pisang',
  'Puree and porridge',
  '6-8 months',
  'Little Nourish Kitchen',
  ARRAY['avocado', 'banana'],
  'Amounts: 1/2 ripe avocado, 1 ripe banana.
No cooking needed.
Makes 3 small servings.
1. Take the avocado out of its skin and remove the stone.
2. Peel the banana.
3. Mash or blend both together until smooth.
4. Serve it fresh, because avocado turns brown quickly.',
  'https://www.youtube.com/watch?v=tlkMpTaRRtQ',
  70,
  1,
  0.2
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
('milk', 'have'),
('cheese', 'have');
