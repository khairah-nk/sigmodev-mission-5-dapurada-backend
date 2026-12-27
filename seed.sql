-- Starter data. Run this once, after schema.sql.
-- Every recipe credits the chef and links to their own video.
-- The steps are short summaries. Watch the video for the full recipe.
-- Garnishes and optional ingredients are left out.
-- Salt, sugar, oil and water are not listed, because most kitchens have them.

INSERT INTO dapurada_recipes (name, category, chef, ingredients, instructions, video_url) VALUES
(
  'Sotong Goreng Kunyit',
  'Seafood',
  'Che Nom',
  ARRAY['squid', 'turmeric', 'garlic', 'ginger', 'onion', 'carrot', 'long bean', 'chilli', 'oyster sauce', 'tamarind'],
  '1. Coat the squid in turmeric and salt.
2. Fry it quickly on high heat, then take it out.
3. Fry the garlic, ginger and onion until they smell good.
4. Add the vegetables, oyster sauce and a little tamarind water.
5. Put the squid back in and mix.',
  'https://www.youtube.com/watch?v=9j7DdBekd5U'
),
(
  'Udang Masak Lemak Cili Api',
  'Seafood',
  'Che Nom',
  ARRAY['prawn', 'shallot', 'garlic', 'turmeric', 'chilli', 'long bean', 'lemongrass', 'coconut milk', 'tamarind'],
  '1. Blend the shallots, garlic, turmeric and chillies.
2. Simmer the paste with water, lemongrass and tamarind.
3. Add the long beans and coconut milk on low heat, and keep stirring.
4. Add the prawns last and cook for 2 to 3 minutes.',
  'https://www.youtube.com/watch?v=5wvZ0EiR3qM'
),
(
  'Nasi Goreng Kampung',
  'Rice and noodles',
  'Che Nom',
  ARRAY['rice', 'egg', 'chicken', 'anchovies', 'water spinach', 'chilli', 'garlic', 'shallot', 'belacan'],
  '1. Fry the anchovies until crispy and keep them aside.
2. Pound the chillies, garlic, shallots and belacan into a paste.
3. Fry the paste, then cook the chicken in it.
4. Add cold rice and fry on high heat.
5. Mix in the water spinach. Serve with a fried egg and the anchovies.',
  'https://www.youtube.com/watch?v=MgNkMXo79e8'
),
(
  'Ayam Cili Santan',
  'Chicken',
  'Che Sayang Kitchen',
  ARRAY['chicken', 'chilli', 'turmeric', 'ginger', 'garlic', 'onion', 'lemongrass', 'tamarind', 'coconut milk'],
  '1. Fry the chicken until golden.
2. Blend the chillies, turmeric, ginger, garlic and onion.
3. Cook the paste with the lemongrass until it smells good.
4. Add the tamarind and coconut milk, then simmer gently.
5. Add the chicken and coat it in the sauce.',
  'https://www.youtube.com/watch?v=v-zCLn_ECRk'
),
(
  'Ayam Masak Cili Padi',
  'Chicken',
  'Che Nom',
  ARRAY['chicken', 'potato', 'turmeric', 'chilli', 'onion', 'garlic', 'lemongrass', 'tomato', 'oyster sauce', 'lime leaves'],
  '1. Rub the chicken with turmeric and salt, then fry it with the potatoes.
2. Blend the chillies, onion and garlic.
3. Cook the paste with the lemongrass.
4. Add the tomatoes, oyster sauce and lime leaves.
5. Mix in the chicken and potatoes.',
  'https://www.youtube.com/watch?v=MvCuNeuLMJY'
),
(
  'Tauhu Sambal Bawang',
  'Vegetables and tofu',
  'Che Sayang Kitchen',
  ARRAY['tofu', 'chilli', 'shallot'],
  '1. Fry the tofu until golden.
2. Chop or pound the chillies and shallots.
3. Cook them in hot oil with sugar and salt.
4. Spoon the sambal over the tofu.',
  'https://www.youtube.com/watch?v=SiiMhzDXRhg'
),
(
  'Telur Masak Kicap',
  'Egg',
  'Che Nom',
  ARRAY['egg', 'shallot', 'garlic', 'ginger', 'chilli', 'tomato', 'oyster sauce', 'sweet soy sauce'],
  '1. Fry the eggs in plenty of hot oil until the edges are crispy.
2. Fry the shallots, garlic and ginger, then add the chillies.
3. Add the tomato, oyster sauce and sweet soy sauce.
4. Let the sauce thicken, then add the eggs.',
  'https://www.youtube.com/watch?v=QtZdhcFSaVY'
),
(
  'Telur Sambal Kicap',
  'Egg',
  'Che Sayang Kitchen',
  ARRAY['egg', 'chilli', 'garlic', 'onion', 'oyster sauce', 'sweet soy sauce'],
  '1. Cook the eggs the way you like them.
2. Chop the chillies, garlic and onion, then fry them.
3. Add the oyster sauce and sweet soy sauce.
4. Pour the sambal over the eggs.',
  'https://www.youtube.com/watch?v=YQKyZQpJEwk'
),
(
  'Asam Pedas Daging Tetel',
  'Beef',
  'Che Nom',
  ARRAY['beef', 'shallot', 'onion', 'garlic', 'ginger', 'turmeric', 'chilli', 'mixed spices', 'belacan', 'lemongrass', 'tamarind', 'lime leaves', 'tomato'],
  '1. Blend the shallots, garlic, ginger, turmeric, spices and belacan.
2. Blend the chillies on their own.
3. Fry the onion, lemongrass and both pastes until the oil separates.
4. Add the beef and water. Simmer until soft, about 1 hour 30 minutes.
5. Add the tamarind water a little at a time, then the lime leaves and tomatoes.',
  'https://www.youtube.com/watch?v=mezN_t_vlU4'
),
(
  'Asam Pedas Ikan Merah',
  'Seafood',
  'Che Nom',
  ARRAY['fish', 'chilli', 'garlic', 'shallot', 'onion', 'ginger', 'turmeric', 'candlenut', 'belacan', 'lemongrass', 'tamarind', 'tomato'],
  '1. Blend the chillies, garlic, shallots, onion, ginger, turmeric, candlenuts and belacan.
2. Fry the paste with the lemongrass until the oil separates.
3. Add water, then the tamarind water a little at a time.
4. Simmer the sauce, then add the fish and tomatoes.
5. Cook gently until the fish is done.',
  'https://www.youtube.com/watch?v=buI1DIByjO4'
),
(
  'Bihun Goreng Sarapan',
  'Rice and noodles',
  'Che Nom',
  ARRAY['noodles', 'chicken', 'cabbage', 'chilli', 'shallot', 'garlic', 'anchovies', 'sweet soy sauce', 'oyster sauce'],
  '1. Soak the bihun (rice noodles) in water until soft, then drain.
2. Blend the chillies, shallots, garlic and anchovies.
3. Fry the paste, then cook the chicken in it.
4. Add the sauces and a little water.
5. Add the bihun and cabbage, and mix until dry.',
  'https://www.youtube.com/watch?v=9H-TuedMsdA'
),
(
  'Kuetiau Ladna',
  'Rice and noodles',
  'Che Nom',
  ARRAY['noodles', 'sweet soy sauce', 'prawn', 'squid', 'chicken', 'garlic', 'chilli', 'carrot', 'bok choy', 'oyster sauce', 'flour', 'egg', 'tomato'],
  '1. Fry the kuetiau (flat noodles) with the sweet soy sauce and set aside.
2. Fry the garlic and chillies, then add the chicken, prawns and squid.
3. Add water, oyster sauce and the vegetables.
4. Thicken the sauce with cornflour mixed in water, then stir in the egg.
5. Pour the sauce over the noodles.',
  'https://www.youtube.com/watch?v=4d5nGll4bsI'
),
(
  'Tauhu Goreng Crispy',
  'Vegetables and tofu',
  'Che Nom',
  ARRAY['tofu', 'flour', 'chilli', 'shallot', 'garlic', 'sweet soy sauce'],
  '1. Mix the flour with water, salt and pepper to make a batter.
2. Coat the tofu and deep-fry until crispy.
3. Chop or pound the chillies, shallots and garlic, then fry them.
4. Add the sweet soy sauce to make a dip.
5. Serve the tofu hot with the dip.',
  'https://www.youtube.com/watch?v=8HG59vYxSkQ'
),
(
  'Udang Goreng Assam',
  'Seafood',
  'Che Sayang Kitchen',
  ARRAY['prawn', 'tamarind', 'soy sauce', 'chilli', 'garlic'],
  '1. Mix the prawns with the tamarind, soy sauce and sugar.
2. Fry the garlic and chillies until they smell good.
3. Add the prawns and cook on high heat until the sauce is sticky.',
  'https://www.youtube.com/watch?v=tigCC9-gFzg'
);

INSERT INTO dapurada_items (name, status) VALUES
('egg', 'have'),
('rice', 'have'),
('garlic', 'have'),
('onion', 'have'),
('shallot', 'have'),
('ginger', 'have'),
('chilli', 'have'),
('tomato', 'have'),
('potato', 'have'),
('turmeric', 'have'),
('lemongrass', 'have'),
('lime leaves', 'have'),
('tamarind', 'have'),
('coconut milk', 'have'),
('oyster sauce', 'have'),
('sweet soy sauce', 'have');
