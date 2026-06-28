const express = require("express");
const os = require("os");
const {Pool} = require("pg");
require("dotenv").config();

const app = express();
const port = process.env.PORT || 3001;

const pool = new Pool({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT,
    database: process.env.DB_NAME,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
});

const eventos = [];
// API que manda os eventos
app.get("/api/evento", async (req, res) => {
    try{
        const result = await pool.query(
            "SELECT * FROM EVENTO WHERE id = $1",
            [req.params.id]
        );
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: "Erro ao buscar eventos" });
    }
});