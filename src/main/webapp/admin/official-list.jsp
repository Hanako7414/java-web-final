<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>公务预约管理</title>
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
        <h2>公务预约管理</h2>

        <div class="filter-box">
            <form method="get" action="${pageContext.request.contextPath}/admin/official">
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
                    <input type="text" name="visitDepartment" placeholder="公务访问部门">
                    <input type="text" name="receptionTeacher" placeholder="公务访问接待人">
                    <select name="auditStatus">
                        <option value="">审核状态</option>
                        <option value="PENDING">待审核</option>
                        <option value="APPROVED">已通过</option>
                        <option value="REJECTED">已驳回</option>
                    </select>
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
                    <th>访问部门</th>
                    <th>接待人</th>
                    <th>审核状态</th>
                    <th>操作</th>
                </tr>
                </thead>

                <tbody>
                <tr>
                    <td>2026-06-10</td>
                    <td>屏峰校区</td>
                    <td>2026-06-12</td>
                    <td>某公司</td>
                    <td>李四</td>
                    <td>计算机学院</td>
                    <td>王老师</td>
                    <td><span class="status-pending">待审核</span></td>
                    <td>
                        <a class="btn btn-small" href="appointment-detail.jsp">查看</a>
                        <form method="post" action="${pageContext.request.contextPath}/admin/official-audit" style="display:inline;" onsubmit="return confirmAudit()">
                            <input type="hidden" name="id" value="1">
                            <input type="hidden" name="auditStatus" value="APPROVED">
                            <button class="btn btn-small btn-green" type="submit">通过</button>
                        </form>
                        <form method="post" action="${pageContext.request.contextPath}/admin/official-audit" style="display:inline;" onsubmit="return confirmAudit()">
                            <input type="hidden" name="id" value="1">
                            <input type="hidden" name="auditStatus" value="REJECTED">
                            <button class="btn btn-small btn-red" type="submit">驳回</button>
                        </form>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>

    </div>
</div>

</body>
</html>