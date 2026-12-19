

// 计算宽度百分比
function fixWidth(percent) {
  return (document.body.clientWidth - 400) * percent;
}

// 查看维修明细
function getDetail(x, y) {

  var d = {"ps":x, "status":y};

  $('#ps').val(x);
  $('#psId').val(x);

  $('#dd').dialog({
    title : '合同明细',
    width : 1000,
    height : 800,
    closed : false,
    cache : false,
    modal : true,
    onOpen : function() {
      $.ajax({
        type: 'post',
        url:"queryXLDetail",
        contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        data: JSON.stringify(d),
        dataType:"json",
        success:function(data){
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
              $('#xlTitle').append('<span style="color: orange;font-size: 16px">(单据待审)</span>');
            }else if (data.postSale.status == 2) {
              $('#xlTitle').append('<span style="color: red;font-size: 16px">(审核不过)</span>');
            } else if (data.postSale.status == 3) {
              $('#xlTitle').append('<span style="color: green;font-size: 16px">(修理完成)</span>');
            } else if (data.postSale.status == 4) {
              $('#xlTitle').append('<span style="color: green;font-size: 16px">(结算完成)</span>');
            } else if (data.postSale.status == 1 && data.postSale.updateStatus != 3) {
              $('#xlTitle').append('<span style="color: green;font-size: 16px">(审核通过)</span>');
            }

            if (data.postSale.updateStatus == 3) {
              $('#xlTitle').append('<span style="color: orange;font-size: 16px">(变更待审)</span>');
            }

            // 审批按钮状态
            if (data.xlS && ((data.postSale.status == 0) || (data.postSale.updateStatus == 3))) {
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
            }else if (htlx.search("X") != -1) {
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
                '<li>原合同号：' +  ((data.postSale.contractNo == '') ? '无' : data.postSale.contractNo) + '</li>'+
                '<li>销售人员：' + ((data.postSale.saleUser == null) ? '无' : data.postSale.saleUser) + '</li>' +
                '<li>交付日期：' + formatDate(data.postSale.ccrq) + '</li>' +
                '<li>客户地址：' + data.postSale.address + '</li>' +
                '</ul>'
                +
                '<ul class="ps-ul">' +
                '<li>原车状态：'+ lastStatus +'</li>' +
                '<li>原车出库：' + ((data.postSale.lastKuout == null) ? "无" : ((data.postSale.lastKuout == '') ? "无" : data.postSale.lastKuout)) + '</li>'+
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
            var head3Detail =  '<tr>' +
                '<td>序号</td>' +
                '<td>名称</td>' +
                '<td>规格</td>' +
                '<td>数量</td>' ;
            // 是否有权限
            if (data.xlM) {
              head3Detail += '<td>单价（元）</td>' +
                  '<td>总价（元）</td>' ;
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
              for (var i = 0; i < psList.length; i++){
                // 判断版本显示格式
                var version = ''; //(data.postSale.version > 1) ? ('(V'+data.postSale.version+')') : '';
                if (data.postSale.version > 1) {
                  if (psList[i].status == 1) {
                    $('#ver').css('color', 'black'); // 恢复原颜色
                    version = '(V'+data.postSale.version+')';
                  } else {
                    version = '(临V'+data.postSale.tempVer+')';
                    $('#ver').css('color', 'red');
                  }
                }
                $('#ver').html(version);

                var psListTD = '<tr>' +
                    '<td style="text-align: center">' + (i+1) + '</td>' +
                    '<td>' + psList[i].pjname + '</td>' +
                    '<td>' + psList[i].pjtype + '</td>' +
                    '<td style="text-align: right">' + psList[i].count + '</td>';
                // 是否有权限
                if (data.xlM) {
                  var total = psList[i].price*psList[i].count;
                  sumP += total;
                  psListTD += '<td style="text-align: right">' + psList[i].price + '</td>' +
                      '<td style="text-align: right">' + formatMoney(total) + '</td>';
                }
                psListTD += '<td style="text-align: center">' + ((psList[i].isXz == 1) ? '是' : '否') + '</td>' +'</tr>';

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
                  '<td colspan="10"><textarea class="ps-textarea" style="width: 100%;" readonly>'+bzList[0].remark+'</textarea></td>' +
                  '</tr>'
              );
            }

            // 合同总价
            $('#head3 tfoot').append(
                '<tr>' +
                '<td colspan="10" style="font-weight: bold">合同总价：'+formatMoney(sumP)+'元，大写：'+daxie(sumP)+'。</td>' +
                '</tr>');
            // 边框设置为黑色
            $("#head3 tr td").css({'border-color':'black'});

            // 合同总价
            $('#tprice').val('');
            $('#tprice').val((sumP > 0) ? 2 : 0); // 结算状态
            // console.log("合同总价："+data.postSale.tmoney);
            $('#tmoney').val(data.postSale.tmoney);

            // 人员信息
            $('#doInfo div').remove();
            var doInfo = "<div style='float: left;display: inline-block;width: 33%;'>制单人："+ formatUser(data.postSale.createUser)+"</div>"
                + "<div style='float: left;display: inline-block;width: 33%'><span id='wcdj'>完成登记："+formatUser(data.postSale.completeName)+"</span></div>"
                + "<div style='float: left;display: inline-block;width: 33%'>结算："+formatUser(data.postSale.checkName)+"</div>";
            $('#doInfo').append(doInfo);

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

            // 进度按钮显示
            $("#updateDegree").show();
            var statusData;
            var jswc = '[{"id":"4", "name":"结算完成"}]';
            $("#updateDegree").linkbutton({disabled: false});
            // 有修改权限&&审批通过&&无变更不过情况，显示修理完成
            if ((data.postSale.status == 1 && data.postSale.updateStatus <= 1 )){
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
              else if (data.xlU) {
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

            // 出门证按钮显示判断
            if (data.postSale.status == 4 || data.postSale.status == 5) {
              $('#cmz').show();
              $("#updateDegree").hide();
            }
            else {
              $('#cmz').hide()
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
    title : '修理审批',
    width : 380,
    height : 240,
    closed : false,
    cache : false,
    modal : true
  })
}
// 进度登记
function updateDegree() {

  $('#degreeDialog').dialog({
    title : '进度登记',
    width : 380,
    height : 220,
    closed : false,
    cache : false,
    modal : true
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
  var flag = 0;
  if ($("input[name='rspjg']:checked").val() === undefined) {
    $('#spjgL').css('background-color', 'red');
  }
  else {
    $('#spjgL').css('background-color', 'white');
    $('#spjg').val($("input[name='rspjg']:checked").val()); // 赋值
    flag++;
  }

  if ($.trim($('#tspyj').val()) == '') {
    $('#spyjL').css('background-color', 'red');
  }
  else {
    $('#spyjL').css('background-color', 'white');
    $('#spyj').val($.trim($('#tspyj').val()));
    flag++;
  }
  if (flag == 2) {
    commit2('mainForm', 'updateXlSp');
  }
}

function checkMoney(val) {
  var reg =/^((0{1}\.\d+)|([1-9]\d*\.{1}\d+)|([1-9]+\d*))$/g;
  // var reg =/^-[1-9]\d*\.\d*|-0\.\d*[1-9]\d*$/g;
  return  reg.test(val);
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
    obj.parent().next().children().val((pjPrice*pjCount).toFixed(2));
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
    obj.parent().next().next().children().val((pjPrice*pjCount).toFixed(2));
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
    tmoney+= (Number(dj) > 0) ? dj : 0;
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
    "ps":$('#ps').val(),
    "status" : status,
    "updateDate" : updateDate
  };
  console.log("进度数据："+JSON.stringify(d))
  var title = $('.ps-ul li').eq(0).html();
  $.ajax({
    type : 'post',
    url : 'updateStatus',
    contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    data : JSON.stringify(d),
    dataType : "json",
    success : function (result) {
      $('#showInfo').dialog({
        title : title,
        width : 380,
        height : 180,
        closed : false,
        cache : false,
        modal : true
      });

      $('#infoText').html(result.msg);
      $('#degreeDialog').dialog('close');
      $('#dd').dialog('close');
    },
    error : function (result) {
      if (result.status == 500) {
        $('#showInfo').dialog({
          title : title,
          width : 380,
          height : 180,
          closed : false,
          cache : false,
          modal : true
        });
        $('#infoText').html('系统异常，请联系系统管理员！');
      }
      console.log(result)
    }
  });

  // 关闭前，调用查询功能
  $('#degreeDialog').window({
    onBeforeClose:function () {
      $('#query').click();
    }
  });
}

