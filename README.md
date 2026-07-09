# ATAO Trucking - Job Application Portal

A professional job application website for ATAO Trucking built with Node.js and Express.

## Features

- Professional landing page with company info and benefits
- Detailed driver application form (personal info, CDL details, employment history, certifications, references)
- Backend API that saves applications to a local JSON file
- Admin endpoint to view all submissions
- Responsive design for mobile and desktop
- Ready for local hosting or Azure deployment

## Quick Start

### Prerequisites
- [Node.js](https://nodejs.org/) (v16 or higher)

### Run Locally

```bash
# Install dependencies
npm install

# Start the server
npm start
```

The site will be available at **http://localhost:3000**

### View Submitted Applications

Visit `http://localhost:3000/api/applications` to see all submitted applications as JSON.

## Deploy to Azure VM

### One-Command Deploy

SSH into your Azure VM and run:

```bash
git clone https://github.com/Teeman1059/valaxy-techno.git
cd valaxy-techno
git checkout teeman1059-atao-trucking-website
chmod +x deploy.sh
./deploy.sh
```

The script will automatically:
1. Install Node.js, PM2, and Nginx
2. Configure Nginx as a reverse proxy (port 80 → 3000)
3. Start the app with PM2 (auto-restarts on crash/reboot)

### Azure NSG: Open Port 80

In the Azure Portal:
1. Go to **Sec-1 → Networking → Inbound port rules**
2. Add rule: **Port 80**, Protocol TCP, Action Allow

Your site will be live at `http://<VM-public-IP>`

## Project Structure

```
├── server.js           # Express server & API routes
├── package.json        # Dependencies and scripts
├── public/
│   ├── index.html      # Main page
│   ├── css/
│   │   └── styles.css  # Styling
│   ├── js/
│   │   └── app.js      # Frontend JavaScript
│   └── images/         # (Add company images here)
├── data/
│   └── applications.json  # Stored applications
└── README.md
```

## Customization

- Update company contact info in `public/index.html` (footer email)
- Add your logo image to `public/images/`
- Modify form fields in `public/index.html` as needed
- Change colors in `public/css/styles.css` (primary color: `#1a237e`)

## License

ISC
