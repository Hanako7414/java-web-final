<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>社会公众预约管理</title>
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
        <h2>社会公众预约管理</h2>

        <div class="filter-box">
            <form method="get" action="${pageContext.request.contextPath}/admin/social">
                <div class="filter-grid">
                    <input type="date" name="applyDate" placeholder="申请日期">
                    <input type="date" name="visitDate" placeholder="预约日期">
                    <select name="campus">
                        <option value="">预约校区</option>
                        <option value="屏峰校区">屏峰校区</option>
                        <option value="朝晖校区">朝晖校区</option>
                        <option value="莫干山校区">莫干山校区</option>
                    </select>
                    <input type="text" name="unitName" placeholder="所在单位">
                    <input type="text" name="visitorName" placeholder="预约人姓名">
                    <input type="text" name="idCard" placeholder="身份证号">
                    <button class="btn" type="submit">查询</button>
                </div>
            </form>
        </div>

        <div class="table-box">
            <table>
                <thead>
                <tr>
                    <th>申请日期</th>
                    <th>预约校区</th>
                    <th>预约进校时间</th>
                    <th>所在单位</th>
                    <th>姓名</th>
                    <th>操作</th>
                </tr>
                </thead>

                <tbody>
                <tr>
                    <td>2026-06-10</td>
                    <td>屏峰校区</td>
                    <td>2026-06-10 00:00:00 至 23:59:59</td>
                    <td>测试单位</td>
                    <td>张三</td>
                    <td>
                        <a class="btn btn-small" href="appointment-detail.jsp">查看详情</a>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>

    </div>
</div>

</body>
</html>