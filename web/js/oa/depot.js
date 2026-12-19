// 查询领料单位
function queryLldw() {
    $.ajax({
        type: "post",
        url: "/oa/queryLldw",
        // data: JSON.stringify({title: $("#title").val(), type1: $("#type1").val()}),
        contentType: "application/json;charset=utf-8",
        datatype: "json",
        success: function (data) {
            if (data.length > 0) {
                for (var i = 0; i < data.length; i++) {
                    $('#lldw').append('<option value="' + data[i].ord + '">' + data[i].sort1 + '</option>');
                }
            }
        },
        fail: function () {
            alert("获取领料单位失败！");
        }
    });
}

// 查询出库明细
function queryKuoutInfoDetail() {
    $("form").mLoading();
    $.ajax({
        type: "post",
        url: "queryKuoutInfoDetail",
        data: JSON.stringify($('#myForm').parseForm()),
        contentType: "application/json;charset=utf-8",
        datatype: "json",
        success: function (data) {
            $("form").mLoading('hide');
            // console.log(data.length);
            // console.log(data);
            // console.log('------------------');
            // console.log(bshenniu.decode(data));
            data = $.parseJSON(bshenniu.decode(data));
            if (data != '') {
                var totalPage = data.pageModel.totalPage;
                // 总页数
                $('#totalPage').val(data.pageModel.totalPage);

                $('#cPage').html($('#pageIndex').val()); // 当前页
                $('#tPage').html(data.pageModel.totalPage); // 总页数
                $('#totalCount').html(data.pageModel.totalCount); // 总条数

                // alert($('#pageIndex').val());

                // 控制上一页和首页
                if (Number($('#pageIndex').val()) > 1) {
                    $('#prev').attr('disabled', false);
                    $('#first').attr('disabled', false);
                }
                else {
                    $('#prev').attr('disabled', true);
                    $('#first').attr('disabled', true);
                }

                // 控制下一页和尾页
                if (Number($('#pageIndex').val()) == data.pageModel.totalPage) {
                    $('#next').attr('disabled', true);
                    $('#last').attr('disabled', true);
                }
                else {
                    $('#next').attr('disabled', false);
                    $('#last').attr('disabled', false);
                }
                // console.log(data.pageModel);
                // console.log(data.kuoutDetails);
                $('#ckDetail tbody tr').remove(); // 删除数据
                var kuData = data.kuoutDetails;
                var index;
                var pageMoney = 0;
                if (kuData == '') {
                    $('#ckDetail tbody').append('<tr><td colspan="9" style="color: red">查无资料！</td></tr>');
                }
                for (index in kuData) {
                    var myTbody =
                        "<tr>" +
                        "<td align='center'>" + kuData[index].num + "</td>" +
                        "<td align='center'>" + formatDate(kuData[index].qrdate) + "</td>" +
                        "<td>" + kuData[index].pname + "</td>" +
                        "<td>" + kuData[index].type1 + "</td>" +
                        "<td align='center'>" + kuData[index].sort1 + "</td>" +
                        "<td align='right'>" + kuData[index].num1 + "</td>";
                    if ($('#flag').val() == 0) {
                        myTbody +=
                            "<td align='right'>" + formatMoney(kuData[index].price1) + "</td>" +
                            "<td align='right'>" + formatMoney(kuData[index].money1) + "</td>";
                    }
                    myTbody +=
                        "<td align='center'>" + kuData[index].ph + "</td>" +
                        "<td align='center'>" + kuData[index].ck + "</td>" +
                        "<td align='center'>" + kuData[index].lldw + "</td>" +
                        "</tr>";
                    $('#ckDetail tbody').append(myTbody);
                    pageMoney += kuData[index].money1;
                }

                if ($('#flag').val() == 0) {
                    // 本页合计数量
                    $('#ckDetail tbody').append("<tr style='font-weight: bold;color: #0f74ff'>" +
                        "<td colspan='7' align='right'><span style='color: #0f74ff'>本页成本合计：</span></td>" +
                        "<td align='right'>" + formatMoney(pageMoney) + "</td>" +
                        "<td colspan='3'></td>" +
                        "</tr>");
                    var totalMoney = data.pageModel.totalMoney === undefined ? 0 : data.pageModel.totalMoney;
                    // 总页合计数量
                    $('#ckDetail tbody').append("<tr style='font-weight: bold;color: #c23b2a;'>" +
                        "<td colspan='7' align='right'><span>全部成本合计：</span></td>" +
                        "<td align='right'>" + formatMoney(totalMoney) + "</td>" +
                        "<td colspan='3'></td>" +
                        "</tr>");
                }

                // 各行变色
                $("#ckDetail tr:even").addClass("even");
                $('#pageDiv').show(); // 分页div
            }
            else {
                $('#pageDiv').hide(); // 分页div
            }
        },
        fail: function () {

            alert("提交信息失败！");
        }
    });
}

$(function () {
    // 首页
    $('#first').click(function () {
        $('#pageIndex').val(1);
        queryKuoutInfoDetail();
    });

    // 上一页
    $('#prev').click(function () {
        $('#pageIndex').val(Number($('#pageIndex').val()) - 1);
        queryKuoutInfoDetail();
    });

    // 下一页
    $('#next').click(function () {
        $('#pageIndex').val(Number($('#pageIndex').val()) + 1);
        queryKuoutInfoDetail();
    });

    // 最后一页
    $('#last').click(function () {
        $('#pageIndex').val(Number($('#totalPage').val()));
        queryKuoutInfoDetail();
    });

    // 变更每页大小
    $('#pageSize').change(function () {
        $('#pageIndex').val(1);
        queryKuoutInfoDetail();
    });


});