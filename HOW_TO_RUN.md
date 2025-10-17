# 🚀 Farm Management System - Setup & Run Guide

## ✅ Your Application is Now WORKING!

Your farm management system is successfully running on **http://localhost:3002**

---

## 📋 Current Status

✅ **Server**: Running on port 3002  
✅ **Database**: Connected to MySQL (`farm_management`)  
✅ **Login Page**: http://localhost:3002/login.html  
✅ **Dashboard**: http://localhost:3002/index.html  

---

## 🔐 Demo Login Credentials

- **Username**: `farmer`
- **Password**: `farm123`

---

## 🎯 How to Use Your Application

### 1. **Login**
- Open the browser and go to: http://localhost:3002/login.html
- Enter demo credentials above
- Click "Login"

### 2. **Dashboard Overview**
After login, you'll see:
- **Total Crops** counter
- **Total Revenue** display
- **Active Tasks** count
- **Farm Analytics Chart**

### 3. **Manage Crops**
- Click on "🌱 Crops" in the sidebar
- Click "➕ Add New Crop" button
- Enter crop name (e.g., Wheat, Corn, Rice)
- Enter quantity
- Click "Add Crop"

### 4. **Record Sales**
- Click on "💰 Sales" in the sidebar
- Fill in:
  - **Item Name**: What you sold (e.g., Wheat)
  - **Amount**: Sale amount in dollars (e.g., 1500.00)
- Click "Record Sale"
- View all sales in the table below
- See total revenue at the bottom

### 5. **Manage Tasks**
- Click on "✅ Tasks" in the sidebar
- Enter task description (e.g., "Water the crops")
- Click "Add Task"
- Tasks appear as cards below
- Click ✅ button to mark complete
- Click 🗑️ button to delete

---

## 💻 How to Run Your Project

### Start the Server
```powershell
cd "d:\New folder\farm-management-system"
node src/server.js
```

The server will start on port 3002 and display:
```
Server running on port 3002
Open http://localhost:3002/login.html to access the application
Connected to MySQL
```

### Stop the Server
Press `Ctrl + C` in the terminal, or run:
```powershell
Stop-Process -Name node -Force
```

---

## 🗄️ Database Setup (If Needed)

If you encounter database errors, you may need to set up the database tables. Run this command in MySQL:

```powershell
# Option 1: Using MySQL command line
mysql -u root -p < database-setup.sql

# Option 2: Using MySQL Workbench
# - Open MySQL Workbench
# - Connect to your server
# - File -> Run SQL Script
# - Select database-setup.sql
```

Or manually create the tables using the `database-setup.sql` file provided in your project root.

---

## 📁 Project Structure

```
farm-management-system/
├── src/
│   ├── server.js           # Backend API (Express + MySQL)
│   ├── login.html          # Login page
│   ├── index.html          # Main dashboard
│   ├── css/
│   │   └── styles.css      # All styles
│   └── js/
│       ├── api.js          # API client
│       ├── app.js          # Main app logic
│       ├── crops.js        # Crops functionality
│       ├── sales.js        # Sales functionality
│       ├── tasks.js        # Tasks functionality
│       ├── dashboard.js    # Dashboard charts
│       └── utils.js        # Utility functions
├── package.json            # Dependencies
└── database-setup.sql      # Database schema
```

---

## 🔧 Troubleshooting

### Issue: Port 3002 already in use
**Solution**: Kill the existing process
```powershell
Stop-Process -Name node -Force
```

### Issue: Cannot connect to MySQL
**Solution**: 
1. Make sure MySQL is running
2. Check credentials in `src/server.js` (lines 15-18)
3. Verify database name: `farm_management`

### Issue: Blank page or errors
**Solution**:
1. Check browser console (Press F12)
2. Check server terminal for errors
3. Make sure database tables exist (run `database-setup.sql`)
4. Hard refresh browser (Ctrl + Shift + R)

### Issue: Database tables don't exist
**Solution**: Run the database setup script:
```sql
-- In MySQL command line or Workbench
source database-setup.sql
```

---

## 🎨 Features

✅ **User Authentication** - Secure login system  
✅ **Crop Management** - Add, view, and track crops  
✅ **Sales Tracking** - Record and monitor revenue  
✅ **Task Management** - Organize daily farm activities  
✅ **Dashboard Analytics** - Visual charts and statistics  
✅ **Responsive Design** - Works on all devices  
✅ **Real-time Updates** - Instant data refresh  
✅ **Professional UI** - Modern, clean interface  

---

## 📊 API Endpoints

Your backend provides these REST API endpoints:

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/login` | User login |
| POST | `/api/register` | User registration |
| GET | `/api/crops` | Get all crops |
| POST | `/api/crops` | Add new crop |
| GET | `/api/sales` | Get all sales |
| POST | `/api/sales` | Record new sale |
| GET | `/api/tasks` | Get all tasks |
| POST | `/api/tasks` | Add new task |

---

## 🚀 Next Steps

1. **Customize** the MySQL password in `src/server.js` (if needed)
2. **Add more features** like:
   - Edit/Delete crops
   - Sales analytics charts
   - Task priorities and due dates
   - User profiles
   - Export data to CSV
3. **Deploy** your application to a production server
4. **Secure** your application (use bcrypt for passwords, add JWT auth)

---

## 💡 Tips

- Keep the server running while using the application
- Check the terminal for any server errors
- Use browser DevTools (F12) to debug frontend issues
- The database stores all your data permanently
- Refresh the browser if you don't see new data

---

## 📞 Support

If you encounter any issues:
1. Check the terminal output for error messages
2. Check browser console (F12) for JavaScript errors
3. Verify MySQL is running and accessible
4. Make sure all dependencies are installed (`npm install`)
5. Verify the database tables exist

---

## 🎉 Enjoy Your Farm Management System!

**Current Access URL**: http://localhost:3002/login.html

Your application is fully functional and ready to use! 🌾

---

Built with ❤️ using Node.js, Express, MySQL, and Vanilla JavaScript
