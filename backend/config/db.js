const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();

app.use(cors());
app.use(express.json());
// this is mysql connection
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: 'system',
  database: 'flutter_db'
});

db.connect((err) => {
  if (err) {
    console.log("Database connection failed:", err);
  } else {
    console.log("Connected to MySQL");
  }
});

app.post('/users', (req, res) => {

  const { name, email, password } = req.body;

  if (!name || !email || !password) {
    return res.status(400).json({
      success: false,
      message: "All fields are required"
    });
  }

  db.query(
    "SELECT * FROM users WHERE email = ?",
    [email],
    (err, result) => {

      if (err) {
        return res.status(500).json({
          success: false,
          message: "Database error"
        });
      }

      if (result.length > 0) {
        return res.status(400).json({
          success: false,
          message: "Email already registered"
        });
      }

      db.query(
        "INSERT INTO users (name, email, password) VALUES (?, ?, ?)",
        [name, email, password],
        (err, result) => {

          if (err) {
            return res.status(500).json({
              success: false,
              message: "Insert failed"
            });
          }

          res.status(201).json({
            success: true,
            message: "User registered successfully"
          });
        }
      );
    }
  );
});

app.post('/login', (req, res) => {

  const { email, password } = req.body;

  if (!email || !password) {
    return res.status(400).json({
      success: false,
      message: "Email & Password required"
    });
  }

  db.query(
    "SELECT * FROM users WHERE email = ?",
    [email],
    (err, result) => {

      if (err) {
        return res.status(500).json({
          success: false,
          message: "Database error"
        });
      }

      if (result.length === 0) {
        return res.status(401).json({
          success: false,
          message: "User not found"
        });
      }

      const user = result[0];

      if (user.password !== password) {
        return res.status(401).json({
          success: false,
          message: "Wrong password"
        });
      }

      // SUCCESS LOGIN
      res.json({
        success: true,
        message: "Login successful",
        user: {
          id: user.id,
          name: user.name,
          email: user.email
        }
      });
    }
  );
});


// ================= READ =================
app.get('/users', (req, res) => {
  db.query("SELECT id, name, email FROM users", (err, result) => {
    if (err) {
      return res.status(500).json({
        success: false,
        message: "Fetch failed"
      });
    }

    res.json({
      success: true,
      data: result
    });
  });
});


// ================= UPDATE =================
app.put('/users/:id', (req, res) => {

  const { name, email } = req.body;

  db.query(
    "UPDATE users SET name=?, email=? WHERE id=?",
    [name, email, req.params.id],
    (err, result) => {

      if (err) {
        return res.status(500).json({
          success: false,
          message: "Update failed"
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({
          success: false,
          message: "User not found"
        });
      }

      res.json({
        success: true,
        message: "User updated successfully"
      });
    }
  );
});


// ================= DELETE =================
app.delete('/users/:id', (req, res) => {

  db.query(
    "DELETE FROM users WHERE id=?",
    [req.params.id],
    (err, result) => {

      if (err) {
        return res.status(500).json({
          success: false,
          message: "Delete failed"
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({
          success: false,
          message: "User not found"
        });
      }

      res.json({
        success: true,
        message: "User deleted successfully"
      });
    }
  );
});


// ================= SERVER =================
app.listen(3000, () => {
  console.log("Server running on port 3000");
});