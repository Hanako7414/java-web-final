<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>审计日志</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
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
        <h2>审计日志</h2>

        <div class="filter-box">
            <form method="get" action="${pageContext.request.contextPath}/admin/audit">
                <div class="filter-grid">
                    <input type="text" name="loginName" placeholder="操作人登录名">
                    <input type="text" name="operation" placeholder="操作类型">
                    <input type="date" name="startDate">
                    <input type="date" name="endDate">
                    <button class="btn" type="submit">查询</button>
                </div>
            </form>
        </div>

        <div class="table-box">
            <table>
                <thead>
                <tr>
                    <th>操作人</th>
                    <th>角色</th>
                    <th>操作类型</th>
                    <th>操作对象</th>
                    <th>IP 地址</th>
                    <th>操作时间</th>
                    <th>完整性校验值</th>
                </tr>
                </thead>

                <tbody>
                <tr>
                    <td>admin</td>
                    <td>SCHOOL_ADMIN</td>
                    <td>查看预约详情</td>
                    <td>appointment:1</td>
                    <td>127.0.0.1</td>
                    <td>2026-06-10 10:20:30</td>
                    <td>HMAC-SM3</td>
                </tr>
                </tbody>
            </table>
        </div>

    </div>
</div>

</body>
</html>
