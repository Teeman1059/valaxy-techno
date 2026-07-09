const express = require('express');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;
const DATA_FILE = path.join(__dirname, 'data', 'applications.json');

// Middleware
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(express.static('public'));

// Ensure data file exists
if (!fs.existsSync(DATA_FILE)) {
  fs.writeFileSync(DATA_FILE, JSON.stringify([], null, 2));
}

// API: Submit application
app.post('/api/apply', (req, res) => {
  try {
    const application = {
      id: Date.now().toString(),
      submittedAt: new Date().toISOString(),
      ...req.body
    };

    const applications = JSON.parse(fs.readFileSync(DATA_FILE, 'utf8'));
    applications.push(application);
    fs.writeFileSync(DATA_FILE, JSON.stringify(applications, null, 2));

    res.json({ success: true, message: 'Application submitted successfully!' });
  } catch (error) {
    console.error('Error saving application:', error);
    res.status(500).json({ success: false, message: 'Error submitting application. Please try again.' });
  }
});

// API: Get all applications (admin)
app.get('/api/applications', (req, res) => {
  try {
    const applications = JSON.parse(fs.readFileSync(DATA_FILE, 'utf8'));
    res.json(applications);
  } catch (error) {
    res.status(500).json({ error: 'Error reading applications' });
  }
});

app.listen(PORT, () => {
  console.log(`ATAO Trucking server running at http://localhost:${PORT}`);
});
