<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>部门管理</title>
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
        <h2>部门管理</h2>

        <div class="filter-box">
            <form method="get" action="${pageContext.request.contextPath}/admin/dept">
                <div class="filter-grid">
                    <input type="text" name="deptNo" placeholder="部门编号">
                    <select name="deptType">
                        <option value="">部门类型</option>
                        <option value="行政部门">行政部门</option>
                        <option value="直属部门">直属部门</option>
                        <option value="学院">学院</option>
                    </select>
                    <input type="text" name="deptName" placeholder="部门名称">
                    <button class="btn" type="submit">查询</button>
                </div>
            </form>
        </div>

        <div class="filter-box">
            <h3>新增部门</h3>
            <form method="post" action="${pageContext.request.contextPath}/admin/dept">
                <div class="filter-grid">
                    <input type="text" name="deptNo" placeholder="部门编号" required>
                    <select name="deptType" required>
                        <option value="">请选择类型</option>
                        <option value="行政部门">行政部门</option>
                        <option value="直属部门">直属部门</option>
                        <option value="学院">学院</option>
                    </select>
                    <input type="text" name="deptName" placeholder="部门名称" required>
                    <button class="btn btn-green" type="submit">新增</button>
                </div>
            </form>
        </div>

        <div class="table-box">
            <table>
                <thead>
                <tr>
                    <th>部门编号</th>
                    <th>部门类型</th>
                    <th>部门名称</th>
                    <th>操作</th>
                </tr>
                </thead>

                <tbody>
                <tr>
                    <td>D001</td>
                    <td>学院</td>
                    <td>计算机学院</td>
                    <td>
                        <a class="btn btn-small" href="#">修改</a>
                        <a class="btn btn-small btn-red" href="#" onclick="return confirmDelete()">删除</a>
                    </td>
                </tr>
                <tr>
                    <td>D003</td>
                    <td>行政部门</td>
                    <td>保卫处</td>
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
