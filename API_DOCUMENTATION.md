# API Documentation

This document provides detailed information about all API functions available in the Employee Management & Leave Tracking System.

## Table of Contents
- [Employee API](#employee-api)
- [Leave Request API](#leave-request-api)
- [Data Types](#data-types)

---

## Employee API

Located in: `src/api/employees.ts`

### getEmployees()
Fetch employees with optional search and pagination.

**Parameters:**
- `searchQuery` (string, optional): Search term to filter employees by name, email, or employee ID
- `page` (number, default: 1): Page number for pagination
- `limit` (number, default: 10): Number of records per page

**Returns:**
```typescript
{
  data: Employee[],
  count: number
}
```

**Example:**
```typescript
const { data, count } = await getEmployees('john', 1, 10);
```

---

### getEmployeeById()
Retrieve a single employee by their ID.

**Parameters:**
- `id` (string): UUID of the employee

**Returns:**
- `Employee | null`: Employee object or null if not found

**Example:**
```typescript
const employee = await getEmployeeById('uuid-here');
```

---

### createEmployee()
Create a new employee record.

**Parameters:**
- `employee` (object): Employee data without id, created_at, and updated_at
  ```typescript
  {
    employee_id: string;
    full_name: string;
    email: string;
    department: string;
    joining_date: string;
    profile_picture: string;
  }
  ```

**Returns:**
- `Employee`: The created employee object with generated ID

**Throws:**
- Error if employee_id or email already exists
- Error if validation fails

**Example:**
```typescript
const newEmployee = await createEmployee({
  employee_id: '106',
  full_name: 'Jane Smith',
  email: 'jane.smith@example.com',
  department: 'IT',
  joining_date: '2024-01-15',
  profile_picture: 'https://example.com/photo.jpg'
});
```

---

### updateEmployee()
Update an existing employee record.

**Parameters:**
- `id` (string): UUID of the employee to update
- `employee` (object): Partial employee data to update

**Returns:**
- `Employee`: The updated employee object

**Throws:**
- Error if employee not found
- Error if validation fails

**Example:**
```typescript
const updated = await updateEmployee('uuid-here', {
  department: 'HR',
  email: 'newemail@example.com'
});
```

---

### deleteEmployee()
Delete an employee record.

**Parameters:**
- `id` (string): UUID of the employee to delete

**Returns:**
- `void`

**Throws:**
- Error if employee not found

**Note:** This will also delete all associated leave requests due to CASCADE constraint.

**Example:**
```typescript
await deleteEmployee('uuid-here');
```

---

## Leave Request API

Located in: `src/api/leaveRequests.ts`

### getLeaveRequests()
Fetch leave requests with employee details and pagination.

**Parameters:**
- `page` (number, default: 1): Page number for pagination
- `limit` (number, default: 10): Number of records per page

**Returns:**
```typescript
{
  data: LeaveRequestWithEmployee[],
  count: number
}
```

**Example:**
```typescript
const { data, count } = await getLeaveRequests(1, 20);
```

---

### getLeaveRequestById()
Retrieve a single leave request by ID.

**Parameters:**
- `id` (string): UUID of the leave request

**Returns:**
- `LeaveRequest | null`: Leave request object or null if not found

**Example:**
```typescript
const leave = await getLeaveRequestById('uuid-here');
```

---

### createLeaveRequest()
Create a new leave request.

**Parameters:**
- `leaveRequest` (object): Leave request data without id, created_at, and updated_at
  ```typescript
  {
    employee_id: string;
    leave_type: string;
    from_date: string;
    to_date: string;
    status: 'Approved' | 'Pending' | 'Canceled';
  }
  ```

**Returns:**
- `LeaveRequest`: The created leave request object

**Throws:**
- Error if employee_id doesn't exist
- Error if validation fails (e.g., to_date before from_date)

**Example:**
```typescript
const newLeave = await createLeaveRequest({
  employee_id: 'employee-uuid',
  leave_type: 'Casual',
  from_date: '2024-06-01',
  to_date: '2024-06-03',
  status: 'Pending'
});
```

---

### updateLeaveRequest()
Update an existing leave request.

**Parameters:**
- `id` (string): UUID of the leave request to update
- `leaveRequest` (object): Partial leave request data to update

**Returns:**
- `LeaveRequest`: The updated leave request object

**Example:**
```typescript
const updated = await updateLeaveRequest('uuid-here', {
  status: 'Approved'
});
```

---

### deleteLeaveRequest()
Delete a leave request.

**Parameters:**
- `id` (string): UUID of the leave request to delete

**Returns:**
- `void`

**Example:**
```typescript
await deleteLeaveRequest('uuid-here');
```

---

### getLeaveSummary()
Get summary statistics of all leave requests.

**Parameters:**
- None

**Returns:**
```typescript
{
  total: number;
  approved: number;
  pending: number;
  canceled: number;
}
```

**Example:**
```typescript
const summary = await getLeaveSummary();
console.log(`Total leaves: ${summary.total}`);
```

---

### exportLeaveRequestsToCSV()
Export all leave requests to CSV format.

**Parameters:**
- None

**Returns:**
- `string`: CSV formatted string with all leave requests

**CSV Format:**
```
ID,Employee ID,Employee Name,Leave Type,From Date,To Date,Status
uuid,101,John Doe,Casual,2023-05-01,2023-05-03,Approved
...
```

**Example:**
```typescript
const csv = await exportLeaveRequestsToCSV();
// Create download
const blob = new Blob([csv], { type: 'text/csv' });
const url = window.URL.createObjectURL(blob);
```

---

## Data Types

### Employee
```typescript
interface Employee {
  id: string;
  employee_id: string;
  full_name: string;
  email: string;
  department: string;
  joining_date: string;
  profile_picture: string;
  created_at: string;
  updated_at: string;
}
```

### LeaveRequest
```typescript
interface LeaveRequest {
  id: string;
  employee_id: string;
  leave_type: string;
  from_date: string;
  to_date: string;
  status: 'Approved' | 'Pending' | 'Canceled';
  created_at: string;
  updated_at: string;
  employees?: Employee;
}
```

### LeaveRequestWithEmployee
```typescript
interface LeaveRequestWithEmployee extends LeaveRequest {
  employee_name: string;
  employee_picture: string;
}
```

### LeaveSummary
```typescript
interface LeaveSummary {
  total: number;
  approved: number;
  pending: number;
  canceled: number;
}
```

---

## Error Handling

All API functions throw errors that should be caught and handled appropriately:

```typescript
try {
  const employee = await createEmployee(data);
} catch (error) {
  if (error.message.includes('duplicate')) {
    console.error('Employee ID or email already exists');
  } else {
    console.error('An error occurred:', error.message);
  }
}
```

Common error types:
- **Duplicate key**: When employee_id or email already exists
- **Foreign key violation**: When referencing non-existent employee_id
- **Check constraint violation**: When status is not one of the allowed values
- **Not found**: When trying to update/delete non-existent records

---

## Rate Limiting

Supabase has rate limits on API requests. For production applications:
- Implement request throttling on the client side
- Use pagination to limit data fetching
- Cache frequently accessed data
- Consider implementing server-side pagination for large datasets

---

## Authentication

All API calls require authentication through Supabase. The Row Level Security (RLS) policies ensure:
- Only authenticated users can access the data
- All CRUD operations are restricted to authenticated sessions
- Anonymous access is blocked by default

To use the API:
1. Set up Supabase authentication
2. Sign in users before making API calls
3. The Supabase client handles authentication automatically

---

## Performance Optimization

Tips for optimal API usage:
1. Use pagination for large datasets
2. Implement search debouncing (wait for user to stop typing)
3. Cache employee list for dropdown selections
4. Use selective field fetching with `.select()` when not all fields are needed
5. Leverage Supabase's real-time capabilities for live updates
