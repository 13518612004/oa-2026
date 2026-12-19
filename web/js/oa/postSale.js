// 计算宽度百分比
function fixWidth(percent) {
    return (document.body.clientWidth - 400) * percent;
}

// 查看维修明细
function getDetail(x, y) {
    console.log("弹出合同明细");
    // 删除查看记录
    $('.oldVer').remove();
    $('.pictures').children().remove();
    var d = {"ps": x, "status": y};

    $('#ps').val(x);
    $('#psId').val(x);
    $('#funId').val(x);

    $('#dd').dialog({
        title: '合同明细',
        width: 1000,
        height: 800,
        closed: false,
        zIndex: 100,
        cache: false,
        modal: true,
        onOpen: function () {
            $.ajax({
                type: 'post',
                url: "queryXLDetail",
                contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
                data: JSON.stringify(d),
                dataType: "json",
                success: function (data) {
                    // 显示查询按钮
                    if (data.postSale.tempVer > 1 && data.xlM) {
                        $('#queryOld').show();
                    }
                    else {
                        $('#queryOld').hide();
                    }

                    $('#queryOld').attr("psId", data.postSale.id);
                    // console.log(data);
                    $("#head1").empty();
                    $("#head2 tbody").empty();
                    $("#head3 thead").empty();
                    $("#head3 tbody").empty();
                    $("#head3 tfoot").empty();
                    $('#xlTitle span').empty();
                    $('#spList tbody').empty();
                    $('#postType').val('');

                    // <p onclick="$('#dd').dialog('close')">
                    if (data != '') {
                        // console.log("状态1："+data.postSale.status)
                        // console.log("状态2："+data.postSale.updateStatus)
                        // console.log("状态3xlS："+data.xlS)
                        // console.log("xlU："+data.xlU)
                        // 标题颜色
                        if (data.postSale.status == 0) {
                            $('#xlTitle').append('<span style="color: orange;font-size: 16px">(单据待审_' + data.postSale.dqspr + ')</span>');
                        } else if (data.postSale.status == 2) {
                            $('#xlTitle').append('<span style="color: red;font-size: 16px">(审核不过)</span>');
                        } else if (data.postSale.status == 3) {
                            $('#xlTitle').append('<span style="color: green;font-size: 16px">(修理完成)</span>');
                        } else if (data.postSale.status == 4) {
                            $('#xlTitle').append('<span style="color: green;font-size: 16px">(结算完成)</span>');
                        } else if (data.postSale.status == 5) {
                            $('#xlTitle').append('<span style="color: #D02AE8FF;font-size: 16px">(待结算)</span>');
                        } else if (data.postSale.status == 1 && data.postSale.updateStatus != 3) {
                            $('#xlTitle').append('<span style="color: green;font-size: 16px">(审核通过)</span>');
                        }

                        if (data.postSale.updateStatus == 3) {
                            $('#xlTitle').append('<span style="color: orange;font-size: 16px">(变更待审)</span>');
                        }

                        // 审批按钮状态（增加王总审批240124）变更为韩晓娟83审批 再变更为王明山748
                        if (data.xlS && ((data.postSale.status == 3 && (data.user == 748 || data.user == 63)) || (data.postSale.status == 0) || (data.postSale.updateStatus == 3)) && (data.dqspr == data.postSale.dqspr)) {
                            $("#spXL").show();
                        }
                        else {
                            $("#spXL").hide();
                        }
                        // 修改按钮状态:有修改权限和不能处在待审状态
                        if (data.xlU && ((data.postSale.status != 0 && data.postSale.status != 4 && data.postSale.status != 5) && data.postSale.updateStatus != 3)) {
                            $("#updateXL").show();
                        }
                        else {
                            $("#updateXL").hide();
                        }

                        // 版本
                        // var version = (data.postSale.version > 1) ? ('(V'+data.postSale.version+')') : '';

                        // 合同类型如：质保、维修、销货
                        var htlx = data.postSale.psNo;
                        if (htlx.search("Z") != -1) {
                            htlx = '质保';
                        } else if (htlx.search("W") != -1) {
                            htlx = '维修';
                        } else if (htlx.search("X") != -1) {
                            htlx = '销货';
                        }
                        else {
                            htlx = '';
                        }
                        // 原车状态
                        var lastStatus = "无";
                        if (data.postSale.lastStatus == 1) {
                            lastStatus = '首达回厂';
                        } else if (data.postSale.lastStatus == 2) {
                            lastStatus = '首达未提';
                        } else if (data.postSale.lastStatus == 3) {
                            lastStatus = '外来维修';
                        } else if (data.postSale.lastStatus == 4) {
                            lastStatus = '网点维修';
                        } else if (data.postSale.lastStatus == 5) {
                            lastStatus = '商务理赔';
                        } else if (data.postSale.lastStatus == 6) {
                            lastStatus = '老客户';
                        } else if (data.postSale.lastStatus == 7) {
                            lastStatus = '新客户';
                        } else if (data.postSale.lastStatus == 8) {
                            lastStatus = '提车加配';
                        }
                        // 交付方式
                        var postType = '自提';
                        if (data.postSale.postType == 2) {
                            postType = '发运';
                        }
                        // 交付方式
                        $('#postType').val(postType);
                        $('#htlx').html(htlx);
                        $('#head1').append(
                            '<ul class="ps-ul">' +
                            '<li>服务编号：' + data.postSale.psNo + '<span id="ver"></span></li>' +
                            '<li>购货单位：' + data.postSale.company + '</li>' +
                            '<li>客户姓名：' + data.postSale.person + '</li>' +
                            '<li>联系电话：' + data.postSale.tel + '</li>' +
                            '</ul>' +
                            '<ul class="ps-ul">' +
                            '<li>原合同号：' + ((data.postSale.contractNo == '') ? '无' : data.postSale.contractNo) + '</li>' +
                            '<li>销售人员：' + ((data.postSale.saleUser == null) ? '无' : data.postSale.saleUser) + '</li>' +
                            '<li>交付日期：' + formatDate(data.postSale.ccrq) + '</li>' +
                            '<li>客户地址：' + data.postSale.address + '</li>' +
                            '</ul>'
                            +
                            '<ul class="ps-ul">' +
                            '<li>服务项目：' + lastStatus + '</li>' +
                            '<li>原车出库：' + ((data.postSale.lastKuout == null) ? "无" : ((data.postSale.lastKuout == '') ? "无" : data.postSale.lastKuout)) + '</li>' +
                            '<li>交付方式：' + postType + '</li>' +
                            '<li>&nbsp;</li>' +
                            '</ul>'
                        );
                        // 合同号
                        $('#contractNo').val(data.postSale.psNo);

                        // 判断是否为销货
                        var isXh = (data.postSale.psNo.search('X') != -1);
                        // 销货标识赋值
                        $('#xhFlag').val(isXh);
                        // 若为销货，则该部分不显示
                        if (!isXh) {
                            // 显示原车信息
                            $('.xl_div').show();
                            $('#xlmx_div span').html('二、修理配置明细：');

                            $("#head2 tbody").append(
                                '<tr>' +
                                '<td>' + data.postSale.gcysName + '</td>' +
                                '<td>' + data.postSale.ggxx + '</td>' +
                                '<td>' + data.postSale.vin + '</td>' +
                                '<td>' + data.postSale.cxysName + '</td>' +
                                '<td>' + data.postSale.dlysName + '</td>' +
                                '<td>' + data.postSale.total + '</td>' +
                                '</tr>'
                            );

                            $("#head2 tbody tr td").css({'text-align': 'center'});
                            $("#head2 tr td").css({'border-color': 'black'});
                        }
                        else {
                            // 隐藏原车信息
                            $('.xl_div').hide();
                            $('#xlmx_div span').html('销货明细：');
                        }

                        // 修理明细
                        var psList = data.psList;
                        var head3Detail = '<tr>' +
                            '<td>序号</td>' +
                            '<td>名称</td>' +
                            '<td>规格</td>' +
                            '<td>数量</td>';
                        // 是否有权限
                        if (data.xlM) {
                            head3Detail += '<td>单价（元）</td>' +
                                '<td>总价（元）</td>';
                        }
                        head3Detail +=
                            '<td>车间协助</td>' +
                            '</tr>';
                        // 台头
                        $('#head3 thead').append(head3Detail);
                        $('#head3 thead tr td').addClass('vert');
                        // 合计
                        var sumP = 0;

                        if (data.psList.length > 0) {
                            for (var i = 0; i < psList.length; i++) {
                                // 判断版本显示格式
                                var version = ''; //(data.postSale.version > 1) ? ('(V'+data.postSale.version+')') : '';
                                if (data.postSale.version > 1) {
                                    if (psList[i].status == 1) {
                                        $('#ver').css('color', 'black'); // 恢复原颜色
                                        version = '(V' + data.postSale.version + ')';
                                    } else {
                                        version = '(临V' + data.postSale.tempVer + ')';
                                        $('#ver').css('color', 'red');
                                    }
                                }
                                $('#ver').html(version);

                                var psListTD = '<tr>' +
                                    '<td style="text-align: center">' + (i + 1) + '</td>' +
                                    '<td>' + psList[i].pjname + '</td>' +
                                    '<td>' + psList[i].pjtype + '</td>' +
                                    '<td style="text-align: right">' + psList[i].count + '</td>';
                                // 是否有权限
                                if (data.xlM) {
                                    var total = psList[i].price * psList[i].count;
                                    sumP += total;
                                    psListTD += '<td style="text-align: right">' + psList[i].price + '</td>' +
                                        '<td style="text-align: right">' + formatMoney(total) + '</td>';
                                }
                                psListTD += '<td style="text-align: center">' + ((psList[i].isXz == 1) ? '是' : '否') + '</td>' + '</tr>';

                                $('#head3 tbody').append(psListTD);
                            }
                        }
                        else {
                            $('#head3 tbody').append(
                                '<tr>' +
                                '<td style="color: red;" colspan="7">查无资料！</td>' +
                                '</tr>'
                            );
                        }

                        $("#head3 tr:even").addClass("even");

                        // 备注信息
                        var bzList = data.psBzList;
                        if (bzList.length == 1) {
                            $('#head3 tfoot').append(
                                '<tr>' +
                                '<td colspan="10"><textarea class="ps-textarea" style="width: 100%;" readonly>' + bzList[0].remark + '</textarea></td>' +
                                '</tr>'
                            );
                        }

                        // 合同总价
                        $('#head3 tfoot').append(
                            '<tr>' +
                            '<td colspan="10" style="font-weight: bold">合同总价：' + formatMoney(sumP) + '元，大写：' + daxie(sumP) + '。</td>' +
                            '</tr>');
                        // 边框设置为黑色
                        $("#head3 tr td").css({'border-color': 'black'});

                        // 合同总价
                        $('#tprice').val('');
                        $('#tprice').val((sumP > 0) ? 2 : 0); // 结算状态
                        // console.log("合同总价："+data.postSale.tmoney);
                        $('#tmoney').val(data.postSale.tmoney);

                        // 人员信息
                        $('#doInfo div').remove();
                        var doInfo =
                            "<div style='float: left;display: inline-block;width: 33%; text-align: left'>制单人：" + formatUser(data.postSale.createUser) + "</div>"
                        // "<div style=' left:0;width: 120px%; text-align: left; border: 1px solid red'>制单人：" + formatUser(data.postSale.createUser) + "</div>"
                            + "<div style='float: left;display: inline-block;width: 33%'><span id='wcdj'>完成登记：" + formatUser(data.postSale.completeName) + "</span></div>"
                            + "<div style='float: left;display: inline-block;width: 33%'>结算：" + formatUser(data.postSale.checkName) + "</div>";
                        $('#doInfo').append(doInfo);
                        //  新增结算备注 240423 add
                        if (null != data.postSale.checkRemark) {
                            $('#doInfo').append('<div style="text-align: left;padding-top: 30px;">结算备注：'+data.postSale.checkRemark+'</div>');
                        }

                        // 根据是否销货判断是否显示“进度登记”
                        if (isXh) {
                            $('#wcdj').html('&nbsp;');
                        }

                        // 显示审批记录
                        var spList = data.psLog;
                        if (spList.length > 0) {
                            for (var i = 0; i < spList.length; i++) {
                                var psInfo = '<tr>' +
                                    '<td align="center">' + formatTime(spList[i].spDate) + '</td>' +
                                    '<td align="center">V' + spList[i].version + '</td>' +
                                    '<td align="center">' + spList[i].spUserName + '</td>' +
                                    '<td align="center">' + ((spList[i].spjg == 1) ? '同意' : '否决') + '</td>' +
                                    '<td>' + spList[i].spyj + '</td>' +
                                    '</tr>';
                                $(psInfo).appendTo($('#spList tbody'));
                            }
                        }
                        else {
                            $('<tr><td colspan="5" style="color: red">暂无审批记录！</td></tr>').appendTo($('#spList tbody'));
                        }

                        // console.log("进度按钮："+(data.xlU && (data.postSale.status == 1 && (data.postSale.updateStatus == 0 || data.postSale.updateStatus == 1))));
                        // console.log("结算："+(data.xlJs && data.postSale.status == 3));
                        // console.log("结算xlJs："+(data.xlJs));
                        // console.log("结算status："+(data.postSale.status == 3));

                        // 进度按钮（修改权限+审批通过或生产完成&&未变更或变更通过）
                        /*      if ((data.xlU && (data.postSale.status == 1 && (data.postSale.updateStatus == 0 || data.postSale.updateStatus == 1)))
                                  || (data.xlJs && data.postSale.status == 3)) {

                                // console.log('状态：'+(data.postSale.status == 3 ))
                                // console.log('总价：'+($('#tprice').val() =='' )+'-'+$('#tprice').val())
                                if (data.postSale.status == 3 && ($('#tprice').val() =='' || $('#tprice').val() == '0')) {
                                  $("#updateDegree").hide();
                                }
                                else {
                                  $("#updateDegree").show();
                                  var statusData = (data.postSale.status == 3 && data.xlJs && ($('#tprice').val() > 0 )) ? '[{"id":"4", "name":"结算完成"}]' : '[{"id":"3", "name":"修理完成"}]';

                                  $("#status").combobox({
                                    width : 150,
                                    editable : false,
                                    // url : "caSysDictController.do?getDictList&dictCode=MZ",
                                    data : JSON.parse(statusData),
                                    valueField : 'id',
                                    textField : 'name'//,
                                    //value : 1  //这里就是赋值。是你加载数据字典得值
                                  })
                                }
                              }*/
                        // alert(data.postSale.spUid);
                        // alert(data.postSale.dqspr);
                        // alert(data.postSale.dqspr != null);
                        // 进度按钮显示
                        $("#updateDegree").show();
                        // 维修车辆&&修理完成&&王总待审，不显示进度按钮
                        if (data.postSale.type == 2 && data.postSale.status == 3 && data.postSale.dqspr != null) {
                            $("#updateDegree").hide();
                        }

                        // alert('状态'+data.postSale.status);
                        // alert('类型'+data.postSale.type);
                        // 王总72不显示
                        // 变更为韩晓娟83不显示 240621
                        if (data.postSale.status == 3 && (data.user == 83)) {
                            $("#updateDegree").hide();
                        }

                        var statusData;
                        var jswc = '[{"id":"4", "name":"结算完成"}]';
                        $("#updateDegree").linkbutton({disabled: false});
                        // alert('xlDj:'+data.xlDj);
                        // 有修改权限&&审批通过&&无变更不过情况，显示修理完成
                        if ((data.postSale.status == 1 && data.postSale.updateStatus <= 1)) {
                            // 销货
                            if (isXh) {
                                if (data.xlJs) {
                                    statusData = jswc;
                                }
                                else {
                                    $.messager.alert('提示', '合同通过，请联系财务结算！', 'info');
                                    // alert('合同通过，请联系财务结算！');
                                    // $("#updateDegree").linkbutton({disabled: true});
                                    $("#updateDegree").hide();
                                }
                            }
                            // 结算权限&&状态不为修理完成，则不显示进度
                            else if (data.xlJs && data.postSale.status != 3) {
                                $("#updateDegree").hide();
                            }
                            // 修理登记
                            else if (data.xlDj) {
                                statusData = '[{"id":"3", "name":"修理完成"}]';
                            }
                            else if (data.xlS) {
                                // $("#updateDegree").linkbutton({disabled: true});
                                $("#updateDegree").hide();
                            }
                        }
                        // 有结算权限&&修理完成，显示结算完成
                        else if (data.xlJs && data.postSale.status == 3) {
                            statusData = jswc;
                        }
                        else {
                            $("#updateDegree").linkbutton({disabled: true});
                            // $("#updateDegree").hide();
                        }

                        // 赋值下拉选单
                        if (statusData != undefined) {
                            statusData = JSON.parse(statusData);
                            if (statusData[0].id == '4') {
                                $('#checkRemarkP').show();
                            }
                            else {
                                $('#checkRemarkP').hide();
                            }
                            $("#status").combobox({
                                width: 150,
                                editable: false,
                                // url : "caSysDictController.do?getDictList&dictCode=MZ",
                                data: statusData,
                                valueField: 'id',
                                textField: 'name',
                                value: statusData[0].id  //这里就是赋值。是你加载数据字典得值
                            })
                        }

                        // 出门证按钮显示判断(lastStatus=2)
                        if ((data.postSale.status == 4 || data.postSale.status == 5) && (data.postSale.lastStatus != 2)) {
                            $('#cmz').show();
                            $("#updateDegree").hide();
                        }
                        else {
                            $('#cmz').hide()
                        }

                        // 显示图片
                        console.log("图片个数："+ $('.pictures').children().size());
                        // 如果没有产生图片时显示图片
                        if ($('.pictures').children().size() == 0) {
                            getImageIds();
                        }
                    }
                }
            });
        }
    });
}

// 格式化人员日期
function formatUser(user) {
    return (null != user) ? user : '';
}

// 审批维修
function spXL() {
    $('#spDialog').dialog({
        title: '修理审批',
        width: 380,
        height: 240,
        closed: false,
        cache: false,
        modal: true
    })
}

// 进度登记
function updateDegree() {

    $('#degreeDialog').dialog({
        title: '进度登记',
        width: 380,
        height: 300,
        closed: false,
        cache: false,
        modal: true
    });
    // alert(JSON.parse('[{"id":"3", "name":"生产通过"}]'));
    // $("#status").append('<option value="3">生产完成</option>');
    /*$("#status").combobox({
        width : 150,
        editable : false,
        // url : "caSysDictController.do?getDictList&dictCode=MZ",
        data : JSON.parse('[{"id":"3", "name":"生产通过"}]'),
        valueField : 'id',
        textField : 'name',
        value : 1  //这里就是赋值。是你加载数据字典得值
      });*/
}


// 取消审批，清空数据
function spCancel() {
    $('#spDialog').dialog('close');
    $('#spyj').val('');
    $('input[name=spjg]').attr('checked', false);
}

// 提交审批
function spCommit() {
    console.log('1');
    var flag = false;
    if ($("input[name='rspjg']:checked").val() === undefined) {
        console.log('2');
        $('#spjgL').css('background-color', 'red');
        flag = false;
    }
    else {
        console.log('3');
        $('#spjgL').css('background-color', 'white');
        $('#spjg').val($("input[name='rspjg']:checked").val()); // 赋值
        flag = true;
    }
    if (($.trim($('#tspyj').val())).length < '4') {
        console.log('4');
        $('#spyjL').css('background-color', 'red');
        flag = false;
    }
    else {
        console.log('5');
        $('#spyjL').css('background-color', 'white');
        $('#spyj').val($.trim($('#tspyj').val()));
        flag = true;
    }
    if (flag) {
        console.log('6');
        commit2('mainForm', 'updateXlSp');
    }
}

function checkMoney(val) {
    var reg = /^((0{1}\.\d+)|([1-9]\d*\.{1}\d+)|([1-9]+\d*))$/g;
    // var reg =/^-[1-9]\d*\.\d*|-0\.\d*[1-9]\d*$/g;
    return reg.test(val);
}

// 根据单价计算
function pjPriceChange(obj) {
    var pjPrice = parseFloat(obj.val());
    if (pjPrice < 0) {
        $.messager.alert('警告', '单价不能小于零!', 'warning');
        return;
    }
    obj.val((checkMoney(pjPrice) ? pjPrice : 0));
    var pjCount = obj.parent().prev().children().val();
    if (pjCount > 0) {
        obj.parent().next().children().val((pjPrice * pjCount).toFixed(2));
    }
    else {
        console.log('数量格式不对！');
    }
    calcTmoney();
}

// 根据数量计算
function pjCountChange(obj) {
    var pjCount = obj.val();
    obj.val((checkMoney(pjCount) ? pjCount : 0));
    var pjPrice = obj.parent().next().children().val();
    if (pjPrice > 0) {
        obj.parent().next().next().children().val((pjPrice * pjCount).toFixed(2));
    }
    else {
        console.log('价格格式不对！');
    }
    calcTmoney();
}

// 计算总价格
function calcTmoney() {
    var tmoney = 0;
    $('#detailTb tbody tr').each(function () {
        var dj = Number($(this).children('td').eq(5).children().val());
        tmoney += (Number(dj) > 0) ? dj : 0;
        console.log(tmoney);
    });
    var tomneyF = formatMoney(tmoney);

    $('#tmoney').val(tmoney);
    $('span[name=xstotal]').html(tomneyF);

    $('#dxTotal').html(daxie(tmoney));
}

// 动态删除行
function removeMyTr(obj) {
    obj.parent().parent().remove();
    // $("#detailTb tr:odd").addClass("even");
    // $.parser.parse($('#detailTb'));
}

// 跳转到变更
function updateXL() {
    commit2("mainForm", "initUpdate");
}

// 更新进度
function updateStatus() {

    var status = $('#status').combobox('getValue');
    var updateDate = $('#jdrq').textbox('getValue');

    if (status == '') {
        $('#status').parent().css('background-color', 'red');
        return;
    }
    if (updateDate == '') {
        $('#jdrq').parent().css('background-color', 'red');
        return;
    }

    var d = {
        "ps": $('#ps').val(),
        "status": status,
        "checkRemark": $.trim($('#checkRemark').val()),
        "updateDate": updateDate
    };
    console.log("进度数据：" + JSON.stringify(d));
    var title = $('.ps-ul li').eq(0).html();
    $.ajax({
        type: 'post',
        url: 'updateStatus',
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        data: JSON.stringify(d),
        dataType: "json",
        success: function (result) {
            $('#showInfo').dialog({
                title: title,
                width: 380,
                height: 180,
                closed: false,
                cache: false,
                modal: true
            });

            $('#infoText').html(result.msg);
            $('#degreeDialog').dialog('close');
            $('#dd').dialog('close');
        },
        error: function (result) {
            if (result.status == 500) {
                $('#showInfo').dialog({
                    title: title,
                    width: 380,
                    height: 180,
                    closed: false,
                    cache: false,
                    modal: true
                });
                $('#infoText').html('系统异常，请联系系统管理员！');
            }
            console.log(result)
        }
    });

    // 关闭前，调用查询功能
    $('#degreeDialog').window({
        onBeforeClose: function () {
            $('#query').click();
        }
    });
}

function queryOldVer() {
    $.ajax({
        type: 'post',
        url: 'queryPsOldVer',
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        data: JSON.stringify({"psId": $('#queryOld').attr('psId')}),
        // dataType : "json",
        success: function (result) {

            if (result.length > 0) {
                // 删除查看记录
                $('.oldVer').remove();
                var str = "";
                for (var i = 0; i < result.length; i++) {
                    var psData = result[i];
                    var psLists = psData.psList;
                    var psBzs = psData.psBz;
                    str += '<div class="oldVer" style="width: 95%;text-align:left;margin:auto;margin-top:10px;font-family: verdana,arial,sans-serif;">' +
                        '<span style="background-color:lightgoldenrodyellow">' + psData.status + '（V' + psData.version + '）</span></div>'
                        + '<table class="ver-table oldVer" style="width: 95%;margin:auto;margin-top: 10px;">'
                        + '<thead>'
                        + '<tr>'
                        + '<th align="center" width="10%" className="vert">序号</th>'
                        + '<th align="center" width="20%" className="vert">名称</th>'
                        + '<th align="center" width="30%" className="vert">规格</th>'
                        + '<th align="center" width="10%" className="vert">数量</th>'
                        + '<th align="center" width="10%" className="vert">单价（元）</th>'
                        + '<th align="center" width="10%" className="vert">总价（元）</th>'
                        + '<th align="center" width="10%" className="vert">车间协助</th>'
                        + '</tr>'
                        + '</thead>'
                        + ' <tbody>';
                    if (psLists.length > 0) {
                        for (var j = 0; j < psLists.length; j++) {
                            var psList = psLists[j];
                            str += '<tr>'
                                + '<td align="center">' + (j + 1) + '</td>'
                                + '<td align="left">' + psList.pjname + '</td>'
                                + '<td align="left">' + psList.pjtype + '</td>'
                                + '<td align="right">' + psList.count + '</td>'
                                + '<td align="right">' + psList.price + '</td>'
                                + '<td align="right">' + (psList.count * psList.price) + '</td>'
                                + '<td align="center">' + (psList.isXz == 1 ? '是' : '否') + '</td>'
                                + '</tr>';
                        }
                    }
                    if (psBzs.length > 0) {
                        for (var y = 0; y < psBzs.length; y++) {
                            str += '<tr>'
                                + '<td colSpan="7">' + psBzs[y].remark + '</td>'
                                + '</tr>';
                        }
                    }
                    if (psData.totalMoney > 0) {
                        str += '<tr>'
                            + '<td colSpan="7">合同总金额：' + formatMoney(psData.totalMoney) + '元。</td>'
                            + '</tr>';
                    }
                    str += ' </tbody>'
                        + '</table>';
                }
                $('#oldver').append(str);
                $('.ver-table tr td').css('border', '1px solid black');
                $('.ver-table').addClass('gridtable');
            }
        }
    });
}

// 查看明细生成派工单
function getDetailForPg(x, y) {
    if ($('#wxpgC').val() == '') {
        $.messager.alert("操作提醒", "暂无派工权限！", 'warning');
        return;
    }
    var d = {"ps": x, "status": y};

    $('#ps').val(x);
    $('#psId').val(x);

    $('#pgd').dialog({
        title: '新增派工单',
        width: 1000,
        height: 800,
        closed: false,
        cache: false,
        modal: true,
        onOpen: function () {
            $.ajax({
                type: 'post',
                url: "queryXLDetail",
                contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
                data: JSON.stringify(d),
                dataType: "json",
                success: function (data) {
                    console.log(JSON.stringify(data));
                    $('.pgInfo').empty();
                    $('#pghead2 tbody').empty();
                    $('[name=fwxz]').attr('checked', false);
                    $('[name=bzpg]').attr('checked', false);

                    $('#pgmx tbody').empty();
                    $('#pgmx tfoot').empty();
                    // 隐藏打印
                    $('#prtPgd').hide();

                    if (data != undefined) {
                        $('[name=fwxz]').each(function () {
                            var xx = data.postSale.psNo.substring(0, 1);
                            if (xx == 'W' && $(this).val() == '维修') {
                                // $(this).click();
                                // $(this).attr('checked', 'checked');
                                $(this).prop('checked', true);
                                return false;
                            } else if (xx == 'X' && $(this).val() == '销货') {
                                $(this).prop('checked', true);
                                return false;
                            } else if (xx == 'Z' && $(this).val() == '质保') {
                                $(this).prop('checked', true);
                                return false;
                            }
                        });

                        $('#fwbh').html(isNotEmpty(data.postSale.psNo));
                        $('#yhth').html(isNotEmpty(data.postSale.contractNo));
                        $('#khdz').html(isNotEmpty(data.postSale.address));
                        $('#pghead2 tbody').append(
                            '<tr>'
                            + '<td align="center">' + isNotEmpty(data.postSale.gcysName) + '</td>'
                            + '<td align="center">' + isNotEmpty(data.postSale.ggxx) + '</td>'
                            + '<td align="center">' + isNotEmpty(data.postSale.cxysName) + '</td>'
                            + '<td align="center">' + isNotEmpty(data.postSale.dlysName) + '</td>'
                            + '<td align="center">' + isNotEmpty(data.postSale.total) + '</td>'
                            + '</tr>'
                        );

                        // 派工明细表
                        var psList = data.psList;
                        var trStr = "";
                        for (var x = 0; x < psList.length; x++) {
                            trStr += '<tr>'
                                + '<td class="myTd" style="text-align:center;width:8%"><span>' + (x + 1) + '</span><img src="/oa/css/eui/images/clear.png" onclick="removeMyTr($(this))"></td>'
                                + '<td style="width:40%"><input name="pjname" class="tdInput" style="width: 100%;" value="' + psList[x].pjname + '" autocomplete="off"></td>'
                                + '<td class="myTd" style="width:42%"><input name="pjtype" class="tdInput" style="width: 100%;" value="' + psList[x].pjtype + '" autocomplete="off"></td>'
                                + '<td class="myTd" style="width:7%"><input name="count" class="tdInput" onchange="pjCountChange($(this))" style="width: 100%;text-align: center" autocomplete="off" value="' + psList[x].count + '"></td>'
                                + '</tr>';
                        }
                        $('#pgmx tbody').append(trStr);

                        // 派工明细表
                        var psBzList = data.psBzList;
                        var bzStr = "";
                        if (psBzList.length > 0) {
                            for (var y = 0; y < psBzList.length; y++) {
                                bzStr += '<tr>'
                                    + '<td colspan="4"><textarea id="pgRemark" name="pgRemark" style="width:100%;height:150px;border:0;border-style: none;outline-color: invert;outline-style: none;outline-width: 0px">' + psBzList[y].remark + '</textarea></td></tr>';
                            }
                        }
                        else {
                            bzStr += '<tr>'
                                + '<td colspan="4"><textarea id="pgRemark" name="pgRemark" style="width:100%;height:150px;border:0;border-style: none;outline-color: invert;outline-style: none;outline-width: 0px"></textarea></td></tr>';
                        }
                        $('#pgmx tfoot').append(bzStr);
                    }
                }
            })
        }
    })
}

function addPgMx() {
    var trStr = '<tr>'
        + '<td class="myTd" style="text-align:center;width:8%"><span>' + ($('#pgmx tbody tr').size() + 1) + '</span><img src="/oa/css/eui/images/clear.png" onclick="removeMyTr($(this))"></td>'
        + '<td style="width:40%"><input name="pjname" class="tdInput" style="width: 100%;" autocomplete="off"></td>'
        + '<td class="myTd" style="width:42%"><input name="pjtype" class="tdInput" style="width: 100%;" autocomplete="off"></td>'
        + '<td class="myTd" style="width:7%"><input name="count" class="tdInput" onchange="pjCountChange($(this))" style="width: 100%;text-align: center" autocomplete="off"></td>'
        + '</tr>';

    $('#pgmx tbody').append(trStr);
}

function isNotEmpty(str) {
    return (str != null && str != '' && str != 'null') ? str : '无';
}

function commitPgd() {
    // 服务性质
    var fwxzList = []; // 存放选中项的数组
    $('input[name="fwxz"]').each(function () {
        if ($(this).is(":checked")) {
            var value = $(this).val(); // 获取当前复选框的值
            fwxzList.push(value); // 将选中项添加到数组中
        }
    });
    console.log(fwxzList); // 输出选中项的数组
    var json = $('form').parseForm();
    json['fwxz'] = fwxzList;

    // 班组派工
    var bzpgList = []; // 存放选中项的数组
    $('input[name="bzpg"]').each(function () {
        if ($(this).is(":checked")) {
            var value = $(this).val(); // 获取当前复选框的值
            bzpgList.push(value); // 将选中项添加到数组中
        }
    });
    console.log(bzpgList); // 输出选中项的数组
    var json = $('form').parseForm();
    json['fwxz'] = fwxzList;
    json['bzpg'] = bzpgList;

    // 派工明细
    var pgDetial = [];
    $('input[name="pjname"]').each(function (i) {
        var pjname = $.trim($(this).val());
        if (pjname != '') {
            var map = {};
            map['pjname'] = pjname;
            console.log("类型：" + $(this).parent().next().children().val());
            map['pjtype'] = $(this).parent().next().children().val();
            map['count'] = $(this).parent().next().next().children().val();
            pgDetial.push(map);
        }
    });
    json['pgList'] = {'pgDetial': pgDetial, "pgRemark": $('#pgRemark').val()};
    json['postId'] = $('#psId').val();
    console.log(json); // 输出选中项的数组
    $.ajax({
        type: 'post',
        url: "createShPgd",
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        data: JSON.stringify(json),
        dataType: "json",
        success: function (data) {
            console.log(data);
            if (data.status) {
                $('#pgd').dialog('close');
                $('#query').click();
                $.messager.alert('操作提示', '派工成功！', 'info');
            }
            else {
                $.messager.alert('操作提示', data.msg, 'error');
            }
        }
    });
}

// 查看派工单明细
function getPgDetail(x, y) {
    if ($('#wxpgC').val() == '') {
        // 销毁变更
        $('#addBg').remove();
    }
    var d = {"psId": x, "status": y};
    $('#pgDetailShow').dialog({
        title: '派工单明细',
        width: 1000,
        height: 800,
        closed: false,
        cache: false,
        modal: true,
        onClose: function () {
            console.log("关闭窗口");
            $('#dd').dialog('close');
            // $('#query').click();
        },
        onOpen: function () {
            $.ajax({
                type: 'post',
                url: "queryPgDetail",
                contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
                data: JSON.stringify(d),
                dataType: "json",
                success: function (data) {
                    console.log(JSON.stringify(data));
                    console.log(data.psNo);
                    $('.pgInfo').empty();
                    $('#pgheadShow tbody').empty();
                    $('#pgmxShow tbody').empty();
                    $('#pgmxShow tfoot').empty();
                    $('#fwxzShow').empty();
                    $('#bzpgShow').empty();

                    if (data != undefined) {
                        $('#prtPgd').show();
                        $('#pgdId').val(data.id);
                        $('#pgr').html(data.createUser);
                        $('#sysDate').html(data.sysDate);
                        $('#fwbhShow').html(isNotEmpty(data.psNo));
                        $('#yhthShow').html(isNotEmpty(data.contractNo));
                        $('#khdzShow').html(isNotEmpty(data.address));
                        $('#pgheadShow tbody').append(
                            '<tr>'
                            + '<td style="text-align:center">' + data.gcys + '</td>'
                            + '<td style="text-align:center">' + data.ggxx + '</td>'
                            + '<td style="text-align:center">' + data.cxys + '</td>'
                            + '<td style="text-align:center">' + data.dlys + '</td>'
                            + '<td style="text-align:center">1</td>'
                        );

                        $('#fwxzShow').append(data.fwxz.replaceAll(',', '\t'));
                        $('#bzpgShow').append(data.bzpg.replaceAll(',', '\t'));
                        var pgList = JSON.parse(data.pgList);
                        var pgDetail = pgList.pgDetial;
                        var trStr;
                        for (var x = 0; x < pgDetail.length; x++) {
                            trStr += '<tr>'
                                + '<td style="text-align:center;width:8%">' + (x + 1) + '</td>'
                                + '<td style="width:40%">' + pgDetail[x].pjname + '</td>'
                                + '<td style="width:42%">' + pgDetail[x].pjtype + '</td>'
                                + '<td style="width:7%;text-align:center">' + pgDetail[x].count + '</td>'
                                + '</tr>';
                        }
                        $('#pgmxShow tbody').append(trStr);

                        var remark = pgList.pgRemark.replaceAll('\n', '<br>');
                        var bgList = data.bgList;
                        var str = '';
                        if (bgList != null) {
                            bgList = JSON.parse(bgList);
                            for (var i = 0; i < bgList.length; i++) {
                                str += '<br><br>========= 变更内容（V' + bgList[i].version + '）=========<br>'
                                    + bgList[i].remark.replaceAll('\n', '<br>')
                                    + '<br>【变更人：' + bgList[i].user + '  ' + bgList[i].date + '】';
                            }

                            remark += str;
                        }
                        // if (bgList)
                        // 派工明细表
                        // $('#pgmxShow tfoot').append('<td colspan="4"><textarea id="pgRemark" name="pgRemark" disabled="disabled" style="width:100%;height:150px;border:0;border-style: none;outline-color: invert;outline-style: none;outline-width: 0px;">'+remark+'</textarea></td></tr>');
                        $('#pgmxShow tfoot').append('<tr><td colspan="4">' + remark + '</td></tr>');
                    }
                }
            })
        }
    })
}

// 派工单变更
function pgdUpdate() {
    var remark = $.trim($('#bgDetail').val());
    if (remark.length == 0) {
        alert('变更内容不能为空！');
        return;
    }
    var json = {'id': $('#pgdId').val(), 'remark': remark};
// alert(JSON.stringify(json));
    $.ajax({
        type: 'post',
        url: "updatePgd",
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        data: JSON.stringify(json),
        dataType: "json",
        success: function (data) {
            console.log(data);
            if (data.status) {
                $('#pgDetailShow').dialog('close');
                $('#query').click();
                $('#bgdiv').hide();
                $('#addBg').show();
                $.messager.alert('操作提示', '派工单变更成功！', 'info');
            }
            else {
                $.messager.alert('操作提示', data.msg, 'error');
            }
        }
    });
}

/*
最外层弹层和内嵌弹窗参数都一样，但是有两点不一样

1、打开弹窗方法：

外层：$.modalDialog({...})

内层：$("#orderdata").dialog({...}) 。 orderdata在页面上创建

2、关闭弹窗方法

外层：

$.modalDialog.handler.dialog('destroy');

$.modalDialog.handler = undefined;

内层：

$('#orderdata').dialog('close'); 或者

$('#orderdata').dialog('destroy'); //只能使用一次，所以我使用了上面的方法
————————————————
版权声明：本文为CSDN博主「娄桥桥」的原创文章，遵循CC 4.0 BY-SA版权协议，转载请附上原文出处链接及本声明。
原文链接：https://blog.csdn.net/louqiaoqiao520/article/details/82858041*/
