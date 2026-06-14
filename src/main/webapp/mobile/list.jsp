<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>预约记录</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>

<div class="page" style="width: 760px;">
    <div class="card">
        <h2 class="title">预约记录</h2>

        <table>
            <thead>
            <tr>
                <th>申请日期</th>
                <th>预约校区</th>
                <th>预约进校时间</th>
                <th>所在单位</th>
                <th>审核状态</th>
                <th>操作</th>
            </tr>
            </thead>

            <tbody>
            <!-- 后端完成后，这里由 Servlet 动态传数据 -->
            <tr>
                <td>2026-06-10</td>
                <td>屏峰校区</td>
                <td>2026-06-10</td>
                <td>测试单位</td>
                <td><span class="status-approved">已通过</span></td>
                <td>
                    <a class="btn btn-small" href="${pageContext.request.contextPath}/mobile/pass?id=1">
                        查看通行码
                    </a>
                </td>
            </tr>

            <tr>
                <td>2026-06-09</td>
                <td>朝晖校区</td>
                <td>2026-06-11</td>
                <td>测试单位</td>
                <td><span class="status-pending">待审核</span></td>
                <td>
                    <a class="btn btn-small btn-gray" href="#">待审核</a>
                </td>
            </tr>
            </tbody>
        </table>

        <br>

        <a class="btn btn-gray" href="${pageContext.request.contextPath}/mobile/my.jsp">返回查询</a>
    </div>
</div>

</body>
</html>