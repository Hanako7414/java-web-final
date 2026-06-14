<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>管理员管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <script src="${pageContext.request.contextPath}/static/js/app.js"></script>
</head>
<body class="admin-page">

<div class="top-nav">校园通行码预约管理系统后台</div>

<div class="admin-layout">
    <div class="sidebar">
        <a href="index.jsp">后台首页</a>
        <a href="dept-list.jsp">部门管理</a>
        <a href="admin-list.jsp">管理员管理</a>
        <a href="social-list.jsp">社会公众预约管理</a>
        <a href="official-list.jsp">公务预约管理</a>
        <a href="stat.jsp">统计功能</a>
        <a href="audit-list.jsp">审计日志</a>
    </div>

    <div class="content">
        <h2>管理员管理</h2>

        <div class="filter-box">
            <h3>新增管理员</h3>

            <form method="post" action="${pageContext.request.contextPath}/admin/admin-user">
                <div class="filter-grid">
                    <input type="text" name="realName" placeholder="姓名" required>
                    <input type="text" name="loginName" placeholder="登录名" required>
                    <input type="password" name="password" placeholder="初始密码" required>
                    <input type="text" name="phone" placeholder="联系电话">
                    <input type="text" name="departmentId" placeholder="所在部门ID">
                    <select name="roleCode" required>
                        <option value="">请选择角色</option>
                        <option value="SYS_ADMIN">系统管理员</option>
                        <option value="SCHOOL_ADMIN">学校管理员</option>
                        <option value="DEPT_ADMIN">部门管理员</option>
                        <option value="AUDIT_ADMIN">审计管理员</option>
                    </select>
                    <button class="btn btn-green" type="submit">新增管理员</button>
                </div>
            </form>
        </div>

        <div class="table-box">
            <table>
                <thead>
                <tr>
                    <th>姓名</th>
                    <th>登录名</th>
                    <th>所在部门</th>
                    <th>联系电话</th>
                    <th>角色</th>
                    <th>操作</th>
                </tr>
                </thead>

                <tbody>
                <tr>
                    <td>系统管理员</td>
                    <td>admin</td>
                    <td>无</td>
                    <td>138****0000</td>
                    <td>系统管理员</td>
                    <td>
                        <a class="btn btn-small" href="#">修改</a>
                        <a class="btn btn-small btn-red" href="#" onclick="return confirmDelete()">删除</a>
                    </td>
                </tr>

                <tr>
                    <td>张老师</td>
                    <td>teacher01</td>
                    <td>计算机学院</td>
                    <td>139****8888</td>
                    <td>部门管理员</td>
                    <td>
                        <a class="btn btn-small" href="#">修改</a>
                        <a class="btn btn-small btn-red" href="#" onclick="return confirmDelete()">删除</a>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>

    </div>
</div>

</body>
</html>