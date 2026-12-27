# AnakMakanApa API

AnakMakanApa means "what is my child eating?". Tell it what is in your kitchen, and it shows which baby and toddler recipes you can cook, for ages 6 months to 2 years. Missing ingredients go on a grocery list.

This is the API. The website is in [dapurada-frontend](https://github.com/khairah-nk/sigmodev-mission-5-dapurada-frontend).

**Live API:** https://sigmodev-mission-5-dapurada-backend.vercel.app

Built with Express and PostgreSQL (Supabase).

## Run it on your computer

1. Run `npm install`.
2. In Supabase, open the SQL Editor. Run `schema.sql`, then `seed.sql`.
3. Copy `.env.example` and name the copy `.env`.
4. In Supabase, click **Connect** and copy the **Session pooler** address. Paste it into `.env` after `DATABASE_URL=`, with your database password in it.
5. Run `npm run dev`, then open http://localhost:3000.

## Endpoints

| Method | Address | What it does |
|---|---|---|
| GET | `/recipes` | Get all recipes, newest first |
| GET | `/recipes/:id` | Get one recipe |
| POST | `/recipes` | Add a recipe |
| PATCH | `/recipes/:id` | Edit a recipe. Send only what changed. |
| PATCH | `/recipes/:id/cooked` | Add 1 to the cooked count |
| DELETE | `/recipes/:id` | Delete a recipe |
| GET | `/items` | Get all kitchen and grocery items |
| POST | `/items` | Add an item |
| PATCH | `/items/:id` | Change an item's status |
| DELETE | `/items/:id` | Remove an item |

### Add a recipe

```json
{
  "name": "Telur Dadar",
  "category": "Egg",
  "age": "1-2 years",
  "chef": "Mak",
  "ingredients": ["egg", "onion"],
  "instructions": "Beat the eggs, add the onion, then fry.",
  "video_url": "https://www.youtube.com/",
  "calories": 95,
  "protein": 7,
  "iron": 1.3
}
```

Only `name`, `category`, `age` and `ingredients` are required. `age` is `6-8 months`, `9-11 months` or `1-2 years`. Protein is in grams and iron is in milligrams, for one serving.

### Add an item

```json
{ "name": "egg", "status": "have" }
```

`status` is `have` (in the kitchen) or `to_buy` (on the grocery list).

### Errors

```json
{ "error": "Recipe not found" }
```

| Status | Meaning |
|---|---|
| 400 | Something you sent is missing or wrong |
| 404 | Not found |
| 500 | Something went wrong on the server |

## Recipe credits

- **Baby recipes:** Amalina Mohd Daud, Baby Led Weaning Baby Kaiya's Tummy, Bento Noods, c4cooking, Cerita Jasmine, Ciera Sideri, Dapur Emak Benjamin di Jerman, NikomoguBaby&Kids and Sajian Sedap
- **Family recipes we adapted for toddlers:** [Che Nom](https://www.youtube.com/@CheNom) and [Che Sayang Kitchen](https://www.youtube.com/@chesayangkitchen)
- **Ideas for what to cook:** *200 Resipi Baby Real Food* by JomEbook. The recipes themselves come from the videos.
- Every recipe links to its video. The steps are written in our own words.

AnakMakanApa is a student project and is not connected to them.

## Please note

Ages are only a guide, and nutrition numbers are estimates worked out from the amounts and typical USDA food values. This is not medical advice. Ask your doctor about allergies and feeding.
