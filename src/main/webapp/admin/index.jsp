<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>后台管理首页</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">

<div class="top-nav">校园通行码预约管理系统后台</div>

<div class="admin-layout">
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/admin/index.jsp">后台首页</a>
        <a href="${pageContext.request.contextPath}/admin/dept-list.jsp">部门管理</a>
        <a href="${pageContext.request.contextPath}/admin/admin-list.jsp">管理员管理</a>
        <a href="${pageContext.request.contextPath}/admin/social-list.jsp">社会公众预约管理</a>
        <a href="${pageContext.request.contextPath}/admin/official-list.jsp">公务预约管理</a>
        <a href="${pageContext.request.contextPath}/admin/stat.jsp">统计功能</a>
        <a href="${pageContext.request.contextPath}/admin/audit-list.jsp">审计日志</a>
        <a href="${pageContext.request.contextPath}/admin/logout">退出登录</a>
    </div>

    <div class="content">
        <div class="card">
            <h2>后台首页</h2>
            <p>欢迎进入校园通行码预约管理系统后台。</p>

            <div class="filter-grid">
                <div class="card">
                    <h3>社会公众预约</h3>
                    <p>查看、查询和统计社会公众预约记录。</p>
                </div>

                <div class="card">
                    <h3>公务预约</h3>
                    <p>查询、审核和统计公务预约记录。</p>
                </div>

                <div class="card">
                    <h3>部门管理</h3>
                    <p>维护学校行政部门、直属部门和学院信息。</p>
                </div>

                <div class="card">
                    <h3>安全审计</h3>
                    <p>查看管理员登录、查看预约详情、审核等操作日志。</p>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
