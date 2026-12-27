# DapurAda API

DapurAda means "the kitchen has". Tell it what is in your kitchen, and it shows which recipes you can cook. Missing ingredients go on a grocery list.

This is the API. The website is in [dapurada-frontend](https://github.com/khairah-nk/sigmodev-mission-5-dapurada-frontend).

**Live API:** coming soon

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
  "chef": "Mak",
  "ingredients": ["egg", "onion"],
  "instructions": "Beat the eggs, add the onion, then fry.",
  "video_url": "https://www.youtube.com/"
}
```

Only `name`, `category` and `ingredients` are required.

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

The starter recipes are from [Che Nom](https://www.youtube.com/@CheNom) and [Che Sayang Kitchen](https://www.youtube.com/@chesayangkitchen). Each one links to the original video. The steps are short summaries in our own words. DapurAda is a student project and is not connected to them.
