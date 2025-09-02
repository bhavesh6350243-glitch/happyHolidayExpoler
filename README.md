# Happy Holidays Travel Website

A complete travel booking website with React frontend and PHP backend with MySQL database.

## 🚀 Quick Start

### Prerequisites
- **Node.js** (v16 or higher)
- **PHP** (v7.4 or higher)
- **MySQL** (v5.7 or higher)
- **Apache/Nginx** web server
- **Composer** (for PHP dependencies)

### 1. Frontend Setup (React)

```bash
# Install dependencies
npm install

# Start development server
npm run dev
```

The React app will run on `http://localhost:5173`

### 2. Backend Setup (PHP + MySQL)

#### Database Setup
```bash
# Create database and tables
mysql -u root -p < backend/database/setup.sql
```

#### Configure Database Connection
Edit `backend/config/database.php`:
```php
private $host = "localhost";
private $db_name = "happy_holidays";
private $username = "root";  // Your MySQL username
private $password = "";       // Your MySQL password
```

#### Start PHP Server
```bash
# Navigate to backend directory
cd backend

# Start PHP development server
php -S localhost:8000
```

The PHP backend will run on `http://localhost:8000`

### 3. Production Setup

#### Frontend Build
```bash
# Build for production
npm run build

# Preview production build
npm run preview
```

#### Backend Deployment
1. Upload `backend/` folder to your web server
2. Ensure PHP and MySQL are installed on server
3. Import database using `backend/database/setup.sql`
4. Update database credentials in `backend/config/database.php`

## 📁 Project Structure

```
happy-holidays/
├── src/                    # React frontend
│   ├── components/         # React components
│   ├── pages/             # Page components
│   └── lib/               # Utilities
├── backend/               # PHP backend
│   ├── config/            # Database & CORS config
│   ├── models/            # PHP models
│   ├── api/               # API endpoints
│   └── database/          # SQL setup
├── public/                # Static assets
└── package.json           # Frontend dependencies
```

## 🔧 Configuration

### Frontend Configuration

Create `.env` file in root directory:
```env
VITE_API_BASE_URL=http://localhost:8000
VITE_APP_NAME=Happy Holidays
```

### Backend Configuration

Update `backend/config/database.php`:
```php
private $host = "your-database-host";
private $db_name = "happy_holidays";
private $username = "your-username";
private $password = "your-password";
```

## 🌐 API Endpoints

### Packages API
- `GET /api/packages/read.php` - Get all packages
- `GET /api/packages/read_one.php?id=1` - Get single package
- `POST /api/packages/create.php` - Create package
- `PUT /api/packages/update.php` - Update package
- `DELETE /api/packages/delete.php` - Delete package
- `GET /api/packages/search.php?destination=Goa` - Search packages

### Example API Usage
```javascript
// Fetch all packages
const response = await fetch('http://localhost:8000/api/packages/read.php');
const data = await response.json();

// Create package
const createResponse = await fetch('http://localhost:8000/api/packages/create.php', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    name: "New Package",
    description: "Package description",
    price: 30000,
    duration: "5 Days / 4 Nights",
    destination: "Goa",
    image_url: "https://example.com/image.jpg"
  })
});
```

## 🛠️ Development Commands

### Frontend
```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Run linting
npm run lint
```

### Backend
```bash
# Start PHP development server
cd backend
php -S localhost:8000

# Or use Apache/Nginx
# Place backend folder in web server directory
```

## 🗄️ Database

### Setup Database
```sql
-- Create database
CREATE DATABASE happy_holidays;
USE happy_holidays;

-- Import schema and sample data
mysql -u root -p happy_holidays < backend/database/setup.sql
```

### Database Schema
```sql
CREATE TABLE packages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    duration VARCHAR(100),
    destination VARCHAR(255),
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

## 🔒 Security Features

- **CORS Configuration** - Cross-origin resource sharing
- **Input Sanitization** - SQL injection prevention
- **Prepared Statements** - Secure database queries
- **SSL Encryption** - Payment security
- **Error Handling** - Comprehensive error management

## 📱 Features

### Frontend
- ✅ React with TypeScript
- ✅ Tailwind CSS styling
- ✅ Responsive design
- ✅ Dark/Light theme
- ✅ Payment integration (UPI, Card, QR)
- ✅ Cart functionality
- ✅ User authentication

### Backend
- ✅ PHP REST API
- ✅ MySQL database
- ✅ CRUD operations
- ✅ Search functionality
- ✅ CORS support
- ✅ Security features

## 🚀 Deployment

### Frontend Deployment (Vercel/Netlify)
```bash
# Build the project
npm run build

# Deploy dist/ folder to your hosting service
```

### Backend Deployment (Shared Hosting)
1. Upload `backend/` folder to your web server
2. Create MySQL database
3. Import `backend/database/setup.sql`
4. Update database credentials in `backend/config/database.php`

### Backend Deployment (VPS)
```bash
# Install LAMP stack
sudo apt update
sudo apt install apache2 mysql-server php php-mysql

# Upload backend files
sudo cp -r backend/ /var/www/html/

# Set permissions
sudo chown -R www-data:www-data /var/www/html/backend/
sudo chmod -R 755 /var/www/html/backend/

# Configure Apache
sudo a2enmod rewrite
sudo systemctl restart apache2
```

## 🔧 Troubleshooting

### Common Issues

1. **CORS Errors**
   - Ensure CORS headers are set in `backend/config/cors.php`
   - Check if backend URL is correct in frontend

2. **Database Connection Error**
   - Verify MySQL is running
   - Check database credentials in `backend/config/database.php`
   - Ensure database exists

3. **PHP Errors**
   - Check PHP version (requires 7.4+)
   - Enable PDO MySQL extension
   - Check file permissions

4. **Frontend Build Errors**
   - Clear node_modules and reinstall: `rm -rf node_modules && npm install`
   - Check Node.js version (requires 16+)

### Debug Mode

Enable debug mode in `backend/config/database.php`:
```php
// Add this line for debugging
error_reporting(E_ALL);
ini_set('display_errors', 1);
```

## 📞 Support

For issues and questions:
- Check the troubleshooting section above
- Review API documentation in `backend/README.md`
- Contact: support@happyholidays.com

## 📄 License

This project is part of the Happy Holidays travel website.
