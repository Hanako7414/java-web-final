<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Boolean validObj = (Boolean) request.getAttribute("valid");
    boolean valid = validObj != null && validObj;

    String visitorName = (String) request.getAttribute("visitorName");
    String genTime = (String) request.getAttribute("genTime");
    String validEnd = (String) request.getAttribute("validEnd");
    String qrBase64 = (String) request.getAttribute("qrBase64");

    if (visitorName == null) visitorName = "预约人";
    if (genTime == null) genTime = "等待后端生成时间";
    if (validEnd == null) validEnd = "等待后端生成有效期";
%>
<html>
<head>
    <title>通行码</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="pass-bg">

<div class="pass-card">
    <div class="pass-title"><%= visitorName %>通行码</div>

    <div class="pass-time"><%= genTime %></div>

    <div class="qr-wrap">
        <% if (qrBase64 != null && !qrBase64.isBlank()) { %>
        <img class="qr-img" src="<%= qrBase64 %>">
        <% } else { %>
        <div class="qr-placeholder">二维码区域</div>
        <% } %>

        <% if (!valid) { %>
        <div class="invalid-circle"></div>
        <% } %>
    </div>

    <% if (valid) { %>
    <p class="tip">
        有效时间至：<%= validEnd %><br>
        凭此码或身份证进校，并服从学校相关管理规定。
    </p>
    <% } else { %>
    <p style="color:#20a464;">刷新</p>
    <p class="tip">
        当前时间不在有效预约时间内，暂不可进校。
    </p>
    <% } %>

    <a class="btn btn-gray" href="${pageContext.request.contextPath}/mobile/channel.jsp">
        返回预约通道
    </a>
</div>

</body>
</html>