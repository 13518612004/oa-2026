<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
  <%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">--%>
  <link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <style type="text/css">
    input:HOVER {
      cursor: pointer;
    }

    .even {
      background: #D5EBF9;
    }

    table tbody tr:HOVER {
      background: #FFFFEE;
    }

    input[type=text], input[type=button], select {
      border: none;
      border: 1px solid #95B8E7;
      height: 25px;
      border-radius: 5px
    }
    .conDetail {
      background: #E8E8E7;
      width: 1000px;
      height: 600px;
      overflow:auto;
      position:fixed;
      z-index: 1000;
      filter:alpha(Opacity=95);-moz-opacity:0.95;opacity: 0.95;
      display: none;
      border-radius: 10px;
      box-shadow: 5px 5px 5px #888888;
    }
    .detail {
      color: #9b59b6;
    }
   /* input {
      !*去除未选中状态边框*!
      border: 0;
      !*去除选中状态边框*!
      outline: none;
      !*透明背景*!
      background-color: rgba(0, 0, 0, 0);

    }*/
  </style>
  <script type="text/javascript">

    //冻结table的表头
    function fixupFirstRow(tab) {
      var div=tab.parentNode;

      if(div.className.toLowerCase()=="detail"){
        tab.rows[0].style.zIndex="1";
        tab.rows[0].style.position="relative";
        div.onscroll = function(){
          var tr = tab.rows[0];
          tr.style.top = this.scrollTop-(this.scrollTop==0?1:2);
          tr.style.left=-1;
        }
      }
    }
    //加载
    //by www.jbxue.com
    window.onload = function(){
      var tab=document.getElementById("dataGrid");
      if(tab){
        fixupFirstRow(tab);
      }
    };

    $(function () {
      $('#conDetail').css('left', (document.body.clientWidth-1000)/2 + 'px');
      $('#conDetail').css('top', (document.body.clientHeight-600)/2 + 'px');

      jeDate("#inDateBegin", {format: "YYYY-MM-DD"});
      jeDate("#inDateEnd", {format: "YYYY-MM-DD"});
      jeDate("#ywDateBegin", {format: "YYYY-MM-DD"});
      jeDate("#ywDateEnd", {format: "YYYY-MM-DD"});

      $("tbody tr:odd").addClass("even");
      onFocus("company");

      // 查询
      $("#query").click(function () {

        // input元素去空格
        $('input').each(function () {
          var val = $(this).val();
          $(this).val($.trim(val));
        });


        $("body").mLoading();
        $.ajax({
          type: 'POST',
          url: 'getListByParams',
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional: true, //传统的方式来序列化数据
          data: JSON.stringify($("#ysList").serializeObject()),
          success: function (br) {
            console.log(br);
            console.log(br.length);

            // 清除tbody中的数据
            if ($('#dataGrid tbody tr').length > 0) {
              $('#dataGrid tbody tr').remove();
            }

            if (br.length > 0) {
              var index;
              var dzTotal = 0;
              var wyTotal = 0;
              var wjTotal = 0;
              var kcTotal = 0;
              var yjTotal = 0;
              var tkTotal = 0;

              for (index in br) {

                // 到账金额（已入账）
                var dzMoney = (br[index].status == 3 ? 0 : br[index].money);
                // 未结算金额(已入账)
                var wjMoney = (br[index].status == 3 ? 0 : (br[index].money - br[index].kymoney - br[index].kcmoney - br[index].jsmoney - br[index].thmoney));

                dzTotal += dzMoney;
                wjTotal += wjMoney;
                wyTotal += formatFloat(br[index].kymoney);
                kcTotal += formatFloat(br[index].kcmoney);
                yjTotal += formatFloat(br[index].jsmoney);
                tkTotal += formatFloat(br[index].thmoney);

                let typeName;
                if (br[index].type === 1) {
                  typeName = "定金";
                }
                else if (br[index].type === 2) {
                  typeName = "尾款";
                }

                let kyMoneyStr='';
                if (br[index].kymoney > 0) {
                  kyMoneyStr += '<input type="text" style="width: 60px" id="kyMoney' +index+ '" name="kyMoney" data-money="'+br[index].kymoney+'">'
                    + '&nbsp;<input type="button" id="add'+index+'" name="add" onclick="tkMoney('+index+')" data-str="'+br[index].id+'" value="退款" class="rdd" title="只退回该笔金额">';
                }


                $('#dataGrid tbody').append(
                    '<tr style="text-align: center">'
                    + '<td>' + (Number(index) + 1) + '</td>'
                    + '<td>' + rzzt(br[index].status) + '</td>'
                    + '<td>' + ((br[index].isuse == 1) ? '<span style="color:red">未记账<span>' : '<span style="color:green">已记账<span>') + '</td>'
                    + '<td align="left">' + br[index].companyName + '</td>'
                    + '<td align="left">' + br[index].zzr + '</td>'
                    + '<td>' + br[index].indateStr + '</td>'
                    + '<td align="left"><span class="djsy" style="cursor:pointer" title="查看定金使用" ysid="'+br[index].id+'">' + br[index].bankName + '</span></td>'
                    + '<td align="center">' + typeName + '</td>'
                    + '<td align="right">' + formatMoney(dzMoney) + '</td>'
                    + '<td align="right">' + formatMoney(br[index].kymoney) + '</td>'
                    + '<td align="right">' + formatMoney(wjMoney) + '</td>'
                    + '<td align="right">' + formatMoney(br[index].kcmoney) + '</td>'
                    + '<td align="right">' + formatMoney(br[index].thmoney) + '</td>'
                    + '<td align="right">' + formatMoney(br[index].jsmoney) + '</td>'
                    + '<td align="center">' + kyMoneyStr + '</td>'
                    + '</tr>'
                );

                index++;
              }
              $("tbody tr:odd").addClass("even");
              // $("#total").html('共计' + br.length + '条');

              $('#dataGrid tbody').append(
                  '<tr style="text-align: center;font-weight: bold;">'
                  + '<td colspan="8">合计</td>'
                  + '<td align="right" style="color: green">' + formatMoney(dzTotal) + '</td>'
                  + '<td align="right" style="color: blue">' + formatMoney(wyTotal) + '</td>'
                  + '<td align="right" style="color: blue">' + formatMoney(wjTotal) + '</td>'
                  + '<td align="right" style="color: orange">' + formatMoney(kcTotal) + '</td>'
                  + '<td align="right" style="color: orange">' + formatMoney(tkTotal) + '</td>'
                  + '<td align="right" style="color: red">' + formatMoney(yjTotal) + '</td>' +
                  '<td></td>'
                  + '</tr>'
              );
            }
            else {
              $('#dataGrid tbody').append('<tr><td colspan="20" width="31px" style="color:red">查无资料！</td></tr>');
              // $("#total").html('共计0条');
            }
            $("body").mLoading("hide");
          },
          error: function (e) {
            alert(e);
            // $("#total").html('共计0条');
            alert('查询异常!');
            $("body").mLoading("hide");
          }
        });
      });

      //查看进度明细
      $("a.findJd").click(function () {
        var top = (screen.availHeight - 600) / 2;
        var left = (screen.availWidth - 1400) / 2;
        var contractId = $(this).attr("val");
        window.open("getProgress?contractId=" + contractId, "生产进度查询明细",
            "height=600,width=1400,top=" + top + ",left=" + left + ",toolbar=no,menubar=no,scrollbars=no, resizable=no,location=no, status=no");
      });

      // 查询定金对应合同的定金明细
      $('#dataGrid').on("click", ".djsy", function () {
        $('#jsList tbody tr').remove();
        $('#conDetail').slideDown(200);
        // $("body").mLoading();
        var ysId = $(this).attr('ysid');
        $.ajax({
          type: 'POST',
          url: 'queryHtDjDetail',
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional: true, //传统的方式来序列化数据
          data: JSON.stringify({'id': ysId}),
          success: function (br) {
            console.log(br);
            if (br.length > 0) {
              for(var i = 0; i < br.length; i++) {
                var detail = br[i];
                var rowspan = detail.data.length;
                var trStr = '<tr><td style="text-align: center" rowspan="'+rowspan+'">'+(i+1)+'</td>' +
                      '<td style="text-align: center" rowspan="'+rowspan+'">'+(detail.contractNo == null ? "未生成" : detail.contractNo)+'</td>'
                      + '<td style="text-align: right" rowspan="'+rowspan+'">'+ formatMoney(detail.dj)+'</td>';
                var data0 = detail.data[0];
                var detailClass = (ysId == data0.id) ? "" : "detail";
                trStr += '<td class="'+detailClass+'" style="text-align: right" >'+formatMoney(data0.syMoney)+'</td>'
                      + '<td class="'+detailClass+'" style="text-align: center" >'+data0.zzr+'</td>'
                      + '<td class="'+detailClass+'" style="text-align: center">'+data0.bankName+'</td>'
                      + '<td class="'+detailClass+'" style="text-align: center" >'+data0.indate+'</td>'
                      + '<td class="'+detailClass+'" style="text-align: left">'+data0.title+'</td>'
                      + '</tr>';
                $('#jsList tbody').append(trStr);

                // 显示一个合同多个定金
                var datas = detail.data;
                if (datas.length > 1) {
                  var childTr = "";
                  for(var i = 1; i < datas.length; i++) {
                    var data = datas[i];
                    var detailClass = (ysId == data.id) ? "" : "detail";
                    childTr +='<tr>'
                        + '<td class="'+detailClass+'" style="text-align: right">'+formatMoney(data.syMoney)+'</td>'
                        + '<td class="'+detailClass+'" style="text-align: center">'+data.zzr+'</td>'
                        + '<td class="'+detailClass+'" style="text-align: center">'+data.bankName+'</td>'
                        + '<td class="'+detailClass+'" style="text-align: center" >'+data.indate+'</td>'
                        + '<td class="'+detailClass+'" style="text-align: left">'+data.title+'</td>'
                        + '</tr>';
                  }
                  $('#jsList tbody').append(childTr);
                }
              }
            }
            else {
              $('#jsList tbody').append("<tr><td colspan='10' style='color: red'>查无资料！</td></tr>");
            }
            // $('#jsList tbody').append(
            //
            // );
            // $("body").mLoading("hide");
          }
        });
      });

      // $('[name=khMoney]').keyup(function () {
        $(document).on('keyup', '[name="kyMoney"]', function(){
        $(this).val($(this).val().replace(/[^\d]/g,''));
        let maxMoney = Number($(this).attr('data-money'));
        let cuMoney = $(this).val();
        if (cuMoney > maxMoney) {
          $(this).val(maxMoney);
        }
      });
    });

    // 入账状态
    function rzzt(status) {
      var result;
      switch (status) {
        case 1 :
          result = '<span style="color: red">未入账</span>';
          break;
        case 2 :
          result = '<span style="color: green">已入账</span>';
          break;
        case 3 :
          result = '<span style="color: red">不通过</span>';
          break;
        case 4 :
          result = '<span style="color: darkmagenta">系统退</span>';
          break;
        case 5 :
          result = '<span style="color: darkmagenta">手动退</span>';
          break;
      }

      return result;
    }

    function tkMoney(index) {

      if ($.trim($('#kyMoney'+index).val()) === '') {
        $('#kyMoney'+index).focus();
        alert("退款金额不能为空！");
        return false;
      }

      if (confirm('确定要退款吗？')) {
        var data = {
          "ysId" : $('#add'+index).attr('data-str').trim(),
          "tkMoney" : $('#kyMoney'+index).val().trim()
        };

        $.ajax({
          type: 'POST',
          url: 'createYsTk',
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          // traditional: true, //传统的方式来序列化数据
          data: JSON.stringify(data),
          success: function (br) {
            alert(br.msg);
            if (br.status) {
              $("#query").click();
            }
          },
          error: function (jqXHR, textStatus, errorThrown) {
            // 三个参数：jqXHR对象，错误类型文本，异常详情
            console.log("状态码：", jqXHR.status);
            console.log("textStatus：", textStatus); // timeout / error / parsererror / abort
            console.log("异常：", errorThrown);

            // 拿到后端返回的报错内容（后端返回html/错误报文）
            console.log("后端返回文本：", jqXHR.responseText);

            // 弹窗提示
            alert("请求失败：" + jqXHR.status + "，" + errorThrown);
          }
        });
      }

    }
  </script>
</head>
<body>
<form id="ysList">
  <div class="main">
    <c:import url='../main/top.jsp'/>
    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align: left;" class="grad">财务管理 > 预收列表</p>
    </div>
    <div id="message" class="msg">${message}</div>
    <div style="margin-top: 3px;">
      <c:import url="../main/left.jsp"/>
      <div>
        <table style="margin: 0 auto;">
          <thead>
          <tr>
            <td style="border: 1px;width: 200px">入账状态：
              <select id="status" name="status" class="text">
                <option value="">请选择</option>
                <option value="2">已入账</option>
                <option value="1">未入账</option>
                <option value="3">不通过 </option>
                <option value="4">系统退</option>
                <option value="5">手动退</option>
              </select>
            </td>
            <td style="border: 1px;width: 200px">记账状态：
              <select id="isuse" name="isuse" class="text">
                <option value="">请选择</option>
                <option value="2">已记账</option>
                <option value="1">未记账</option>
              </select>
            </td>
            <td style="border: 1px">预收账号：
              <select id="account" name="account" style="width: 150px">
                <option value="">请选择</option>
                <c:forEach items="${requestScope.banks}" var="bank">
                  <option value="${bank.account}">${bank.name}</option>
                </c:forEach>
              </select>
            </td>

            <td style="border: 1px">结算日期：
              <input class="text" type="text" id="ywDateBegin" name="ywDateBegin" style="width:70px;"
                     value="" readonly="readonly">~
              <input type="text" class="text" id="ywDateEnd" name="ywDateEnd" style="width:70px;" readonly="readonly">
            </td>
          </tr>
          <tr>
            <td style="border: 1px">经 销 商 ：
              <input class="text" type="text" id="companyName" name="companyName" style="text-align: left;width:100px;">
            </td>
            <td style="border: 1px">金额类型：
              <%--<select id="isKy" name="isKy" class="text">--%>
              <select id="isKy" name="isKy" class="text">
                <option value="">请选择</option>
                <option value="1">未用金额</option>
                <option value="2">未结金额</option>
                <option value="3">扣除金额</option>
                <option value="4">结算金额</option>
              </select>
            </td>
            <td style="border: 1px">到账日期：
              <input class="text" type="text" id="indateBegin" name="indateBegin" style="width:70px;"
                     value="${indateBegin}" readonly="readonly">~
              <input type="text" class="text" id="indateEnd" name="indateEnd" style="width:70px;" readonly="readonly">
            </td>
            <td colspan="2" style="border: 1px" align="center"><input type="button" id="query" name="query" value="查询">
            </td>
          </tr>
          </thead>
        </table>
      </div>
      <%--<div id="total" style="width: 70%;text-align: left;padding-left: 9%"></div>--%>
      <div class="detail">
        <table id="dataGrid" style="width: 96%;margin:auto;">
          <thead>
          <tr>
            <td class="vert" width="4%">序号</td>
            <td class="vert" width="4%">入账</td>
            <td class="vert" width="4%">记账</td>
            <td class="vert" width="10%">经销商</td>
            <td class="vert" width="8%">转账人</td>
            <td class="vert" width="6%">到账日期</td>
            <td class="vert" width="8%">预收账号</td>
            <td class="vert" width="6%">类型</td>
            <td class="vert" width="7%">到账金额</td>
            <td class="vert" width="7%">可用金额</td>
            <td class="vert" width="7%">未结金额</td>
            <td class="vert" width="7%">扣除金额</td>
            <td class="vert" width="7%">退款金额</td>
            <td class="vert" width="7%">结算金额</td>
            <td class="vert" width="10%">操作</td>
          </tr>
          </thead>
          <tbody></tbody>
        </table>
        <div style="margin-top: 40px;">&nbsp;</div>

        <!-- 标识只查询，不计算时间差 -->
        <input type="hidden" id="flag" name="flag" value="1">
      </div>
    </div>
  </div>

  <div id="conDetail" class="conDetail">
    <div style="width: 100%;text-align: center;height:30px;background-color: #E9E9E8">
      <%--<img id="close" onclick="$('#yssyDetail').slideUp(200)" title="关闭" style="float:right;background-color: #E9E9E8;width: 25px;height: 25px;cursor: pointer;"  src="/oa/img/close.png">--%>
    </div>
    <div style="width: 100%;height:90%;overflow: auto;margin-top: 10px">
      <table id="jsList" style="width:95%;margin:auto;">
        <thead>
        <tr class="vert">
          <td align="center" width="6%">序号</td>
          <td align="center" width="12%">合同号</td>
          <td align="center" width="10%">合同定金</td>
          <td align="center" width="10%">定金明细</td>
          <td align="center" width="10%">转账人</td>
          <td align="center" width="10%">账户</td>
          <td align="center" width="10%">到账日期</td>
          <td align="center" width="20%">预收主题</td>
        </tr>
        </thead>
        <tbody></tbody>
      </table>
      <div style="margin:auto;margin-top:10px">
        <input type="button" style="margin-left: 20px" id="cancel" value="关闭" onclick="$('#conDetail').slideUp(200)">
      </div>
    </div>
  </div>
</form>
</body>
</html>