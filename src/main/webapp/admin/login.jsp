<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>管理员登录</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>

<div class="page">
    <div class="card">
        <h2 class="title">后台管理端登录</h2>

        <form method="post" action="${pageContext.request.contextPath}/admin/login">
            <div class="form-item">
                <label>登录名</label>
                <input type="text" name="loginName" placeholder="请输入登录名" required>
            </div>

            <div class="form-item">
                <label>密码</label>
                <input type="password" name="password" placeholder="请输入密码" required>
            </div>

            <button class="btn btn-full" type="submit">登录</button>
        </form>

        <p class="tip">
            密码需满足等保三级复杂度要求：长度 8 位以上，包含数字、大小写字母和特殊字符。
        </p>
    </div>
</div>

</body>
</html>