const express = require("express");
const bookRouter = express.Router();

const bookController = require("../controller/bookController");

bookRouter.get("/", bookController.index);
bookRouter.get("/:id", bookController.show);
bookRouter.post("/", bookController.store);
bookRouter.put("/:id", bookController.update);
bookRouter.delete("/:id", bookController.destroy);

module.exports = bookRouter;
