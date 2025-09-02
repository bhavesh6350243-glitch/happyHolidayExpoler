# 🚀 Quick Setup Guide

## Prerequisites Installation

### 1. Install Node.js
Download and install Node.js from [nodejs.org](https://nodejs.org/)
```bash
# Verify installation
node --version
npm --version
```

### 2. Install PHP
#### Windows:
- Download XAMPP from [apachefriends.org](https://www.apachefriends.org/)
- Or install PHP separately from [php.net](https://php.net/)

#### macOS:
```bash
brew install php
```

#### Linux (Ubuntu/Debian):
```bash
sudo apt update
sudo apt install php php-cli php-mysql
```

### 3. Install MySQL
#### Windows:
- Use XAMPP (includes MySQL)
- Or download MySQL from [mysql.com](https://mysql.com/)

#### macOS:
```bash
brew install mysql
brew services start mysql
```

#### Linux (Ubuntu/Debian):
```bash
sudo apt install mysql-server
sudo systemctl start mysql
sudo systemctl enable mysql
```

## 🛠️ Project Setup

### Step 1: Install Frontend Dependencies
```bash
# Install Node.js dependencies
npm install
```

### Step 2: Setup Database
```bash
# Create database and tables
mysql -u root -p < backend/database/setup.sql
```

### Step 3: Configure Database Connection
Edit `backend/config/database.php`:
```php
private $host = "localhost";
private $db_name = "happy_holidays";
private $username = "root";  // Your MySQL username
private $password = "";       // Your MySQL password
```

## 🚀 Running the Application

### Option 1: Using Startup Scripts

#### Windows:
```bash
# Run the Windows batch file
start-dev.bat
```

#### macOS/Linux:
```bash
# Make script executable
chmod +x start-dev.sh

# Run the shell script
./start-dev.sh
```

### Option 2: Manual Startup

#### Terminal 1 - Start Backend:
```bash
cd backend
php -S localhost:8000
```

#### Terminal 2 - Start Frontend:
```bash
npm run dev
```

### Option 3: Using npm Scripts
```bash
# Install concurrently (if not already installed)
npm install -g concurrently

# Start both servers
npm run dev:full
```

## 🌐 Access Your Application

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **Database**: MySQL on localhost

## 📋 Test API Endpoints

### Get All Packages
```bash
curl http://localhost:8000/api/packages/read.php
```

### Create Package
```bash
curl -X POST http://localhost:8000/api/packages/create.php \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Package",
    "description": "Test description",
    "price": 25000,
    "duration": "3 Days / 2 Nights",
    "destination": "Mumbai",
    "image_url": "https://example.com/image.jpg"
  }'
```

## 🔧 Troubleshooting

### Common Issues:

1. **Port Already in Use**
   ```bash
   # Kill processes on ports
   # Windows:
   netstat -ano | findstr :8000
   taskkill /PID <PID> /F
   
   # macOS/Linux:
   lsof -ti:8000 | xargs kill -9
   ```

2. **Database Connection Error**
   ```bash
   # Check MySQL status
   sudo systemctl status mysql
   
   # Start MySQL if stopped
   sudo systemctl start mysql
   ```

3. **PHP Not Found**
   ```bash
   # Add PHP to PATH (Windows)
   # Or install PHP properly
   ```

4. **CORS Errors**
   - Ensure backend is running on http://localhost:8000
   - Check CORS headers in `backend/config/cors.php`

### Debug Mode:
Enable debug mode in `backend/config/database.php`:
```php
error_reporting(E_ALL);
ini_set('display_errors', 1);
```

## 📱 Features to Test

1. **Browse Packages** - View all travel packages
2. **Add to Cart** - Add packages to shopping cart
3. **Payment System** - Test UPI, Card, and QR code payments
4. **User Authentication** - Login/Register functionality
5. **API Integration** - Test backend API endpoints

## 🚀 Next Steps

1. **Customize Content** - Update package data in database
2. **Add Real Images** - Replace placeholder images
3. **Configure Payment** - Set up real payment gateways
4. **Deploy** - Deploy to production server

## 📞 Support

If you encounter issues:
1. Check the troubleshooting section above
2. Verify all prerequisites are installed
3. Check console logs for errors
4. Contact support: support@happyholidays.com 