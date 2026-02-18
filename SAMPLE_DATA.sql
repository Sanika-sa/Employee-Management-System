-- Sample Data for Employee Management System
-- Run this in your Supabase SQL Editor to populate the database with test data

-- Insert sample employees
INSERT INTO employees (employee_id, full_name, email, department, joining_date, profile_picture) VALUES
('101', 'John Doe', 'john.doe@example.com', 'Acc', '2022-01-10', 'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=200'),
('102', 'Sarah Lee', 'sarah.lee@example.com', 'HR', '2023-03-15', 'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&w=200'),
('103', 'John Chen', 'john.chen@example.com', 'Acc', '2023-03-15', 'https://images.pexels.com/photos/1222271/pexels-photo-1222271.jpeg?auto=compress&cs=tinysrgb&w=200'),
('104', 'Emily Johnson', 'emily.johnson@example.com', 'IT', '2021-06-20', 'https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&w=200'),
('105', 'Michael Brown', 'michael.brown@example.com', 'Sales', '2022-09-05', 'https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&cs=tinysrgb&w=200');

-- Insert sample leave requests
INSERT INTO leave_requests (employee_id, leave_type, from_date, to_date, status) VALUES
((SELECT id FROM employees WHERE employee_id = '101'), 'Casual', '2023-05-01', '2023-05-03', 'Approved'),
((SELECT id FROM employees WHERE employee_id = '102'), 'Sick', '2023-05-10', '2023-05-12', 'Pending'),
((SELECT id FROM employees WHERE employee_id = '103'), 'Annual', '2023-06-01', '2023-06-07', 'Approved'),
((SELECT id FROM employees WHERE employee_id = '104'), 'Casual', '2023-05-20', '2023-05-21', 'Approved'),
((SELECT id FROM employees WHERE employee_id = '105'), 'Emergency', '2023-04-15', '2023-04-16', 'Canceled'),
((SELECT id FROM employees WHERE employee_id = '101'), 'Sick', '2023-07-10', '2023-07-12', 'Pending'),
((SELECT id FROM employees WHERE employee_id = '102'), 'Annual', '2023-08-01', '2023-08-15', 'Approved'),
((SELECT id FROM employees WHERE employee_id = '103'), 'Casual', '2023-05-25', '2023-05-26', 'Canceled');
