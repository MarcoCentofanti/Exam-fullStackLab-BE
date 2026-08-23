const express = require("express");
const cors = require("cors");
const bookRouter = require("./router/bookRouter");
const port = process.env.PORT;
const notFound = require("./middlewares/notFound");
const errorHandler = require("./middlewares/errorHandler");

const app = express();

app.use(express.static("public"));
app.use(express.json());
app.use(cors({ origin: ["http://localhost:5173"] }));

app.get("/", (req, res) => {
  res.send("Hello");
});

app.use("/api/books", bookRouter);

app.use(notFound);
app.use(errorHandler);

app.listen(port, () => {
  console.log(`Server in ascolto sulla porta ${process.env.PORT || 3000}`);
});
