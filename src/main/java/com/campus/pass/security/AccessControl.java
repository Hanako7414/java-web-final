package com.campus.pass.security;

public final class AccessControl {

    private AccessControl() {
    }

    public static boolean canManageAdmins(RoleCode role) {
        return role == RoleCode.SYS_ADMIN;
    }

    public static boolean canManageDepartments(RoleCode role) {
        return role == RoleCode.SCHOOL_ADMIN;
    }

    public static boolean canViewPublicAppointments(RoleCode role, boolean explicitlyGranted) {
        return role == RoleCode.SCHOOL_ADMIN
                || (role == RoleCode.DEPT_ADMIN && explicitlyGranted);
    }

    public static boolean canManageOfficialAppointment(
            RoleCode role,
            Long administratorDepartmentId,
            Long appointmentDepartmentId
    ) {
        if (role == RoleCode.SCHOOL_ADMIN) {
            return true;
        }
        return role == RoleCode.DEPT_ADMIN
                && administratorDepartmentId != null
                && administratorDepartmentId.equals(appointmentDepartmentId);
    }

    public static boolean canViewAuditLogs(RoleCode role) {
        return role == RoleCode.AUDIT_ADMIN;
    }
}
