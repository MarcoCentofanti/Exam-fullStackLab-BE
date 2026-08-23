function notFound(req, res, next) {
  res.status(404).json({ error: 404, message: "Path not found" });
}

module.exports = notFound;
