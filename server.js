const express = require("express");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

app.post("/hash", async (req, res) => {
    const crypto = require("crypto");
    const hash = crypto
        .createHash("sha256")
        .update(req.body.data)
        .digest("hex");

    res.json({ hash });
});

app.listen(5000, () => {
    console.log("Server running on port 5000");
});
