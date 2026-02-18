# Setup Guide - Employee Management System

This guide will walk you through setting up the Employee Management & Leave Tracking System step by step.

## Prerequisites

Before you begin, ensure you have the following installed:
- Node.js (version 16 or higher)
- npm (comes with Node.js)
- A modern web browser (Chrome, Firefox, Safari, or Edge)
- A Supabase account (free tier is sufficient)

## Step 1: Project Setup

1. Extract the project files or clone the repository
2. Open a terminal and navigate to the project directory:
   ```bash
   cd project
   ```

## Step 2: Install Dependencies

Install all required npm packages:
```bash
npm install
```

This will install:
- React and React DOM
- TypeScript
- Vite (build tool)
- Tailwind CSS
- Supabase client library
- Lucide React (icons)
- And other dependencies

## Step 3: Create Supabase Project

1. Go to [https://supabase.com](https://supabase.com)
2. Sign up or sign in to your account
3. Click "New Project"
4. Fill in the project details:
   - Project Name: Employee Management System
   - Database Password: (create a strong password)
   - Region: Choose the closest region to you
5. Click "Create new project"
6. Wait for the project to be provisioned (takes about 2 minutes)

## Step 4: Configure Environment Variables

1. In your Supabase project dashboard, go to **Settings > API**
2. Copy the following values:
   - Project URL
   - anon/public key

3. Open the `.env` file in the project root
4. Replace the placeholder values:
   ```
   VITE_SUPABASE_URL=https://your-project-id.supabase.co
   VITE_SUPABASE_ANON_KEY=your-anon-key-here
   ```

## Step 5: Set Up Database

The database schema has already been applied through migrations. The schema includes:
- `employees` table
- `leave_requests` table
- Row Level Security (RLS) policies
- Indexes for performance
- Automatic timestamp triggers

To verify the tables were created:
1. Go to your Supabase dashboard
2. Click on **Table Editor** in the left sidebar
3. You should see `employees` and `leave_requests` tables

## Step 6: Configure Authentication (Optional but Recommended)

By default, the RLS policies require authentication. You have two options:

### Option A: Set up Email Authentication (Recommended)
1. In Supabase dashboard, go to **Authentication > Providers**
2. Enable **Email** provider
3. Configure email templates if desired
4. Create a test user:
   - Go to **Authentication > Users**
   - Click "Add user"
   - Enter email and password
   - Click "Create user"

### Option B: Modify RLS for Testing (Not Recommended for Production)
You can temporarily modify the RLS policies to allow anonymous access:

```sql
-- WARNING: This allows anyone to access your data
-- Only use for testing purposes

-- For employees table
DROP POLICY IF EXISTS "Allow authenticated users to view all employees" ON employees;
CREATE POLICY "Allow all to view employees" ON employees FOR SELECT USING (true);

-- Repeat for other policies as needed
```

## Step 7: Add Sample Data (Optional)

To quickly populate your database with test data:

1. Go to Supabase dashboard
2. Click **SQL Editor**
3. Open the `SAMPLE_DATA.sql` file from the project
4. Copy and paste the contents into the SQL editor
5. Click "Run"

This will create 5 sample employees and 8 sample leave requests.

## Step 8: Run the Development Server

Start the application in development mode:
```bash
npm run dev
```

The terminal will show:
```
VITE v5.x.x  ready in xxx ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

## Step 9: Access the Application

1. Open your web browser
2. Navigate to `http://localhost:5173`
3. You should see the Employee Management System interface

If you set up authentication:
- You'll need to implement a login page first, or
- Temporarily modify the RLS policies for testing

## Step 10: Test the Features

### Test Employee Management
1. Click on "Employee List" tab
2. Click "Add Employee" button
3. Fill in the form:
   - Employee ID: 201
   - Full Name: Test User
   - Email: test@example.com
   - Department: IT
   - Joining Date: Select today's date
   - Profile Picture: (Optional) Use a Pexels image URL
4. Click "Save"
5. Verify the employee appears in the list

### Test Search Functionality
1. In the employee list, type in the search box
2. Try searching by name, email, or employee ID
3. Results should filter in real-time

### Test Leave Requests
1. Click on "Leave Requests" tab
2. Click "Add Leave Request" button
3. Fill in the form:
   - Employee: Select an employee
   - Leave Type: Select any type
   - From Date: Select a date
   - To Date: Select a date after the from date
   - Status: Select a status
4. Click "Save"
5. Verify the leave request appears in the list with proper status color

### Test Summary Report
1. Click on "Summary Report" tab
2. Verify the statistics are displayed correctly
3. Click "Download CSV" button
4. Check that a CSV file downloads with all leave requests

## Troubleshooting

### Issue: "Missing Supabase environment variables" error
**Solution:** Verify that your `.env` file has the correct values and restart the dev server

### Issue: Cannot connect to Supabase
**Solution:**
- Check your internet connection
- Verify the Supabase URL and key are correct
- Ensure your Supabase project is active

### Issue: "permission denied" errors
**Solution:**
- Check that RLS policies are correctly set up
- Ensure you're authenticated if using auth
- Verify the policies allow the operations you're trying to perform

### Issue: Build fails
**Solution:**
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install

# Clear Vite cache
rm -rf node_modules/.vite
npm run dev
```

### Issue: CSV export doesn't work
**Solution:**
- Check browser console for errors
- Verify leave requests data exists
- Ensure pop-ups are not blocked in browser

## Production Build

To create a production build:

```bash
npm run build
```

The built files will be in the `dist` folder. You can deploy these to:
- Vercel
- Netlify
- GitHub Pages
- Any static hosting service

## Environment Variables for Production

When deploying to production:
1. Set up environment variables in your hosting platform
2. Use the same variable names: `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`
3. Do not commit the `.env` file to version control

## Next Steps

After setup, you can:
1. Customize the design and colors
2. Add more features (employee details page, leave approval workflow, etc.)
3. Implement proper authentication UI
4. Add role-based permissions (Admin, Manager, Employee)
5. Set up email notifications
6. Add reporting features
7. Implement data backup strategies

## Support and Resources

- [Supabase Documentation](https://supabase.com/docs)
- [React Documentation](https://react.dev)
- [Vite Documentation](https://vitejs.dev)
- [Tailwind CSS Documentation](https://tailwindcss.com/docs)

## Security Best Practices

Before deploying to production:
1. Enable RLS on all tables
2. Implement proper authentication
3. Set up role-based access control
4. Use environment variables for sensitive data
5. Enable HTTPS
6. Set up database backups
7. Monitor API usage
8. Implement rate limiting
9. Add input sanitization
10. Keep dependencies updated

---

Congratulations! You've successfully set up the Employee Management & Leave Tracking System.
