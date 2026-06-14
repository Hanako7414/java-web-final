BEGIN;

INSERT INTO sys_department(dept_no, dept_type, dept_name)
SELECT 'D001', '学院', '计算机学院'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_department WHERE dept_no = 'D001'
);

INSERT INTO sys_department(dept_no, dept_type, dept_name)
SELECT 'D002', '学院', '信息工程学院'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_department WHERE dept_no = 'D002'
);

INSERT INTO sys_department(dept_no, dept_type, dept_name)
SELECT 'D003', '行政部门', '保卫处'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_department WHERE dept_no = 'D003'
);

INSERT INTO sys_department(dept_no, dept_type, dept_name)
SELECT 'D004', '直属部门', '图书馆'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_department WHERE dept_no = 'D004'
);

INSERT INTO sys_role(role_code, role_name, description)
SELECT 'SYS_ADMIN', '系统管理员', '管理用户、角色和权限'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_role WHERE role_code = 'SYS_ADMIN'
);

INSERT INTO sys_role(role_code, role_name, description)
SELECT 'SCHOOL_ADMIN', '学校管理员', '管理部门及全部预约业务'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_role WHERE role_code = 'SCHOOL_ADMIN'
);

INSERT INTO sys_role(role_code, role_name, description)
SELECT 'DEPT_ADMIN', '部门管理员', '管理本部门公务预约'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_role WHERE role_code = 'DEPT_ADMIN'
);

INSERT INTO sys_role(role_code, role_name, description)
SELECT 'AUDIT_ADMIN', '审计管理员', '只允许查询安全审计日志'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_role WHERE role_code = 'AUDIT_ADMIN'
);

INSERT INTO sys_permission(permission_code, permission_name)
SELECT 'ADMIN_MANAGE', '管理员和权限管理'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_permission WHERE permission_code = 'ADMIN_MANAGE'
);

INSERT INTO sys_permission(permission_code, permission_name)
SELECT 'DEPARTMENT_MANAGE', '部门管理'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_permission WHERE permission_code = 'DEPARTMENT_MANAGE'
);

INSERT INTO sys_permission(permission_code, permission_name)
SELECT 'PUBLIC_APPOINTMENT_MANAGE', '社会公众预约管理'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_permission
    WHERE permission_code = 'PUBLIC_APPOINTMENT_MANAGE'
);

INSERT INTO sys_permission(permission_code, permission_name)
SELECT 'OFFICIAL_APPOINTMENT_MANAGE', '公务预约管理'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_permission
    WHERE permission_code = 'OFFICIAL_APPOINTMENT_MANAGE'
);

INSERT INTO sys_permission(permission_code, permission_name)
SELECT 'AUDIT_LOG_VIEW', '审计日志查询'
WHERE NOT EXISTS (
    SELECT 1 FROM sys_permission WHERE permission_code = 'AUDIT_LOG_VIEW'
);

INSERT INTO sys_role_permission(role_id, permission_id)
SELECT r.id, p.id
FROM sys_role r
JOIN sys_permission p ON p.permission_code = 'ADMIN_MANAGE'
WHERE r.role_code = 'SYS_ADMIN'
  AND NOT EXISTS (
      SELECT 1
      FROM sys_role_permission rp
      WHERE rp.role_id = r.id AND rp.permission_id = p.id
  );

INSERT INTO sys_role_permission(role_id, permission_id)
SELECT r.id, p.id
FROM sys_role r
JOIN sys_permission p
  ON p.permission_code IN (
      'DEPARTMENT_MANAGE',
      'PUBLIC_APPOINTMENT_MANAGE',
      'OFFICIAL_APPOINTMENT_MANAGE'
  )
WHERE r.role_code = 'SCHOOL_ADMIN'
  AND NOT EXISTS (
      SELECT 1
      FROM sys_role_permission rp
      WHERE rp.role_id = r.id AND rp.permission_id = p.id
  );

INSERT INTO sys_role_permission(role_id, permission_id)
SELECT r.id, p.id
FROM sys_role r
JOIN sys_permission p
  ON p.permission_code = 'OFFICIAL_APPOINTMENT_MANAGE'
WHERE r.role_code = 'DEPT_ADMIN'
  AND NOT EXISTS (
      SELECT 1
      FROM sys_role_permission rp
      WHERE rp.role_id = r.id AND rp.permission_id = p.id
  );

INSERT INTO sys_role_permission(role_id, permission_id)
SELECT r.id, p.id
FROM sys_role r
JOIN sys_permission p ON p.permission_code = 'AUDIT_LOG_VIEW'
WHERE r.role_code = 'AUDIT_ADMIN'
  AND NOT EXISTS (
      SELECT 1
      FROM sys_role_permission rp
      WHERE rp.role_id = r.id AND rp.permission_id = p.id
  );

COMMIT;
