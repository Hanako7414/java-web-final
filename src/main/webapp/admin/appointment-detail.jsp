<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>预约详情</title>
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
        <h2>预约详情</h2>

        <div class="table-box">
            <table>
                <tr>
                    <th>预约类型</th>
                    <td>公务预约</td>
                    <th>审核状态</th>
                    <td><span class="status-pending">待审核</span></td>
                </tr>

                <tr>
                    <th>申请时间</th>
                    <td>2026-06-10 10:30:00</td>
                    <th>预约校区</th>
                    <td>屏峰校区</td>
                </tr>

                <tr>
                    <th>预约进校时间</th>
                    <td colspan="3">2026-06-12 00:00:00 至 2026-06-12 23:59:59</td>
                </tr>

                <tr>
                    <th>所在单位</th>
                    <td>某公司</td>
                    <th>姓名</th>
                    <td>李四</td>
                </tr>

                <tr>
                    <th>身份证号</th>
                    <td>330602********0011</td>
                    <th>手机号</th>
                    <td>138****8000</td>
                </tr>

                <tr>
                    <th>交通方式</th>
                    <td>机动车</td>
                    <th>车牌号</th>
                    <td>浙A12345</td>
                </tr>

                <tr>
                    <th>公务访问部门</th>
                    <td>计算机学院</td>
                    <th>公务访问接待人</th>
                    <td>王老师</td>
                </tr>

                <tr>
                    <th>来访事由</th>
                    <td colspan="3">交流合作项目。</td>
                </tr>

                <tr>
                    <th>随行人员</th>
                    <td colspan="3">张三，330602********8888，139****9999</td>
                </tr>
            </table>
        </div>

        <br>

        <a class="btn btn-gray" href="javascript:history.back()">返回</a>
    </div>
</div>

</body>
</html>