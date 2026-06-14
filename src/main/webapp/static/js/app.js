function changeAppointmentType() {
    const checked = document.querySelector("input[name='appointmentType']:checked");
    const officialBox = document.getElementById("officialBox");

    if (!checked || !officialBox) {
        return;
    }

    if (checked.value === "OFFICIAL") {
        officialBox.classList.remove("hidden");
    } else {
        officialBox.classList.add("hidden");
    }
}

function changeTransport() {
    const transport = document.querySelector("select[name='transport']");
    const carPlateBox = document.getElementById("carPlateBox");

    if (!transport || !carPlateBox) {
        return;
    }

    if (transport.value === "机动车") {
        carPlateBox.classList.remove("hidden");
    } else {
        carPlateBox.classList.add("hidden");
    }
}

function confirmDelete() {
    return confirm("确定要删除这条记录吗？");
}

function confirmAudit() {
    return confirm("确定提交审核结果吗？");
}

window.onload = function () {
    changeAppointmentType();
    changeTransport();
};