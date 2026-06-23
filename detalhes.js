const express = require("express");
const app = express();

const eventos = [
  { id: 1, nome: "Festa", data: "2026-06-25", local: "Centro" },
  { id: 2, nome: "Show", data: "2026-06-30", local: "Teatro" }
];

// API que manda os eventos
app.get("/api/evento", (req, res) => {
  res.json(evento);
});

// API de 1 evento específico
app.get("/api/evento/:id", (req, res) => {
  const evento = evento.find(e => e.id == req.params.id);
  res.json(evento);
});

app.listen(3000, () => console.log("Rodando na porta 3000"));