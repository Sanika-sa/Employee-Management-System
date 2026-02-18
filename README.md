# Employee Management & Leave Tracking System

A modern web application for managing employees and tracking leave requests, built with React, TypeScript, and Supabase.

## Features

### 1. Employee Management
- View all employees in a searchable table
- Add new employees with validation
- Edit existing employee information
- Employee fields:
  - Employee ID (unique)
  - Profile Picture (URL)
  - Full Name
  - Email (unique)
  - Department
  - Joining Date

### 2. Leave Request Management
- View all leave requests with employee details
- Create new leave requests
- Track leave status (Approved, Pending, Canceled)
- Leave request fields:
  - Employee
  - Leave Type (Casual, Sick, Annual, Emergency)
  - From Date
  - To Date
  - Status

### 3. Summary Report
- View total, approved, pending, and canceled leaves
- Export leave requests to CSV format
- Real-time statistics

## Technology Stack

- **Frontend**: React 18, TypeScript, Vite
- **Styling**: Tailwind CSS
- **Icons**: Lucide React
- **Database**: Supabase (PostgreSQL)
- **Authentication**: Row Level Security (RLS)

## Setup Instructions

### Prerequisites
- Node.js (v16 or higher)
- npm or yarn
- Supabase account

### Installation Steps

1. **Clone or extract the project**
   ```bash
   cd project
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Configure Supabase**

   Update the `.env` file with your Supabase credentials:
   ```
   VITE_SUPABASE_URL=your_supabase_project_url
   VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

   You can find these credentials in your Supabase project dashboard under Settings > API.

4. **Database Setup**

   The database schema has already been created with the migration. It includes:
   - `employees` table with RLS policies
   - `leave_requests` table with RLS policies
   - Proper indexes for performance
   - Triggers for automatic timestamp updates

5. **Run the development server**
   ```bash
   npm run dev
   ```

   The application will be available at `http://localhost:5173`

6. **Build for production**
   ```bash
   npm run build
   ```

## Database Schema

### Employees Table
```sql
- id (uuid, primary key)
- employee_id (text, unique)
- full_name (text)
- email (text, unique)
- department (text)
- joining_date (date)
- profile_picture (text)
- created_at (timestamptz)
- updated_at (timestamptz)
```

### Leave Requests Table
```sql
- id (uuid, primary key)
- employee_id (uuid, foreign key to employees)
- leave_type (text)
- from_date (date)
- to_date (date)
- status (text: Approved, Pending, Canceled)
- created_at (timestamptz)
- updated_at (timestamptz)
```

## API Functions

### Employee API (`src/api/employees.ts`)

- `getEmployees(searchQuery, page, limit)` - Fetch employees with search and pagination
- `getEmployeeById(id)` - Get a single employee by ID
- `createEmployee(employee)` - Create a new employee
- `updateEmployee(id, employee)` - Update an existing employee
- `deleteEmployee(id)` - Delete an employee

### Leave Request API (`src/api/leaveRequests.ts`)

- `getLeaveRequests(page, limit)` - Fetch leave requests with pagination
- `getLeaveRequestById(id)` - Get a single leave request by ID
- `createLeaveRequest(leaveRequest)` - Create a new leave request
- `updateLeaveRequest(id, leaveRequest)` - Update an existing leave request
- `deleteLeaveRequest(id)` - Delete a leave request
- `getLeaveSummary()` - Get statistics (total, approved, pending, canceled)
- `exportLeaveRequestsToCSV()` - Export all leave requests to CSV format

## Features & Validation

### Employee Form Validation
- Employee ID: Required, must be unique
- Full Name: Required
- Email: Required, must be valid email format, must be unique
- Department: Required (HR, Acc, IT, Sales, Marketing)
- Joining Date: Required
- Profile Picture: Optional URL

### Leave Request Validation
- Employee: Required
- Leave Type: Required (Casual, Sick, Annual, Emergency)
- From Date: Required
- To Date: Required, must be after from date
- Status: Required (Approved, Pending, Canceled)

## Security

- Row Level Security (RLS) enabled on all tables
- Authentication required for all operations
- Policies restrict access to authenticated users only
- Email and Employee ID uniqueness enforced at database level
- Foreign key constraints ensure data integrity

## Usage Guide

### Adding an Employee
1. Click on "Employee List" tab
2. Click "Add Employee" button
3. Fill in all required fields
4. Click "Save"

### Editing an Employee
1. Click on "Employee List" tab
2. Click the edit icon next to the employee
3. Update the desired fields
4. Click "Save"

### Creating a Leave Request
1. Click on "Leave Requests" tab
2. Click "Add Leave Request" button
3. Select employee and fill in leave details
4. Click "Save"

### Viewing Summary Report
1. Click on "Summary Report" tab
2. View the statistics
3. Click "Download CSV" to export all leave requests

## Testing

Run type checking:
```bash
npm run typecheck
```

Run linting:
```bash
npm run lint
```

## Test Credentials

Since this uses Supabase authentication with RLS, you'll need to:
1. Set up authentication in your Supabase project
2. Create a test user account
3. Sign in to access the application

Alternatively, you can modify the RLS policies to allow anonymous access for testing purposes.

## Sample Data

To populate the database with sample data, you can use the Supabase SQL Editor:

```sql
-- Insert sample employees
INSERT INTO employees (employee_id, full_name, email, department, joining_date, profile_picture) VALUES
('101', 'John Doe', 'john@example.com', 'Acc', '2022-01-10', 'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg'),
('102', 'Sarah Lee', 'sarah@example.com', 'HR', '2023-03-15', 'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg'),
('103', 'John Chen', 'john.chen@example.com', 'Acc', '2023-03-15', 'https://images.pexels.com/photos/1222271/pexels-photo-1222271.jpeg');

-- Insert sample leave requests (replace UUIDs with actual employee IDs)
INSERT INTO leave_requests (employee_id, leave_type, from_date, to_date, status) VALUES
((SELECT id FROM employees WHERE employee_id = '101'), 'Casual', '2023-05-01', '2023-05-03', 'Approved'),
((SELECT id FROM employees WHERE employee_id = '102'), 'Sick', '2023-05-10', '2023-05-12', 'Pending');
```

## Project Structure

```
src/
├── api/                    # API functions
│   ├── employees.ts       # Employee CRUD operations
│   └── leaveRequests.ts   # Leave request operations
├── components/            # React components
│   ├── EmployeeList.tsx   # Employee list view
│   ├── EmployeeForm.tsx   # Add/Edit employee form
│   ├── LeaveRequests.tsx  # Leave requests view
│   ├── LeaveRequestForm.tsx # Add leave request form
│   └── SummaryReport.tsx  # Summary statistics
├── lib/                   # Libraries
│   └── supabase.ts       # Supabase client
├── types/                # TypeScript types
│   └── database.ts       # Database type definitions
├── App.tsx               # Main application component
├── main.tsx             # Application entry point
└── index.css            # Global styles
```

## Notes

- The application uses Supabase for database operations instead of ERPNext/Frappe
- All CRUD operations are performed via Supabase client library
- Row Level Security ensures data protection
- The UI is fully responsive and production-ready
- Profile pictures can be added via URL (use Pexels or similar stock photo sites)

## Support

For issues or questions, please refer to:
- [Supabase Documentation](https://supabase.com/docs)
- [React Documentation](https://react.dev)
- [Vite Documentation](https://vitejs.dev)
