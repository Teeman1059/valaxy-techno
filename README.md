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

## Deploy to Azure

### Option 1: Azure App Service

1. Install the [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
2. Login: `az login`
3. Create and deploy:

```bash
az webapp up --name atao-trucking --runtime "NODE:18-lts"
```

### Option 2: Azure Static Web Apps (with Azure Functions for backend)

For a serverless approach, you can split the static files and API into Azure Static Web Apps with an API folder.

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
