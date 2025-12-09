const express = require("express");
const cors = require("cors");
const items = require("./data/items");

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());

let currentIndex = 0;

const getPayload = () => ({
    index: currentIndex,
    item: items[currentIndex],
    total: items.length
});

app.get("/item", (req, res) => {
    res.json(getPayload());
});

app.get("/item/next", (req, res) => {
    currentIndex = (currentIndex + 1) % items.length;
    res.json(getPayload());
});

app.get("/item/prev", (req, res) => {
    currentIndex = (currentIndex - 1 + items.length) % items.length;
    res.json(getPayload());
});

app.get("/item/:id", (req, res) => {
    const requestedIndex = Number(req.params.id);

    if (Number.isNaN(requestedIndex) || requestedIndex < 0 || requestedIndex >= items.length) {
        return res.status(400).json({
            error: "Invalid index provided.",
            total: items.length
        });
    }

    currentIndex = requestedIndex;
    res.json(getPayload());
});

app.listen(PORT, () => {
    console.log(`Backend server ready at http://localhost:${PORT}`);
});
