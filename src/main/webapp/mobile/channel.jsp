<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>社会公众进校预约通道</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <style>
        body {
            background: #fff;
        }

        .channel-box {
            width: 380px;
            margin: 30px auto;
            text-align: center;
            color: #1f3b75;
        }

        .school-name {
            font-size: 20px;
            margin-bottom: 18px;
        }

        .channel-title {
            font-size: 30px;
            font-weight: bold;
            line-height: 44px;
            letter-spacing: 2px;
        }

        .channel-subtitle {
            font-size: 22px;
            margin-top: 12px;
        }

        .channel-qr {
            width: 220px;
            height: 220px;
            margin: 25px auto;
            border: 10px solid #1f3b75;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1f3b75;
            font-weight: bold;
        }

        .channel-tip {
            font-weight: bold;
            line-height: 30px;
        }
    </style>
</head>
<body>

<div class="channel-box">
    <div class="school-name">浙江工业大学</div>

    <div class="channel-title">
        社会公众<br>
        进校预约通道
    </div>

    <div class="channel-subtitle">最长可预约 7 天有效</div>

    <a href="${pageContext.request.contextPath}/mobile/apply.jsp">
        <div class="channel-qr">
            点击进入预约
        </div>
    </a>

    <div class="channel-tip">
        微信扫码 → 填报申请 → 登记车牌 → 验码进校<br>
        机动车入校限速缓行，违停超速将纳入“黑名单”
    </div>

    <br>

    <a class="btn" href="${pageContext.request.contextPath}/mobile/apply.jsp">我要预约</a>
    <a class="btn btn-gray" href="${pageContext.request.contextPath}/mobile/my.jsp">我的预约</a>
</div>

</body>
</html>