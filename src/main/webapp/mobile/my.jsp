<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>我的预约</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>

<div class="page">
    <div class="card">
        <h2 class="title">我的预约</h2>

        <form method="post" action="${pageContext.request.contextPath}/mobile/my">
            <div class="form-item">
                <label>姓名</label>
                <input type="text" name="visitorName" placeholder="请输入预约时填写的姓名" required>
            </div>

            <div class="form-item">
                <label>身份证号</label>
                <input type="text" name="idCard" placeholder="请输入身份证号" required>
            </div>

            <div class="form-item">
                <label>手机号</label>
                <input type="text" name="phone" placeholder="请输入手机号" required>
            </div>

            <button class="btn btn-full" type="submit">查询预约记录</button>
        </form>

        <p class="tip">
            查询时需输入本人姓名、身份证号和手机号，系统将展示历史预约记录。
        </p>

        <a class="btn btn-gray btn-full" href="${pageContext.request.contextPath}/mobile/channel.jsp">
            返回预约通道
        </a>
    </div>
</div>

</body>
</html>