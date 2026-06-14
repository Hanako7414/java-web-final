<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>预约统计</title>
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
        <h2>预约统计</h2>

        <div class="filter-box">
            <form method="get" action="${pageContext.request.contextPath}/admin/stat">
                <div class="filter-grid">
                    <select name="statType">
                        <option value="applyMonth">按申请月度统计</option>
                        <option value="visitMonth">按预约月度统计</option>
                        <option value="campus">按预约校区统计</option>
                        <option value="department">按公务访问部门统计</option>
                    </select>

                    <input type="month" name="month">

                    <select name="campus">
                        <option value="">全部校区</option>
                        <option value="屏峰校区">屏峰校区</option>
                        <option value="朝晖校区">朝晖校区</option>
                        <option value="莫干山校区">莫干山校区</option>
                    </select>

                    <button class="btn" type="submit">统计</button>
                </div>
            </form>
        </div>

        <div class="table-box">
            <table>
                <thead>
                <tr>
                    <th>统计条件</th>
                    <th>预约次数</th>
                    <th>预约人次</th>
                </tr>
                </thead>

                <tbody>
                <tr>
                    <td>2026-06</td>
                    <td>35</td>
                    <td>48</td>
                </tr>
                <tr>
                    <td>屏峰校区</td>
                    <td>22</td>
                    <td>30</td>
                </tr>
                <tr>
                    <td>计算机学院</td>
                    <td>8</td>
                    <td>12</td>
                </tr>
                </tbody>
            </table>
        </div>

    </div>
</div>

</body>
</html>
