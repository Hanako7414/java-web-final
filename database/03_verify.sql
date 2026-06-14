SELECT current_database() AS database_name, current_user AS database_user;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

SELECT role_code, role_name
FROM sys_role
ORDER BY id;

SELECT d.dept_no, d.dept_type, d.dept_name
FROM sys_department d
ORDER BY d.dept_no;

SELECT r.role_code, p.permission_code
FROM sys_role_permission rp
JOIN sys_role r ON r.id = rp.role_id
JOIN sys_permission p ON p.id = rp.permission_id
ORDER BY r.role_code, p.permission_code;
