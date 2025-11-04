const express = require('express');
const app = express();
const PORT = 3000;

// Simple middleware to log requests
app.use((req, res, next) => {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});

// Define a route
app.get('/', (req, res) => {
  res.send('Hello, World! Express server is running on port 3000.');
});

// Define another route
app.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date().toISOString() });
});

// Start the server
app.listen(PORT, () => {
  console.log(`Server is listening on port ${PORT}`);
});