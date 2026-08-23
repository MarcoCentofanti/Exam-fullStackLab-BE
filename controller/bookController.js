const connection = require("../data/db");

function index(req, res) {
  const sql = "SELECT * FROM books";

  connection.query(sql, (err, result) => {
    if (err) {
      return res.status(500).json({ error: "Database query failed" });
    }
    res.json(result);
  });
}

function show(req, res) {
  const bookSql = "SELECT * FROM books WHERE id = ?";
  const reviewsSql =
    "SELECT reviews.id, reviews.name, reviews.vote, reviews.text, reviews.created_at FROM reviews INNER JOIN books ON reviews.book_id = books.id WHERE books.id = ?";
  const id = Number(req.params.id);
  let book;

  connection.query(bookSql, [id], (err, result) => {
    if (err) {
      return res.status(500).json({ error: "Database query failed" });
    }
    if (result.length === 0) {
      return res.status(404).json({ error: "Book not found" });
    }
    book = result[0];

    connection.query(reviewsSql, [id], (err, reviewsResult) => {
      if (err) {
        return res.status(500).json({ error: "Database query failed" });
      }
      book.reviews = reviewsResult;
      res.json(book);
    });
  });
}

function store(req, res) {
  const sql =
    "INSERT INTO books (title, author, publication_year, abstract, image) VALUE (?,?,?,?,?)";
  const { title, author, publication_year, abstract, image } = req.body;

  connection.query(
    sql,
    [title, author, publication_year, abstract, image],
    (err, result) => {
      if (err) {
        return res.status(500).json({ error: "Database query failed" });
      }
      res.sendStatus(201);
    },
  );
}

function update(req, res) {
  const id = Number(req.params.id);
  const { title, author, publication_year, abstract, image } = req.body;

  const sql =
    "UPDATE books SET title=?, author=?, publication_year=?, abstract=?, image=? WHERE id = ?";

  connection.query(
    sql,
    [title, author, publication_year, abstract, image, id],
    (err, result) => {
      if (err) {
        return res.status(500).json({ error: "Database query failed" });
      }
      if (result.affectedRows === 0) {
        return res.status(404).json({ error: "Book not found" });
      }
      res.json({ message: "Book updated successfully" });
    },
  );
}

function destroy(req, res) {
  const id = Number(req.params.id);
  const sql = "DELETE FROM books WHERE id = ?";

  connection.query(sql, [id], (err, result) => {
    if (err) {
      return res.status(500).json({ error: "Database query failed" });
    }
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: "Book not found" });
    }
    res.sendStatus(200);
  });
}

module.exports = { index, show, store, update, destroy };
