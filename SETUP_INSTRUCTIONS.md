# Auto-Bidding Application Setup Instructions

## Prerequisites
- Node.js (v16 or higher)
- MySQL Server (v8.0 or higher)
- npm or yarn package manager

## MySQL Database Setup

### Step 1: Install MySQL
**On Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install mysql-server
sudo mysql_secure_installation
```

**On Windows:**
- Download MySQL installer from https://dev.mysql.com/downloads/installer/
- Run the installer and follow the setup wizard

**On macOS:**
```bash
brew install mysql
brew services start mysql
```

### Step 2: Access MySQL
```bash
# Login to MySQL as root
sudo mysql -u root -p

# Or if no password is set
sudo mysql
```

### Step 3: Create Database and User
```sql
-- Create database
CREATE DATABASE auto_bidding;

-- Create a user for the application (optional but recommended)
CREATE USER 'autobidding_user'@'localhost' IDENTIFIED BY 'your_password_here';
GRANT ALL PRIVILEGES ON auto_bidding.* TO 'autobidding_user'@'localhost';
FLUSH PRIVILEGES;

-- Exit MySQL
EXIT;
```

### Step 4: Run Database Setup Script
```bash
# From the project root directory
mysql -u root -p auto_bidding < database_setup.sql

# Or if using the created user
mysql -u autobidding_user -p auto_bidding < database_setup.sql
```

## Backend Setup

### Step 1: Navigate to Backend Directory
```bash
cd backend
```

### Step 2: Install Dependencies
```bash
npm install
```

### Step 3: Configure Environment Variables
Update the `.env` file in the backend directory:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=auto_bidding
PORT=5000
```

If you created a specific user, use those credentials:
```env
DB_HOST=localhost
DB_USER=autobidding_user
DB_PASSWORD=your_password_here
DB_NAME=auto_bidding
PORT=5000
```

### Step 4: Start Backend Server
```bash
npm start
# or for development with auto-restart
npm run dev
```

The backend server will start on http://localhost:5000

## Frontend Setup

### Step 1: Navigate to Frontend Directory
```bash
cd frontend
```

### Step 2: Install Dependencies
```bash
npm install
```

### Step 3: Start Frontend Development Server
```bash
npm start
```

The frontend will start on http://localhost:3000

## Testing the Application

### Test Login Credentials
Use any of these sample users to test the login:

| Username | Password | Full Name |
|----------|----------|-----------|
| admin | admin123 | Administrator |
| john_doe | password123 | John Doe |
| jane_smith | mypassword | Jane Smith |
| testuser | test123456 | Test User |
| demo | demo123456 | Demo User |

### Verification Steps
1. Open http://localhost:3000 in your browser
2. Try logging in with invalid credentials (should show error)
3. Try logging in with valid credentials (should redirect to dashboard)
4. Test form validation by submitting empty fields

## Troubleshooting

### Common Issues

**MySQL Connection Error:**
- Verify MySQL is running: `sudo systemctl status mysql`
- Check credentials in `.env` file
- Ensure database `auto_bidding` exists

**Port Already in Use:**
- Backend (5000): Change PORT in `.env` file
- Frontend (3000): React will prompt to use different port

**Permission Denied:**
- On Linux/Mac: Use `sudo` for MySQL commands if needed
- Ensure MySQL user has proper privileges

**Dependencies Issues:**
```bash
# Clear npm cache and reinstall
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

## Development Commands

### Backend
```bash
# Start server
npm start

# Start with nodemon (auto-restart)
npm run dev

# Install additional packages
npm install package-name
```

### Frontend
```bash
# Start development server
npm start

# Build for production
npm run build

# Run tests
npm test

# Install additional packages
npm install package-name
```

## Professional Form Validation

The application now uses **Formik** and **Yup** for professional form handling and validation:

### Features:
- **Formik**: Handles form state, validation, and submission
- **Yup**: Schema-based validation with custom error messages
- **Real-time validation**: Field-level validation on blur/change
- **Loading states**: Button shows spinner during submission
- **Professional error handling**: Separate validation errors and API errors

### Validation Rules:
- **Username**: 3-50 characters, required, trimmed
- **Password**: 6-100 characters, required
- **Server errors**: Handled separately from validation errors
- **Network errors**: Comprehensive error handling for connection issues

## Project Structure
```
auto-bidding/
├── backend/
│   ├── config/
│   │   └── db.js
│   ├── routes/
│   │   └── auth.js
│   ├── .env
│   ├── server.js
│   └── package.json
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Login.js
│   │   │   └── Dashboard.js
│   │   ├── App.js
│   │   └── index.js
│   └── package.json
├── database_setup.sql
└── SETUP_INSTRUCTIONS.md
```

## Next Steps
- Add authentication middleware
- Implement JWT tokens
- Add password hashing (bcrypt)
- Create bidding functionality
- Add user registration
- Implement real-time bidding with WebSockets
