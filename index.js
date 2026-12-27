const express = require("express");
const path = require("path");
const cors = require("cors");
const { Pool } = require("pg");
require("dotenv").config();

const app = express();
app.use(cors());
app.use(express.json());

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: { rejectUnauthorized: false },
});

// The age groups a recipe can be for
const AGES = ["6-8 months", "9-11 months", "1-2 years"];

// Checks a recipe before saving it.
// Returns an error message, or "" if everything is fine.
function checkRecipe(recipe) {
  if (typeof recipe.name !== "string" || recipe.name.trim() === "") {
    return "Name is required";
  }

  if (typeof recipe.category !== "string" || recipe.category.trim() === "") {
    return "Category is required";
  }

  if (!AGES.includes(recipe.age)) {
    return "Age must be 6-8 months, 9-11 months or 1-2 years";
  }

  if (!Array.isArray(recipe.ingredients) || recipe.ingredients.length === 0) {
    return "Add at least one ingredient";
  }

  if (recipe.video_url) {
    const link = String(recipe.video_url);
    if (!link.startsWith("http://") && !link.startsWith("https://")) {
      return "Video link must start with http:// or https://";
    }
  }

  // Nutrition is optional, but it must be a number that is not negative
  const nutrition = [recipe.calories, recipe.protein, recipe.iron];
  for (const value of nutrition) {
    if (value && (typeof value !== "number" || value < 0)) {
      return "Calories, protein and iron must be numbers, 0 or more";
    }
  }

  return "";
}

// The home page shows a simple guide to the API
app.get("/", (req, res) => {
  res.sendFile(path.join(__dirname, "index.html"));
});

// ---------- Recipes ----------

// Get all recipes, newest first
app.get("/recipes", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM dapurada_recipes ORDER BY id DESC");
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Get one recipe
app.get("/recipes/:id", async (req, res) => {
  const { id } = req.params;
  if (isNaN(id)) {
    return res.status(400).json({ error: "Invalid recipe id" });
  }

  try {
    const result = await pool.query("SELECT * FROM dapurada_recipes WHERE id = $1", [id]);
    if (result.rows.length === 0) {
      return res.status(404).json({ error: "Recipe not found" });
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Add a recipe
app.post("/recipes", async (req, res) => {
  try {
    const { name, category, age, chef, ingredients, instructions, video_url } = req.body;
    const { calories, protein, iron } = req.body;

    const problem = checkRecipe(req.body);
    if (problem !== "") {
      return res.status(400).json({ error: problem });
    }

    // Lowercase, so "Egg" and "egg" are the same ingredient
    const lowercase = ingredients.map((item) => item.toLowerCase());

    const result = await pool.query(
      `INSERT INTO dapurada_recipes
       (name, category, age, chef, ingredients, instructions, video_url, calories, protein, iron)
       VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10) RETURNING *`,
      [name, category, age, chef, lowercase, instructions, video_url, calories, protein, iron]
    );
    res.status(201).json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Edit a recipe
app.patch("/recipes/:id", async (req, res) => {
  const { id } = req.params;
  if (isNaN(id)) {
    return res.status(400).json({ error: "Invalid recipe id" });
  }

  try {
    // 1. Get the recipe as it is now
    const found = await pool.query("SELECT * FROM dapurada_recipes WHERE id = $1", [id]);
    if (found.rows.length === 0) {
      return res.status(404).json({ error: "Recipe not found" });
    }
    const oldRecipe = found.rows[0];

    // 2. Copy the old values, then put the new ones on top
    const updated = { ...oldRecipe, ...req.body };

    const problem = checkRecipe(updated);
    if (problem !== "") {
      return res.status(400).json({ error: problem });
    }

    const lowercase = updated.ingredients.map((item) => item.toLowerCase());

    // 3. Save everything
    const result = await pool.query(
      `UPDATE dapurada_recipes
       SET name = $1, category = $2, age = $3, chef = $4, ingredients = $5,
           instructions = $6, video_url = $7, calories = $8, protein = $9, iron = $10
       WHERE id = $11 RETURNING *`,
      [
        updated.name,
        updated.category,
        updated.age,
        updated.chef,
        lowercase,
        updated.instructions,
        updated.video_url,
        updated.calories,
        updated.protein,
        updated.iron,
        id,
      ]
    );
    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Add 1 to the cooked count
app.patch("/recipes/:id/cooked", async (req, res) => {
  const { id } = req.params;
  if (isNaN(id)) {
    return res.status(400).json({ error: "Invalid recipe id" });
  }

  try {
    const result = await pool.query(
      "UPDATE dapurada_recipes SET times_cooked = times_cooked + 1 WHERE id = $1 RETURNING *",
      [id]
    );
    if (result.rows.length === 0) {
      return res.status(404).json({ error: "Recipe not found" });
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Delete a recipe
app.delete("/recipes/:id", async (req, res) => {
  const { id } = req.params;
  if (isNaN(id)) {
    return res.status(400).json({ error: "Invalid recipe id" });
  }

  try {
    const result = await pool.query("DELETE FROM dapurada_recipes WHERE id = $1 RETURNING *", [id]);
    if (result.rows.length === 0) {
      return res.status(404).json({ error: "Recipe not found" });
    }
    res.json({ message: "Recipe deleted", recipe: result.rows[0] });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// ---------- Kitchen and grocery items ----------
// status "have" = in the kitchen, status "to_buy" = on the grocery list

// Get all items
app.get("/items", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM dapurada_items ORDER BY name");
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Add an item
app.post("/items", async (req, res) => {
  try {
    const { name, status } = req.body;

    if (typeof name !== "string" || name.trim() === "") {
      return res.status(400).json({ error: "Name is required" });
    }
    if (status !== "have" && status !== "to_buy") {
      return res.status(400).json({ error: "Status must be have or to_buy" });
    }

    // Don't add the same item twice
    const lowercase = name.trim().toLowerCase();
    const found = await pool.query("SELECT * FROM dapurada_items WHERE name = $1", [lowercase]);
    if (found.rows.length > 0) {
      return res.status(400).json({ error: "Item is already on a list" });
    }

    const result = await pool.query(
      "INSERT INTO dapurada_items (name, status) VALUES ($1, $2) RETURNING *",
      [lowercase, status]
    );
    res.status(201).json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Change an item's status, for example when it is bought
app.patch("/items/:id", async (req, res) => {
  const { id } = req.params;
  if (isNaN(id)) {
    return res.status(400).json({ error: "Invalid item id" });
  }

  try {
    const { status } = req.body;
    if (status !== "have" && status !== "to_buy") {
      return res.status(400).json({ error: "Status must be have or to_buy" });
    }

    const result = await pool.query(
      "UPDATE dapurada_items SET status = $1 WHERE id = $2 RETURNING *",
      [status, id]
    );
    if (result.rows.length === 0) {
      return res.status(404).json({ error: "Item not found" });
    }
    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Remove an item
app.delete("/items/:id", async (req, res) => {
  const { id } = req.params;
  if (isNaN(id)) {
    return res.status(400).json({ error: "Invalid item id" });
  }

  try {
    const result = await pool.query("DELETE FROM dapurada_items WHERE id = $1 RETURNING *", [id]);
    if (result.rows.length === 0) {
      return res.status(404).json({ error: "Item not found" });
    }
    res.json({ message: "Item deleted", item: result.rows[0] });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Something went wrong" });
  }
});

// Any other address
app.use((req, res) => {
  res.status(404).json({ error: "Route not found" });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`AnakMakanApa API listening on port ${PORT}`);
});
