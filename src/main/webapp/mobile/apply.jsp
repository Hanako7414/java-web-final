<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>进校预约申请</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <script src="${pageContext.request.contextPath}/static/js/app.js"></script>
</head>
<body>

<div class="page">
    <div class="card">
        <h2 class="title">进校预约申请</h2>

        <form method="post" action="${pageContext.request.contextPath}/mobile/apply">

            <div class="form-item">
                <label>预约类型</label>
                <div class="radio-row">
                    <label>
                        <input type="radio" name="appointmentType" value="PUBLIC" checked onclick="changeAppointmentType()">
                        社会公众预约
                    </label>
                    <label>
                        <input type="radio" name="appointmentType" value="OFFICIAL" onclick="changeAppointmentType()">
                        公务预约
                    </label>
                </div>
            </div>

            <div class="form-item">
                <label>预约校区</label>
                <select name="campus" required>
                    <option value="">请选择预约校区</option>
                    <option value="屏峰校区">屏峰校区</option>
                    <option value="朝晖校区">朝晖校区</option>
                    <option value="莫干山校区">莫干山校区</option>
                </select>
            </div>

            <div class="form-item">
                <label>预约进校日期</label>
                <input type="date" name="visitDate" required>
            </div>

            <div class="form-item">
                <label>所在单位</label>
                <input type="text" name="unitName" placeholder="请输入所在单位" required>
            </div>

            <div class="form-item">
                <label>姓名</label>
                <input type="text" name="visitorName" placeholder="请输入姓名" required>
            </div>

            <div class="form-item">
                <label>身份证号</label>
                <input type="text" name="idCard" placeholder="请输入身份证号" maxlength="18" required>
            </div>

            <div class="form-item">
                <label>手机号</label>
                <input type="text" name="phone" placeholder="请输入手机号" maxlength="11" required>
            </div>

            <div class="form-item">
                <label>交通方式</label>
                <select name="transport" onchange="changeTransport()" required>
                    <option value="">请选择交通方式</option>
                    <option value="步行">步行</option>
                    <option value="机动车">机动车</option>
                    <option value="非机动车">非机动车</option>
                </select>
            </div>

            <div class="form-item hidden" id="carPlateBox">
                <label>车牌号</label>
                <input type="text" name="carPlate" placeholder="机动车进校请填写车牌号">
            </div>

            <h3 class="sub-title">随行人员，可选</h3>

            <div class="form-item">
                <label>随行人员姓名</label>
                <input type="text" name="companionName" placeholder="请输入随行人员姓名">
            </div>

            <div class="form-item">
                <label>随行人员身份证号</label>
                <input type="text" name="companionIdCard" placeholder="请输入随行人员身份证号">
            </div>

            <div class="form-item">
                <label>随行人员手机号</label>
                <input type="text" name="companionPhone" placeholder="请输入随行人员手机号">
            </div>

            <div id="officialBox" class="hidden">
                <h3 class="sub-title">公务预约信息</h3>

                <div class="form-item">
                    <label>公务访问部门 ID</label>
                    <input type="number" name="visitDepartmentId" placeholder="例如：1">
                </div>

                <div class="form-item">
                    <label>公务访问接待人</label>
                    <input type="text" name="receptionTeacher" placeholder="请输入接待老师姓名">
                </div>

                <div class="form-item">
                    <label>来访事由</label>
                    <textarea name="visitReason" placeholder="请输入来访事由"></textarea>
                </div>
            </div>

            <button class="btn btn-full" type="submit">提交预约</button>
        </form>

        <p class="tip">
            说明：社会公众预约提交后自动审核通过；公务预约需由访问部门审核通过后生效。
        </p>
    </div>
</div>

</body>
</html>