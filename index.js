
import express from "express";

const app = express();
app.use(express.json());

app.get("/", (req, res) => {
  res.json({
    name: "Roblox MCP",
    status: "online",
    message: "Servidor iniciado!"
  });
});

app.get("/health", (req, res) => {
  res.json({ status: "ok" });
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
