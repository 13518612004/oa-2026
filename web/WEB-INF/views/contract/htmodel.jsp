<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">

  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">

  <%--<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>

  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/ckeditor/ckeditor.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.easyui.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/easyui-lang-zh_CN.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.fileDownload.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/htModel.js'/>"></script>

  <style>

    /*垂直渐变 */
    .vert {
      background: -webkit-linear-gradient(#95D2FF, #ffffff);
      /* Safari 5.1 - 6.0 */
      background: -o-linear-gradient(#95D2FF, #ffffff);
      /* Opera 11.1 - 12.0 */
      background: -moz-linear-gradient(#95D2FF, #ffffff);
      /* Firefox 3.6 - 15 */
      background: linear-gradient(#95D2FF, #ffffff); /* 标准的语法（必须放在最后） */
      text-align: center;
      font-weight: bold;
    }

    #switchLogDiv {
      background: #E8E8E7;
      width: 800px;
      height: 200px;
      overflow:auto;
      margin-top: 20px;
      margin: auto;
      z-index: 10000;
      position:static;
      filter:alpha(Opacity=90);-moz-opacity:0.9;opacity: 0.9;
      display: none;
      border-radius: 10px;
      box-shadow: 5px 5px 5px #888888;
    }

    table thead tr td {
      font-size: .9rem;
      font-family: '微软雅黑';
      background-color: #C9E8FF;
      text-align: center;
      font-weight: bold;
    }
    table tbody tr td {
      font-size: .8rem;
    }

    .even {
      background: #D5EBF9;
    }

    #spDialog {
      width: 300px;
      height: 240px;
      position: absolute;
      z-index: 1000;
      top: 50%;
      left: 50%;
      border-radius: 5px;
      /*border: grey 1px solid;*/
      background-color: #E7EAED;
      margin: -120px 0 0 -150px;
      /*box-shadow: grey 0px 0px 30px 5px; // 边框内阴影*/
      box-shadow: 10px 10px 5px grey;
    }
  </style>

  <script type="text/javascript">
    $(function () {

      // 返利显示
      var flText;
      var grflText;

      if ($("#khfl").val() == '') {
        flText = "0.0";
      }
      else {
        flText = (Number($("#khfl").val()) / 10000).toFixed(3);
      }

      if ($("#grfl").val() == '') {
        grflText = "0.0";
      }
      else {
        grflText = (Number($("#grfl").val()) / 10000).toFixed(3);
      }
      $("#fl").html('结算版本:V'+flText+ ((grflText > 0) ? ('/'+grflText) : ''));
      // 返利显示 end

      $("#printHt").click(function () {
        $(".ht").printArea();
      });

      $('#printXxt').click(function () {
          var url = '/oa/task/downloadXxt';
          // $.fileDownload(url);
          $.fileDownload(url, {
              httpMethod : "POST",
              data : $('form').serialize(), //JSON.stringify({"contractIds" : $('#contractIds').val()}), // $('#pushList').serialize()
              prepareCallback : function (url) {
                  var xxtCount = parseInt($('#xxtCount').val());
                  $('#xxtCount').val(xxtCount+1);
                  $('#printXxt').val('打印信息贴('+$('#xxtCount').val()+')');
                  alert('已生成《车辆信息贴》数据，请及时打印！');
              },
              successCallback:function(url){ alert(111);

              },
              failCallback : function (html, url) {
                  alert('导出失败');
              }
          });
      });

      // 金额转大写
      $("[name='hj']").each(function () {

        // var dx = ($(this).val() == 0) ? '零元' : daxie($(this).val());

        if ($(this).val() == 0) {
          dx = '零元';
        }
        else if ($(this).val() < 0) {
          dx = '(减)' + daxie(Math.abs($(this).val()));
        }
        else {
          dx = daxie($(this).val());
        }

        $("#" + $(this).attr("val")).html("大写：" + dx);
      });

      // 成交价
      $("#cjj").text(daxie($("#cjj").text()));
      // 车款
      $("#ckj").text(daxie($("#ckj").text()));

      $.fn.autoHeight = function () {
        function autoHeight(elem) {
          elem.style.height = 'auto';
          elem.scrollTop = 0; //防抖动
          elem.style.height = elem.scrollHeight + 'px';
        }

        this.each(function () {
          autoHeight(this);
          // $(this).on('keyup', function () {
          $(this).keyup(function () {
            autoHeight(this);
          });
        });
      };
      $('textarea[autoHeight]').autoHeight();

      // 下装配计划
      $("#createZpplan").click(function () {

        if (confirm("你确定【下装配计划】么？")) {
          $.ajax({
            type: 'POST',
            url: 'createZpplan',
            contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional:true, //传统的方式来序列化数据
            data: JSON.stringify({"id":"${contract.contractId}"}),
            success: function(br) {
              console.log(br);
              console.log(br.status);
              if (br.status) {
                alert("下装配计划完成！");
                $("#createZpplan").hide();
              }
              else {
                alert("下装配计划失败，请联系管理员！");
              }
            }
          });
        }
      });

      // 查看调车记录
      $("#switchLog").click(function () {
        $("#switchLogDiv").slideUp(200);
        $.ajax({
          type: 'POST',
          url: 'getSwitchLog',
          contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional:true, //传统的方式来序列化数据
          data: JSON.stringify({"contractId":"${contract.contractId}"}),
          success: function(result) {
            if (result.length > 0) {
              $("#switchTable tbody tr").remove();
              var index;
              for (index in result) {
                $("#switchTable tbody").append(
                  '<tr>' +
                  '<td align="center">'+ (Number(index) + 1) +'</td>' +
                  '<td align="center">'+ result[index].oldAreaName +'</td>' +
                  '<td align="center">'+ result[index].newAreaName +'</td>' +
                  '<td align="center">'+ result[index].oldCompanyName +'</td>' +
                  '<td align="center">'+ result[index].newCompanyName +'</td>' +
                  '<td align="center">'+ formatMoney(result[index].oldDj) +'</td>' +
                  '<td align="center">'+ formatMoney(result[index].newDj) +'</td>' +
                  '<td align="center">'+ formatDate(result[index].spDate)+'</td>' +
                  '</tr>'
                );
              }

              // $("#switchTable tr:even").addClass("even");
              $("#switchTable tbody tr:odd td").css("background", '#D5EBF9');


              $("#switchLogDiv").slideDown(200);
            }
            else {
              $("#switchTable tbody tr").remove();
              $("#switchTable tbody").append('<tr><td colspan="10" style="color: red">系统中没有调车记录，请线下查询。</td></tr>' );
              $("#switchLogDiv").slideDown(200);
            }
          }
        });
      });

      // 关闭调车显示
      // $('body *').not("#switchLogDiv").click(function () {
      //   $("#switchLogDiv").hide();
      //   alert($(this).attr("id"));
      // });
      $(document).click(function (e) {
        e = window.event || e;
        var obj = e.srcElement || e.target;

        if(!$(obj).is("#switchLogDiv *")) {
          $("#switchLogDiv").hide();
        }
      });

      // 加载图片
      // getImageIds();

      // 显示公告信息颜色
      if ($('#ggstatus').val() == 0) {
        $('#ggxxTD').css('color', 'orange');
        $('#ggxxTD').attr('title', '公告待审');
      }
      else if ($('#ggstatus').val() == 2) {
        $('#ggxxTD').css('color', 'red');
        $('#ggxxTD').attr('title', '公告不过');
      }

      $('#htback').click(function () {
        $('#spDialog').show(200);
      });
    });

    // 打印变更
    function printBg(id) {
      $("#" + id).printArea();
    }

    // 退回审核
    function spCommit() {
      var data = {
        "ord" : "${contract.contractId}",
         "remark" : $('#tspyj').val()
      };

      $.ajax({
        type: 'POST',
        url: 'cjhtBack',
        contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        traditional:true, //传统的方式来序列化数据
        data: JSON.stringify(data),
        success: function(result) {

          if (result.status) {
            alert('合同退回成功！');
            $('#spDialog').hide();
            $('#htback').hide();
          }
        }
      });
    }

    // 结算状态改为‘待结算’
    function changeJs(con) {
      if(confirm('确定调整为【待结算】吗？')) {
        $.ajax({
          type: 'POST',
          url: 'updateJsStatus',
          contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional:true, //传统的方式来序列化数据
          data: JSON.stringify({"con":con}),
          success: function(result) {
            if (result === "1") {
              $('#fytk').hide(500);
              alert('调整成功！');
            }
            else {
              alert(result)
            }
          }
        });
      }
    }
  </script>
</head>
<form>

<div id="switchLogDiv">
  <div style="width: 100%;text-align: center;height:30px;background-color: #E9E9E8">
    <div style="font-size: 16px;font-weight: bold;width: 100%;margin-top: 10px">合同(${contract.contractNo})调车明细</div>
  </div>
  <div style="width: 100%;min-width:600px;height:120px;overflow: auto;margin-top: 10px">
    <table id="switchTable" style="width:100%;min-width:580px;margin:auto;">
      <thead>
      <tr>
        <td class="vert">序号</td>
        <td class="vert">原区域</td>
        <td class="vert">现区域</td>
        <td class="vert">原客户</td>
        <td class="vert">现客户</td>
        <td class="vert">原定金</td>
        <td class="vert">现定金</td>
        <td class="vert">调车日期</td>
      </tr>
      </thead>
      <tbody></tbody>
    </table>
  </div>
</div>

<c:choose>
  <c:when test="${not empty contract}">
    <div class="ht" id="mainHt" style="width:21cm;margin:0 auto;overflow:auto;padding-left: 1px; padding-right: 10px; overflow: hidden">

      <style type="text/css">
        table {
          margin: .3125rem; /* 外边距50px */
          border-collapse: collapse; /* 合并为单一的边框线 */
        }

        table tr {
          height: .94rem;
        }

        table tr td {
          /*    border: 1px solid #C0CCDD; */
          vertical-align: middle;
          padding: 1px;
          border: .0625rem solid #000;
          background: #FFF;
          font-family: '宋体';
          font-size: .9rem
        }

        .fb {
          font-family: "宋体";
          font-weight: bold;
          font-size: 0.9rem;
        }
        .fb2 {
           font-family: "宋体";
           font-weight: bold;
           font-size: .8rem;
         }

        .bt {
          font-family: "宋体";
          font-weight: bold;
          font-size: 2rem
        }

        .fs {
          font-family: "宋体";
          font-weight: normal;
          font-size: 1rem
        }

        input {
          border: none;
          cursor: pointer;
          border: #95D2FF 1px solid;
          border-radius: 5px;
          padding: 5px;
        }
      </style>

      <%--用于加载图片--%>
      <input type="hidden" id="funId" value="${contract.contractId}">

      <div style="width:100%;margin-top: 15px" class="fs">
        <div style="width:100%;text-align:center;" class="bt">首达汽车定车合同</div>
        <c:if test="${contract.status eq 0 or contract.tcStatus eq 2}">
          <div style="width:100%;text-align:center;color: red;">合同正在审批中请勿结算！！！
            <c:if test="${not empty contract.spName}">
              <br><span style="color: #0f74a8">审批人：<span style="font-weight: bold">${contract.spName}</span></span>
            </c:if>
          </div>
        </c:if>
        <div style="float:left;margin-left:5px;">序列号:${contract.serNum}</div>
        <div style="float:right;margin-right:5px">生产号:${contract.prodNo}</div>
      </div>
      <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
        <tr>
          <td width="24%" style="padding:5px;">合同号:${contract.contractNo}
            <span style="color:#ED1BAA;font-weight:bold;">(v${contract.version})</span></td>
          <td style="padding:5px" width="20%">区域:${contract.areaName}</td>
          <td style="padding:5px" width="26%">销售人员:${contract.salesUser}</td>
          <td style="padding:5px" width="30%">新旧车:
            <c:if test="${contract.trans eq 0}">新车</c:if>
            <c:if test="${contract.trans eq 1}">置换
              <c:if test="${contract.xsh eq 0}"><span style="color:#ED1BAA;font-weight:bold">(新车公告)</span></c:if>
              <c:if test="${contract.xsh eq 1}"><span style="color:#ED1BAA;font-weight:bold">(原车手续)</span></c:if>
            </c:if>
          </td>
        </tr>
        <tr>
          <td style="padding:5px">销售方式:
            <c:if test="${contract.salesType eq 0}">零售</c:if>
            <c:if test="${contract.salesType eq 1}"><span style="color:red;font-weight:bold;">团购</span></c:if>
            <c:if test="${contract.salesType eq 2}">转介绍</c:if>
            <span style="margin-left:0px;color:#ED1BAA"><c:if test="${contract.salesStatus eq 1}">样车</c:if></span>
            <c:if test="${contract.tcStatus eq 1}"><span style="color: #3686CA">(调车)</span></c:if>
          </td>
          <td style="padding:5px">合同日期:<fmt:formatDate value="${contract.htrq}" pattern="yyyy-MM-dd"/></td>
          <td style="padding:5px">预提日期:<fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/></td>
          <td style="padding:5px">区域标准:<c:out value="${contract.qybz}" default="查无数据"/></td>
        </tr>

        <!-- 有价价格查看 -->
        <c:choose>
          <c:when test="${hasRole}">
            <tr>
              <td style="padding:5px" colspan="2">客户(汽贸):${contract.companyName}</td>
              <td style="padding:5px">联系人:${contract.lxrxx}</td>
              <td style="padding:5px">个人:${contract.khmc}-${contract.khdh}</td>
            </tr>
          </c:when>
          <c:otherwise>
            <tr>
              <td style="padding:5px" colspan="4">客户(汽贸):${fn:substring(contract.companyName, 0, 5)}</td>
            </tr>
          </c:otherwise>
        </c:choose>
      </table>
      <div style="width:100%;margin-top:5px" class="fb">一、订购标的数量及价格：</div>
      <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
        <tr>
          <td style="padding:5px" align="center" class="fb">牵引车</td>
          <td style="padding:5px" align="center" class="fb">挂车样式</td>
          <td style="padding:5px" align="center" class="fb">规格型号</td>
          <%--判断骨架车--%>
          <c:if test="${contract.gcys eq 4 or contract.gcys eq 9}">
            <td style="padding:5px" align="center" class="fb">轴数</td>
          </c:if>
          <td style="padding:5px" colspan="2" align="center" class="fb">颜色(车厢/大梁)</td>
          <td style="padding:5px" align="center" class="fb">数量</td>
          <c:if test="${hasRole}">
            <td style="padding:5px" align="center" class="fb">单 价(元)</td>
          </c:if>
          <td style="padding:5px" align="center" class="fb">活式运输</td>
        </tr>
        <tr>
          <td style="padding:5px" align="center">
              ${contract.qyc}
            <c:if test="${contract.qydl eq 1}">(油)</c:if>
            <c:if test="${contract.qydl eq 2}">(LNG)</c:if>
            <c:if test="${contract.qydl eq 3}">(CNG)</c:if>
            <c:if test="${contract.qydl eq 4}">(电)</c:if>
            <c:if test="${contract.qydl eq 5}">(甲醇)</c:if>
            <c:if test="${contract.qydl eq 6}">(氢)</c:if>
          </td>
          <td style="padding:5px" align="center">${contract.n1}
<%--            <c:if test="${not empty contract.pack}"><br>${contract.pack}</c:if>--%>
            <br>
            <c:out value="${contract.pack}" default="定制版"/>
          </td>
          <td style="padding:5px" align="center">${contract.ggxx}</td>
          <c:if test="${contract.gcys eq 4 or contract.gcys eq 9}">
            <td style="padding:5px" align="center">${contract.n32}</td>
          </c:if>
          <td style="padding:5px" align="center">${contract.n2}<c:if test="${empty contract.n2}">无</c:if></td>
          <td style="padding:5px" align="center">${contract.n29}</td>
          <td style="padding:5px;font-weight: bold" class="red" align="center">${contract.batchCount}</td>
          <c:if test="${hasRole}">
            <td style="padding:5px" align="center">
              <%--<fmt:formatNumber value="${contract.price}" pattern="＄ #,#00.00" /></td>--%>
              <fmt:formatNumber value="${contract.price}" pattern="￥#,#00.00" /></td>
          </c:if>
          <td style="padding:5px" align="center">
            <c:if test="${contract.sfhy eq 0}">是</c:if>
            <c:if test="${contract.sfhy eq 1}">否</c:if>
          </td>
        </tr>
      </table>
      <div class="fb" style="margin-top:5px">二、上述车辆买受人选装以下配置（单位为mm）：</div>

      <c:choose>
        <%--骨架车合同--%>
        <c:when test="${contract.gcys eq 4 or contract.gcys eq 9 or contract.gcys eq 578 or contract.gcys eq 612}">
          <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
            <!-- L1 -->
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">1</td>
              <td style="padding:5px" width="10%" align="center" class="fb">合格证<br>型号</td>
              <td id="ggxxTD" style="padding:5px" colspan="3" width="35%">
                <input type="hidden" id="ggstatus" value="${ggxx.status}">
                <span>公告型号: ${ggxx.ggxh}</span>
                <span>轴距: ${ggxx.zj}</span><br>
                <span>后悬: ${ggxx.hx}</span>
                <span>外形尺寸: ${ggxx.wxcc}</span>
                <span>整备质量: ${ggxx.zbzl}</span>
                <c:if test="${not empty ggxx.vin}">
                  <br><span>车架号:${ggxx.vin}</span>
                </c:if>
                <c:if test="${not empty ggxx.ggbz}">
                  <br><span>公告备注:${ggxx.ggbz}</span>
                </c:if>
              </td>

              <td style="padding:5px" width="3%" align="center" class="fb">11</td>
              <td style="padding:5px" width="17%" align="center" class="fb">锁具数量</td>
              <td style="padding:5px" colspan="3" width="32%" align="center"><c:out value="${contract.n34}" default="无"/></td>
            </tr>

            <!-- L2 -->
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">2</td>
              <!-- 新车手续 -->
              <td style="padding:5px" width="10%" align="center" class="fb">牵引销</td>
              <td style="padding:5px" width="13%" align="center">${contract.n3}</td>
              <td style="padding:5px" width="10%" align="center" class="fb">危险品</td>
              <td style="padding:5px" width="14%" align="center">
                <c:if test="${contract.wxp eq 1}">是</c:if>
                <c:if test="${contract.wxp eq 2}">否</c:if>
              </td>

              <td style="padding:5px" align="center" class="fb">12</td>
              <td style="padding:5px" align="center" class="fb">后卸货平台</td>
              <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.n13}" default="无"/></td>
            </tr>
            <tr>
              <!-- 新车手续 -->
              <td style="padding:5px" width="3%" align="center" class="fb">3</td>
              <td style="padding:5px" align="center" class="fb">离地高</td>
              <td style="padding:5px" align="center">${contract.ldgd}</td>
              <td style="padding:5px" align="center" class="fb">前直距</td>
              <td style="padding:5px" align="center">${contract.qzj}</td>

              <td style="padding:5px" align="center" class="fb">13</td>
              <td style="padding:5px" align="center" class="fb">悬挂</td>
              <td style="padding:5px" colspan="3" align="center">
                <c:out value="${contract.n36}" default="无"/>
              </td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">4</td>
              <td style="padding:5px" align="center" class="fb">中心距</td>
              <td style="padding:5px" align="center">${contract.zxj}</td>
              <td style="padding:5px" align="center" class="fb">后直距</td>
              <td style="padding:5px" align="center">${contract.hzj}</td>

              <td style="padding:5px" align="center" class="fb">14</td>
              <td style="padding:5px" align="center" class="fb">备胎支架</td>
              <td style="padding:5px" align="center">${contract.n16} </td>
              <td style="padding:5px" align="center" class="fb">升降器数</td>
              <td style="padding:5px" align="center">${contract.n28}</td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">5</td>
              <td style="padding:5px" align="center" class="fb">车架</td>
              <td style="padding:5px" colspan="3" align="center">
                  ${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}
              </td>
              <td style="padding:5px" align="center" class="fb">15</td>
              <td style="padding:5px" align="center" class="fb">轮圈</td>
              <td style="padding:5px" align="center" colspan="3">${contract.n21}
                <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if></td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">6</td>
              <td style="padding:5px" align="center" class="fb">板簧</td>
              <td style="padding:5px" align="center">${contract.n7}
                <c:if test="${contract.trans eq 1}">
                  <c:choose>
                    <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                    <c:when test="${contract.bhxz eq 1}">(厂配)</c:when>
                  </c:choose>
                </c:if>
              </td>
              <td style="padding:5px" align="center" class="fb">漆面</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n48}" default="喷漆"/></td>

              <td style="padding:5px" align="center" class="fb">16</td>
              <td style="padding:5px" align="center" class="fb">轮胎</td>
              <td style="padding:5px" align="center" colspan="3">${contract.n22}
                <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if></td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">7</td>
              <td style="padding:5px" align="center" class="fb">挡泥板</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n33}</td>

              <td style="padding:5px" align="center" class="fb">17</td>
              <td style="padding:5px" align="center" class="fb">ABS</td>
              <td style="padding:5px" align="center" colspan="3">${contract.n17}</td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">8</td>
              <td style="padding:5px" align="center" class="fb">继动阀</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n18}</td>

              <td style="padding:5px" align="center" class="fb">18</td>
              <td style="padding:5px" align="center" class="fb">车轴</td>
              <td style="padding:5px" align="center" colspan="3">${contract.n23}
                <%--<c:choose>--%>
                  <%--<c:when test="${fn:length(contract.n23) gt 20}">--%>
                    <%--${fn:substring(contract.n23, 0, 16)}<br>--%>
                    <%--${fn:substring(contract.n23, 16, fn:length(contract.n23))}--%>
                  <%--</c:when>--%>
                  <%--<c:otherwise>${contract.n23}</c:otherwise>--%>
                <%--</c:choose>--%>
              </td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">9</td>
              <td style="padding:5px" align="center" class="fb">支腿</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n19}</td>

              <td style="padding:5px" align="center" class="fb">19</td>
              <td style="padding:5px" align="center" class="fb">货箱类型</td>
              <td style="padding:5px" align="center" colspan="3">${contract.n37}</td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">10</td>
              <td style="padding:5px" align="center" class="fb">工具箱</td>
              <td style="padding:5px" colspan="3" align="center">
                <p style="margin-left: 15px;text-align: left"><span>左：${contract.n14}</span><br>
                  <span>右：${contract.n15}</span>
                </p>
              </td>
              <td style="padding:5px" align="center" class="fb">20</td>
              <td style="padding:5px" align="center" class="fb">青藏线</td>
              <td style="padding:5px" align="center" colspan="3">
                <c:if test="${contract.qzx eq 0}">是</c:if>
                <c:if test="${contract.qzx eq 1}">否</c:if>
              </td>
            </tr>
          </table>
        </c:when>

<%--侧翻车合同--%>
        <c:when test="${(contract.gcys eq 8 or contract.gcys eq 365 or contract.gcys eq 671 or contract.gcys eq 672) and contract.trans eq 0}">
          <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
            <!-- L1 -->
            <tr>
              <td style="padding:5px" rowspan="2" width="3%" align="center" class="fb">1</td>
              <td style="padding:5px" rowspan="2" width="12%" align="center" class="fb">合格证<br>型号</td>
              <td id="" style="padding:5px" rowspan="2" colspan="3" width="33%">
                <input type="hidden" id="ggstatus" value="${ggxx.status}">
                <span>公告型号: ${ggxx.ggxh}</span>
                <span>轴距: ${ggxx.zj}</span><br>
                <span>后悬: ${ggxx.hx}</span>
                <span>外形尺寸: ${ggxx.wxcc}</span>
                <span>整备质量: ${ggxx.zbzl}</span>
                <c:if test="${not empty ggxx.vin}">
                  <br><span>车架号:${ggxx.vin}</span>
                </c:if>
                <c:if test="${not empty ggxx.ggbz}">
                  <br><span>公告备注:${ggxx.ggbz}</span>
                </c:if>
              </td>

              <td style="padding:5px" width="3%" align="center" class="fb">13</td>
              <td style="padding:5px" width="12%" align="center" class="fb">爬梯</td>
              <td style="padding:5px" width="12%" align="center"><c:out value="${contract.n27}" default="无"/></td>
              <td style="padding:5px" width="12%" align="center" class="fb">小框</td>
              <td style="padding:5px" width="10%" align="center"><c:out value="${contract.n24}" default="无"/></td>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">14</td>
              <td style="padding:5px" width="12%" align="center" class="fb">紧绳器</td>
              <td style="padding:5px" width="37%" colspan="3" align="center"><c:out value="${contract.jsq}" default="无"/></td>
            </tr>

            <!-- L2 -->
            <tr>
              <td style="padding:5px" rowspan="3" width="3%" align="center" class="fb">2</td>
              <!-- 新车手续 -->
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" width="10%" align="center" class="fb">牵引销</td>
                  <td style="padding:5px" colspan="3" width="13%" align="center">${contract.n3}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" width="10%" align="center" class="fb">牵引销</td>
                  <td style="padding:5px" width="10%" align="center">${contract.n3}</td>
                  <td style="padding:5px" width="10%" align="center" class="fb">离地高</td>
                  <td style="padding:5px" width="13%" align="center">${contract.ldgd}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">15</td>
              <td style="padding:5px" align="center" class="fb">ABS</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n17}" default="无"/></td>
              <td style="padding:5px" align="center" class="fb">继动阀</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n18}" default="无"/></td>
            </tr>
            <tr>
              <!-- 新车手续 -->
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" align="center" class="fb">离地高</td>
                  <td style="padding:5px" align="center">${contract.ldgd}</td>
                  <td style="padding:5px" align="center" class="fb">前直距</td>
                  <td style="padding:5px" align="center">${contract.qzj}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" align="center" class="fb">前置距</td>
                  <td style="padding:5px" align="center">${contract.qzj}</td>
                  <td style="padding:5px" align="center" class="fb">后直距</td>
                  <td style="padding:5px" align="center">${contract.hzj}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">16</td>
              <td style="padding:5px" align="center" class="fb">备胎支架</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n16}" default="无"/>
              <td style="padding:5px" align="center" class="fb">升降器</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n28}" default="无"/></td>
            </tr>
            <tr>
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" align="center" class="fb">中心距</td>
                  <td style="padding:5px" align="center">${contract.zxj}</td>
                  <td style="padding:5px" align="center" class="fb">后直距</td>
                  <td style="padding:5px" align="center">${contract.hzj}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" align="center" class="fb">中心距</td>
                  <td style="padding:5px" align="center">${contract.zxj}</td>
                  <td style="padding:5px" align="center" class="fb">空载黄油<br>嘴离地高</td>
                  <td style="padding:5px" align="center">${contract.hyz}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">17</td>
              <td style="padding:5px" align="center" class="fb">工具箱</td>
              <td style="padding:5px" colspan="3" align="center">
                <div style="text-align: left;float:right;width: 85%">
                  左:${contract.n14}<br>
                  右:${contract.n15}
                </div>
              </td>
            </tr>

            <!-- L3 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">3</td>
              <!-- 新车手续 -->
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" align="center" class="fb">车架</td>
                  <td style="padding:5px" colspan="3"
                      align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" align="center" class="fb">前悬</td>
                  <td style="padding:5px" align="center">${contract.qx}</td>
                  <td style="padding:5px" align="center" class="fb">轴距</td>
                  <td style="padding:5px" align="center">${contract.zj}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">18</td>
              <td style="padding:5px" align="center" class="fb">前支腿</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n19}" default="无"/></td>
              <td style="padding:5px" align="center" class="fb">水包空</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n20}" default="无"/></td>
            </tr>

            <!-- L4 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">4</td>
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" align="center" class="fb">横梁（含翻转梁）</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n8}（${contract.gclbz}）</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" align="center" class="fb">车架</td>
                  <td style="padding:5px" colspan="3"
                      align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" width="3%" align="center" class="fb">19</td>
              <td style="padding:5px" width="10%" align="center" class="fb">龙门架</td>
              <td style="padding:5px" width="14%" colspan="3" align="center"><c:out value="${contract.n56}" default="无"/></td>
            </tr>

            <!-- L5 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">5</td>
              <!-- 新车手续 -->
              <td style="padding:5px" align="center" class="fb">翻转方向</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n55}</td>
              <td style="padding:5px" align="center" class="fb">20</td>
              <td style="padding:5px" align="center" class="fb">板簧</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n7}</td>
            </tr>

            <!-- L6 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">6</td>
              <!-- 新车手续 -->
              <td style="padding:5px" align="center" class="fb">油缸规格</td>
              <td style="padding:5px" colspan="3" align="center">${contract.yggg}</td>

              <td style="padding:5px" align="center" class="fb">21</td>
              <td style="padding:5px" align="center" class="fb">车轴</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n23}</td>
            </tr>

            <!-- L7 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">7</td>
              <td style="padding:5px" align="center" class="fb">边梁</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n9}</td>

              <td style="padding:5px" align="center" class="fb">22</td>
              <td style="padding:5px" align="center" class="fb">轮胎</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n22}
                <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}条)</c:if>
              </td>
            </tr>

            <!-- L8 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">8</td>
              <td style="padding:5px" align="center" class="fb">防水槽</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n26}</td>

              <td style="padding:5px" align="center" class="fb">23</td>
              <td style="padding:5px" align="center" class="fb">轮圈</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n21}
                <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
              </td>
            </tr>

            <!-- L9 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">9</td>
              <td style="padding:5px" align="center" class="fb">车厢尺寸</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>

              <td style="padding:5px" align="center" class="fb">24</td>
              <td style="padding:5px" align="center" class="fb">液压油</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n57}" default="无数据"/></td>
              <td style="padding:5px" align="center" class="fb">车头件</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n58}" default="无数据"/></td>
            </tr>

            <!-- L10 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">10</td>
              <td style="padding:5px" align="center" class="fb">车厢底板</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n11}
                <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
              </td>

              <td style="padding:5px" align="center" class="fb">25</td>
              <td style="padding:5px" align="center" class="fb">漆面</td>
              <td style="padding:5px" align="center" colspan="3"><c:out value="${contract.n48}" default="喷漆"/></td>
            </tr>

            <!-- L11 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">11</td>
              <td style="padding:5px" align="center" class="fb">侧栏板</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n12}</td>

              <td style="padding:5px" align="center" class="fb">26</td>
              <td style="padding:5px" align="center" class="fb">青藏线</td>
              <td style="padding:5px" align="center" colspan="3">
                <c:if test="${contract.qzx eq 0}">是</c:if>
                <c:if test="${contract.qzx eq 1}">否</c:if></td>
            </tr>

            <!-- L12 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">12</td>
              <td style="padding:5px" align="center" class="fb">后门样式</td>
              <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.n13}" default="无"/></td>

              <td style="padding:5px" align="center" class="fb">27</td>
              <td style="padding:5px" align="center" class="fb">装货类型</td>
              <td style="padding:5px" align="center">${contract.zhlx}</td>
              <td style="padding:5px" align="center" class="fb">装货吨位</td>
              <td style="padding:5px" align="center">${contract.zhdw}</td>
            </tr>
          </table>
        </c:when>

<%--低平板合同--%>
        <c:when test="${(contract.gcys eq 243 or contract.gcys eq 608 or contract.gcys eq 609 or contract.gcys eq 611) and contract.trans eq 0}">
          <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
            <!-- L1 -->
            <tr>
              <td style="padding:5px" rowspan="2" width="3%" align="center" class="fb">1</td>
              <td style="padding:5px" rowspan="2" width="12%" align="center" class="fb">合格证<br>型号</td>
              <td style="padding:5px" rowspan="2" colspan="3" width="33%">
                <input type="hidden" id="ggstatus" value="${ggxx.status}">
                <span>公告型号: ${ggxx.ggxh}</span>
                <span>轴距: ${ggxx.zj}</span><br>
                <span>后悬: ${ggxx.hx}</span>
                <span>外形尺寸: ${ggxx.wxcc}</span>
                <span>整备质量: ${ggxx.zbzl}</span>
                <c:if test="${not empty ggxx.vin}">
                  <br><span>车架号:${ggxx.vin}</span>
                </c:if>
                <c:if test="${not empty ggxx.ggbz}">
                  <br><span>公告备注:${ggxx.ggbz}</span>
                </c:if>
              </td>

              <td style="padding:5px" width="3%" align="center" class="fb">11</td>
              <td style="padding:5px" width="12%" align="center" class="fb">紧绳器</td>
              <td style="padding:5px" width="12%" colspan="3" align="center"><c:out value="${contract.jsq}" default="无"/></td>
              <%--<td style="padding:5px" width="12%" align="center" class="fb">小框</td>--%>
              <%--<td style="padding:5px" width="10%" align="center"><c:out value="${contract.n24}" default="无"/></td>--%>
            </tr>
            <tr>
              <td style="padding:5px" width="3%" align="center" class="fb">12</td>
              <td style="padding:5px" align="center" class="fb">ABS</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n17}" default="无"/></td>
              <td style="padding:5px" width="12%" align="center" class="fb">继动阀</td>
              <td style="padding:5px" width="10%" align="center"><c:out value="${contract.n18}" default="无"/></td>
            </tr>

            <!-- L2 -->
            <tr>
              <td style="padding:5px" rowspan="3" width="3%" align="center" class="fb">2</td>
              <!-- 新车手续 -->
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" width="10%" align="center" class="fb">牵引销</td>
                  <td style="padding:5px" width="13%" align="center">${contract.n3}</td>
                  <td style="padding:5px;font-size: 14px" width="10%" align="center" class="fb" >双销设计</td>
                  <td style="padding:5px" width="13%" align="center">${contract.n49}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" width="10%" align="center" class="fb">牵引销</td>
                  <td style="padding:5px" width="10%" align="center">${contract.n3}</td>
                  <td style="padding:5px" width="10%" align="center" class="fb">离地高</td>
                  <td style="padding:5px" width="13%" align="center">${contract.ldgd}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">13</td>
              <td style="padding:5px" align="center" class="fb">备胎支架</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n16}" default="无"/>
              <td style="padding:5px" align="center" class="fb">升降器</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n28}" default="无"/></td>
            </tr>
            <tr>
              <!-- 新车手续 -->
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" align="center" class="fb">离地高</td>
                  <td style="padding:5px" align="center">${contract.ldgd}</td>
                  <td style="padding:5px" align="center" class="fb">前直距</td>
                  <td style="padding:5px" align="center">${contract.qzj}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" align="center" class="fb">前置距</td>
                  <td style="padding:5px" align="center">${contract.qzj}</td>
                  <td style="padding:5px" align="center" class="fb">后直距</td>
                  <td style="padding:5px" align="center">${contract.hzj}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">14</td>
              <td style="padding:5px" align="center" class="fb">工具箱</td>
              <td style="padding:5px" colspan="3" align="center">
                <div style="text-align: left;float:right;width: 85%">
                  左:${contract.n14}<br>
                  右:${contract.n15}
                </div>
              </td>
            </tr>
            <tr>
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" align="center" class="fb">中心距</td>
                  <td style="padding:5px" align="center">${contract.zxj}</td>
                  <td style="padding:5px" align="center" class="fb">后直距</td>
                  <td style="padding:5px" align="center">${contract.hzj}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" align="center" class="fb">中心距</td>
                  <td style="padding:5px" align="center">${contract.zxj}</td>
                  <td style="padding:5px" align="center" class="fb">空载黄油<br>嘴离地高</td>
                  <td style="padding:5px" align="center">${contract.hyz}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">15</td>
              <td style="padding:5px" align="center" class="fb">前支腿</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n19}" default="无"/></td>
              <td style="padding:5px" align="center" class="fb">水包空</td>
              <td style="padding:5px" align="center"><c:out value="${contract.n20}" default="无"/></td>
            </tr>

            <!-- L3 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">3</td>
              <!-- 新车手续 -->
              <c:choose>
                <c:when test="${contract.trans eq 0}">
                  <td style="padding:5px" align="center" class="fb">车架</td>
                  <td style="padding:5px" colspan="3"
                      align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                </c:when>
                <c:otherwise>
                  <td style="padding:5px" align="center" class="fb">前悬</td>
                  <td style="padding:5px" align="center">${contract.qx}</td>
                  <td style="padding:5px" align="center" class="fb">轴距</td>
                  <td style="padding:5px" align="center">${contract.zj}</td>
                </c:otherwise>
              </c:choose>

              <td style="padding:5px" align="center" class="fb">16</td>
              <td style="padding:5px" align="center" class="fb">板簧</td>
              <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.n7}" default="无"/>（${contract.n53}）</td>
            </tr>

            <!-- L4 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">4</td>
              <td style="padding:5px" align="center" class="fb">前挡样式</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n50}</td>

              <td style="padding:5px" width="3%" align="center" class="fb">17</td>
              <td style="padding:5px" align="center" class="fb">车轴</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n23}</td>
            </tr>

            <!-- L5 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">5</td>
              <!-- 新车手续 -->
              <td style="padding:5px" align="center" class="fb">前平台宽</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n51}</td>

              <td style="padding:5px" align="center" class="fb">18</td>
              <td style="padding:5px" align="center" class="fb">轮胎</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n22}
                <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}条)</c:if>
              </td>
            </tr>

            <!-- L6 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">6</td>
              <!-- 新车手续 -->
              <td style="padding:5px" align="center" class="fb">平台拓展</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n52}</td>

              <td style="padding:5px" align="center" class="fb">19</td>
              <td style="padding:5px" align="center" class="fb">轮圈</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n21}
                <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
              </td>
            </tr>

            <!-- L7 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">7</td>
              <td style="padding:5px" align="center" class="fb">横梁</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n8}（${contract.gclbz}）</td>

              <td style="padding:5px" align="center" class="fb">20</td>
              <td style="padding:5px" align="center" class="fb">上挖机</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n54}</td>
            </tr>

            <!-- L8 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">8</td>
              <td style="padding:5px" align="center" class="fb">边梁</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n9}</td>

              <td style="padding:5px" align="center" class="fb">21</td>
              <td style="padding:5px" align="center" class="fb">漆面</td>
              <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.n48}" default="喷漆"/></td>

            </tr>

            <!-- L9 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">9</td>
              <td style="padding:5px" align="center" class="fb">车厢尺寸</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n25}</td>

              <td style="padding:5px" align="center" class="fb">22</td>
              <td style="padding:5px" align="center" class="fb">青藏线</td>
              <td style="padding:5px" align="center" colspan="3">
                <c:if test="${contract.qzx eq 0}">是</c:if>
                <c:if test="${contract.qzx eq 1}">否</c:if>
              </td>
            </tr>

            <!-- L10 -->
            <tr>
              <td style="padding:5px" align="center" class="fb">10</td>
              <td style="padding:5px" align="center" class="fb">车厢底板</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n11}
                <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
              </td>

              <td style="padding:5px" align="center" class="fb">23</td>
              <td style="padding:5px" align="center" class="fb">装货类型</td>
              <td style="padding:5px" align="center">${contract.zhlx}</td>
              <td style="padding:5px" align="center" class="fb">装货吨位</td>
              <td style="padding:5px" align="center">${contract.zhdw}</td>
            </tr>
          </table>
        </c:when>
        <%--单车合同--%>
        <c:when test="${contract.gcys eq 11}">
          <style>
            .pzys {padding: 5px; text-align: center;}
          </style>

          <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
            <!-- L1 -->
            <tr>
              <td style="padding:5px" rowspan="1" width="3%" align="center" class="fb">1</td>
              <td style="padding:5px" rowspan="1" width="10%" align="center" class="fb">车架号</td>
              <td style="padding:5px" rowspan="1" width="35%" align="center">${contract.vin}</td>
              <td style="padding:5px" rowspan="1" width="3%" align="center" class="fb">9</td>
              <td style="padding:5px" rowspan="1" width="10%" align="center" class="fb">栏板高度</td>
              <td style="padding:5px" colspan="5" width="35%" align="center">${contract.lbgd}</td>
            </tr>
            <tr>
              <td class="pzys fb">2</td>
              <td class="pzys fb">公告型号</td>
              <td class="pzys">${contract.ggxh}</td>
              <td class="pzys fb">10</td>
              <td class="pzys fb">花栏样式</td>
              <td class="pzys" colspan="5">${contract.n12}</td>
            </tr>

            <tr>
              <td class="pzys fb">3</td>
              <td class="pzys fb">副梁</td>
              <td class="pzys">${contract.n31}</td>
              <td class="pzys fb">11</td>
              <td class="pzys fb">后门样式</td>
              <td class="pzys" colspan="5">${contract.n13}</td>
            </tr>

            <tr>
              <td class="pzys fb">4</td>
              <td class="pzys fb">横梁</td>
              <td class="pzys">${contract.n8}<c:if test="${not empty contract.gclbz}">（${contract.gclbz}）</c:if></td>
              <td class="pzys fb">12</td>
              <td class="pzys fb">紧绳器</td>
              <td class="pzys" colspan="2"><c:out value="${contract.jsq}" default="无"/></td>
              <td class="pzys fb">加油</td>
              <td class="pzys" colspan="2">
                <c:if test="${contract.adoil eq 1}">是</c:if>
                <c:if test="${contract.adoil eq 2}">否</c:if>
                <c:if test="${empty contract.adoil}">无</c:if>
              </td>
            </tr>

            <tr>
              <td class="pzys fb">5</td>
              <td class="pzys fb">边梁</td>
              <td class="pzys">${contract.n9}</td>
              <td class="pzys fb">13</td>
              <td class="pzys fb">篷杆</td>
              <td class="pzys" colspan="2"><c:out value="${contract.pgsl}" default="无"/>
               </td>
              <td class="pzys fb">开孔</td>
              <td class="pzys" colspan="2">${contract.pgksl}
                <c:if test="${empty contract.pgksl}">无</c:if>
              </td>
            </tr>

            <tr>
              <td class="pzys fb">6</td>
              <td class="pzys fb">防水槽</td>
              <td class="pzys">${contract.n26}</td>
              <td class="pzys fb">14</td>
              <td class="pzys fb">爬梯</td>
              <td class="pzys" colspan="2">${contract.n27}</td>
              <td class="pzys fb">小框</td>
              <td class="pzys" colspan="2">${contract.n24}</td>
            </tr>

            <tr>
              <td class="pzys fb">7</td>
              <td class="pzys fb">厢内尺寸</td>
              <td class="pzys">
                ${contract.clbbz}
                <span style="float: right;margin-right: 5px">${contract.n10}</span>
                <span style="float: right;margin-right: 5px">${contract.n25}</span>
              </td>
              <td class="pzys fb">15</td>
              <td class="pzys fb">工具箱</td>
              <td class="pzys" colspan="5">
                <div style="text-align: left;float:right;width: 85%">
                  左:${contract.n14}<br>
                  右:${contract.n15}
                </div>
              </td>
            </tr>

            <tr>
              <td class="pzys fb">8</td>
              <td class="pzys fb">车厢底板</td>
              <td class="pzys">${contract.n11}
                <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if></td>
              <td class="pzys fb">16</td>
              <td class="pzys fb">起拱</td>
              <td class="pzys" style="width: 8%">
                <c:choose>
                  <c:when test="${contract.sfqg eq 1}">是</c:when>
                  <c:when test="${contract.sfqg eq 2}">否</c:when>
                </c:choose>
              </td>
              <td class="pzys fb">帽罩</td>
              <td class="pzys">${contract.n30}</td>
              <td class="pzys fb">立柱</td>
              <td class="pzys">${contract.lzgd}</td>
            </tr>
          </table>
        </c:when>
        <c:otherwise>
          <c:choose>
            <%--新车--%>
            <c:when test="${contract.trans eq 0 or contract.xsh eq 0}">
              <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
                <!-- L1 -->
                <tr>
                  <td style="padding:5px" rowspan="2" width="3%" align="center" class="fb">1</td>
                  <!-- 原车手续 -->
                  <c:choose>
                    <c:when test="${contract.xsh eq 1}">
                      <td style="padding:5px" rowspan="2" width="10%" align="center" class="fb">行车证<br>外形尺寸</td>
                      <td style="padding:5px" rowspan="2" colspan="3" width="37%">${contract.xcz}</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" rowspan="2" width="12%" align="center" class="fb">合格证<br>型号</td>
                      <td id="ggxxTD" style="padding:5px" rowspan="2" colspan="3" width="33%">
                        <input type="hidden" id="ggstatus" value="${ggxx.status}">
                        <span>公告型号: ${ggxx.ggxh}</span>
                        <span>轴距: ${ggxx.zj}</span><br>
                        <span>后悬: ${ggxx.hx}</span>
                        <span>外形尺寸: ${ggxx.wxcc}</span>
                        <span>整备质量: ${ggxx.zbzl}</span>
                        <c:if test="${not empty ggxx.vin}">
                          <br><span>车架号:${ggxx.vin}</span>
                        </c:if>
                        <c:if test="${not empty ggxx.ggbz}">
                          <br><span>公告备注:${ggxx.ggbz}</span>
                        </c:if>
                      </td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" rowspan="2" width="3%" align="center" class="fb">10</td>
                  <td style="padding:5px" rowspan="2" width="12%" align="center" class="fb">栏板样式</td>
                  <td style="padding:5px" colspan="3" width="37%" align="center"><c:out value="${contract.n12}"
                                                                                        default="无"/></td>
                </tr>
                <tr>
                  <td style="padding:5px" colspan="3" align="center">${contract.clbbz}
                    <c:if test="${empty contract.clbbz}">无</c:if></td>
                </tr>

                <!-- L2 -->
                <tr>
                  <td style="padding:5px" rowspan="3" width="3%" align="center" class="fb">2</td>
                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" width="10%" align="center" class="fb">牵引销</td>
                      <td style="padding:5px" colspan="3" width="13%" align="center">${contract.n3}</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">牵引销</td>
                      <td style="padding:5px" align="center">${contract.n3}</td>
                      <td style="padding:5px" align="center" class="fb">离地高</td>
                      <td style="padding:5px" align="center">${contract.ldgd}</td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" align="center" class="fb">11</td>
                  <td style="padding:5px" align="center" class="fb">后门样式</td>
                  <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.n13}" default="无"/></td>
                </tr>
                <tr>
                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" align="center" class="fb">离地高</td>
                      <td style="padding:5px" align="center">${contract.ldgd}</td>
                      <td style="padding:5px" align="center" class="fb">前直距</td>
                      <td style="padding:5px" align="center">${contract.qzj}</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">前置距</td>
                      <td style="padding:5px" align="center">${contract.qzj}</td>
                      <td style="padding:5px" align="center" class="fb">后直距</td>
                      <td style="padding:5px" align="center">${contract.hzj}</td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" align="center" class="fb">12</td>
                  <td style="padding:5px" align="center" class="fb">紧绳器</td>
                  <td style="padding:5px" colspan="3" align="center">
                    <c:out value="${contract.jsq}" default="无"/>
                  </td>
                </tr>
                <tr>
                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" align="center" class="fb">中心距</td>
                      <td style="padding:5px" align="center">${contract.zxj}</td>
                      <td style="padding:5px" align="center" class="fb">后直距</td>
                      <td style="padding:5px" align="center">${contract.hzj}</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">中心距</td>
                      <td style="padding:5px" align="center">${contract.zxj}</td>
                      <td style="padding:5px" align="center" class="fb">空载黄油<br>嘴离地高</td>
                      <td style="padding:5px" align="center">${contract.hyz}</td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" align="center" class="fb">13</td>
                  <td style="padding:5px" align="center" class="fb">附件</td>
                  <td style="padding:5px" colspan="3" align="center">
                    <div style="text-align: left;margin: 0 auto;">
                      <span style="font-weight: bold">爬梯:</span>${contract.n27}</span>
                      <span style="font-weight: bold">小框:</span>${contract.n24}</span>
                      <br>
                      <span style="font-weight: bold">蓬杆数:</span><c:out value="${contract.pgsl}" default="无"/>
                      <span style="font-weight: bold">每侧开蓬杆孔:</span>${contract.pgksl}<c:if
                            test="${empty contract.pgksl}">无</c:if></span>
                    </div>
                  </td>
                </tr>

                <!-- L3 -->
                <tr>
                  <td style="padding:5px" align="center" class="fb">3</td>
                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" align="center" class="fb">车架</td>
                      <td style="padding:5px" colspan="3"
                          align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">前悬</td>
                      <td style="padding:5px" align="center">${contract.qx}</td>
                      <td style="padding:5px" align="center" class="fb">轴距</td>
                      <td style="padding:5px" align="center">${contract.zj}</td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" align="center" class="fb">14</td>
                  <td style="padding:5px" align="center" class="fb">工具箱</td>
                  <td style="padding:5px" colspan="3" align="center">
                    <div style="text-align: left;float:right;width: 85%">
                      左:${contract.n14}<br>
                      右:${contract.n15}
                    </div>
                  </td>
                </tr>

                <!-- L4 -->
                <tr>
                  <td style="padding:5px" align="center" class="fb">4</td>

                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" align="center" class="fb">板簧</td>
                      <td style="padding:5px" align="center">
                          ${contract.n7}
                        <c:if test="${contract.trans eq 1}">
                          <c:choose>
                            <c:when test="${contract.bhxz eq 0}">（自备）</c:when>
                            <c:when test="${contract.bhxz eq 1}">（厂配）</c:when>
                          </c:choose>
                        </c:if>
                      </td>
                      <td style="padding:5px" align="center" class="fb">漆面</td>
                      <td style="padding:5px" align="center"><c:out value="${contract.n48}" default="喷漆"/></td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">车架</td>
                      <td style="padding:5px" colspan="3"
                          align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" width="3%" align="center" class="fb">15</td>
                  <td style="padding:5px" width="10%" align="center" class="fb">备胎支架</td>
                  <td style="padding:5px" width="14%" align="center"><c:out value="${contract.n16}" default="无"/></td>
                  <td style="padding:5px" width="10%" align="center" class="fb">升降器</td>
                  <td style="padding:5px" width="13%" align="center"><c:out value="${contract.n28}" default="无"/></td>
                </tr>

                <!-- L5 -->
                <tr>
                  <td style="padding:5px" align="center" class="fb">5</td>
                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" align="center" class="fb">横梁</td>
                      <td style="padding:5px" colspan="3" align="center">${contract.n8}（${contract.gclbz}）</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">板簧</td>
                      <td style="padding:5px" align="center">
                        <c:choose>
                          <c:when test="${contract.bhxz eq 0}">（自备）</c:when>
                          <c:when test="${contract.bhxz eq 1}">（厂配）</c:when>
                        </c:choose>
                          ${contract.n7}
                      </td>
                      <td style="padding:5px" align="center" class="fb">漆面</td>
                      <td style="padding:5px" align="center"><c:out value="${contract.n48}" default="喷漆"/></td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" align="center" class="fb">16</td>
                  <td style="padding:5px" align="center" class="fb">ABS</td>
                  <td style="padding:5px" align="center">
                    <c:choose>
                      <c:when test="${not empty contract.n17}">${contract.n17}</c:when>
                      <c:otherwise>无</c:otherwise>
                    </c:choose>
                  </td>
                  <td style="padding:5px" align="center" class="fb">继动阀</td>
                  <td style="padding:5px" align="center">
                    <c:out value="${contract.n18}" default="无"/>
                  </td>
                </tr>

                <!-- L6 -->
                <tr>
                  <td style="padding:5px" align="center" class="fb">6</td>
                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" align="center" class="fb">边梁</td>
                      <td style="padding:5px" colspan="3" align="center">${contract.n9}</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">横梁</td>
                      <td style="padding:5px" colspan="3" align="center">${contract.n8}（${contract.gclbz}）</td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" align="center" class="fb">17</td>
                  <td style="padding:5px" align="center" class="fb">前支腿</td>
                  <td style="padding:5px" align="center">
                    <c:choose>
                      <c:when test="${not empty contract.n19}">${contract.n19}</c:when>
                      <c:otherwise>无</c:otherwise>
                    </c:choose>
                  </td>
                  <td style="padding:5px" align="center" class="fb">水包空</td>
                  <td style="padding:5px" align="center">${contract.n20}</td>
                </tr>

                <!-- L7 -->
                <tr>
                  <td style="padding:5px" align="center" class="fb">7</td>
                  <!-- 新车手续 -->
                  <c:choose>
                    <c:when test="${contract.trans eq 0}">
                      <td style="padding:5px" align="center" class="fb">防水槽</td>
                      <td style="padding:5px" colspan="3" align="center">${contract.n26}</td>
                    </c:when>
                    <c:otherwise>
                      <td style="padding:5px" align="center" class="fb">边梁</td>
                      <td style="padding:5px" align="center">${contract.n9}</td>
                      <td style="padding:5px" align="center" class="fb">防水槽</td>
                      <td style="padding:5px" align="center">${contract.n26}</td>
                    </c:otherwise>
                  </c:choose>

                  <td style="padding:5px" align="center" class="fb">18</td>
                  <td style="padding:5px" align="center" class="fb">轮圈</td>
                  <td style="padding:5px" align="center">${contract.n21}
                    <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
                  </td>
                  <td style="padding:5px" align="center" class="fb">轮胎</td>
                  <td style="padding:5px" align="center">${contract.n22}
                    <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
                  </td>
                </tr>

                <!-- L8 -->
                <tr>
                  <td style="padding:5px" align="center" class="fb">8</td>
                  <td style="padding:5px" align="center" class="fb">车厢尺寸</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>

                  <td style="padding:5px" align="center" class="fb">19</td>
                  <td style="padding:5px" align="center" class="fb">车轴</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n23}</td>
                </tr>

                <!-- L9 -->
                <tr>
                  <td style="padding:5px" align="center" class="fb">9</td>
                  <td style="padding:5px" align="center" class="fb">车厢底板</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n11}
                    <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
                  </td>

                  <td style="padding:5px" align="center" class="fb">20</td>
                  <td style="padding:5px" align="center" class="fb">后边梁4.0</td>
                  <td style="padding:5px" align="center">
                    <c:if test="${contract.scc eq 0}">是</c:if>
                    <c:if test="${contract.scc eq 1}">否</c:if>
                  </td>
                  <td style="padding:5px" align="center" class="fb">青藏线</td>
                  <td style="padding:5px" align="center">
                    <c:if test="${contract.qzx eq 0}">是</c:if>
                    <c:if test="${contract.qzx eq 1}">否</c:if>
                  </td>
                </tr>
              </table>
            </c:when>
            <%--旧车 置换 维修--%>
            <c:when test="${contract.trans eq 1}">
              <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
                <!-- L1 -->
                <tr>
                  <td style="padding:5px" rowspan="7" width="3%" align="center" class="fb">1</td>
                  <td style="padding:5px" rowspan="3" width="11%" align="center" class="fb">行车证<br>外形尺寸</td>
                  <td style="padding:5px" rowspan="3" colspan="3" width="31%">${contract.xcz}</td>
                  <td style="padding:5px" rowspan="6" width="3%" align="center" class="fb">13</td>
                  <td style="padding:5px" rowspan="6" width="8%" align="center" class="fb">侧栏板</td>
                  <td style="padding:5px" width="12%" align="center" class="fb">样式</td>
                  <td style="padding:5px" colspan="3" width="32%" align="center">${contract.n12}</td>
                </tr>
                <tr>
                  <td style="padding:5px" width="12%" align="center" class="fb">节数</td>
                  <td style="padding:5px" width="10%" align="center"><c:out value="${contract.xbjs}" default="无"/></td>
                  <td style="padding:5px" width="12%" align="center" class="fb">每层高度</td>
                  <td style="padding:5px" width="10%" align="center"><c:out value="${contract.mcgd}" default="无"/></td>
                </tr>
                <tr>
                  <%--<td style="padding:5px" width="11%" align="center" class="fb">牵引销</td>--%>
                  <%--<td style="padding:5px" width="10%" align="center">${contract.n3}</td>--%>
                  <%--<td style="padding:5px" width="11%" align="center" class="fb">离地高</td>--%>
                  <%--<td style="padding:5px" width="10%" align="center">${contract.ldgd}</td>--%>
                  <td style="padding:5px" align="center" class="fb">竖称样式</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.hlscys}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">竖称数量</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.hlscsl}" default="无"/></td>
                </tr>
                <tr>
                  <td style="padding:5px" width="11%" align="center" class="fb">牵引销</td>
                  <td style="padding:5px" width="10%" align="center">${contract.n3}</td>
                  <td style="padding:5px" width="11%" align="center" class="fb">离地高</td>
                  <td style="padding:5px" width="10%" align="center">${contract.ldgd}</td>
                  <%--<td style="padding:5px" align="center" class="fb">前置距</td>--%>
                  <%--<td style="padding:5px" align="center">${contract.qzj}</td>--%>
                  <%--<td style="padding:5px" align="center" class="fb">后置距</td>--%>
                  <%--<td style="padding:5px" align="center">${contract.hzj}</td>--%>
                  <td style="padding:5px" align="center" class="fb">厢板边框</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n10}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">花栏边框</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n46}" default="无"/></td>
                </tr>
                <tr>
                  <td style="padding:5px" align="center" class="fb">前置距</td>
                  <td style="padding:5px" align="center">${contract.qzj}</td>
                  <td style="padding:5px" align="center" class="fb">后置距</td>
                  <td style="padding:5px" align="center">${contract.hzj}</td>
                  <%--<td style="padding:5px" align="center" class="fb">中心距</td>--%>
                  <%--<td style="padding:5px" align="center">${contract.zxj}</td>--%>
                  <%--<td style="padding:5px" align="center" class="fb">大本轴距</td>--%>
                  <%--<td style="padding:5px" align="center">${contract.zj}</td>--%>
                  <td style="padding:5px" align="center" class="fb">篷布丝</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n42}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">门芯板</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n43}" default="无"/></td>
                </tr>

                <%--新增合页样式--%>
                <tr>
                  <td style="padding:5px" align="center" class="fb">中心距</td>
                  <td style="padding:5px" align="center">${contract.zxj}</td>
                  <td style="padding:5px" align="center" class="fb">大本轴距</td>
                  <td style="padding:5px" align="center">${contract.zj}</td>
                  <td style="padding:5px" align="center" class="fb">合页样式</td>
                  <%--侧栏板合页样式--%>
                  <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.clbhy}" default="无" /></td>
                </tr>
                <tr>
                  <td style="padding:5px" align="center" class="fb">前悬</td>
                  <td style="padding:5px" align="center">${contract.qx}</td>
                  <td style="padding:5px" align="center" class="fb">黄油嘴高</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.hyz}" default="无"/></td>

                  <%--L2--%>
                  <td style="padding:5px" rowspan="4" align="center" class="fb">14</td>
                  <td style="padding:5px" rowspan="4" align="center" class="fb">后门及后尾</td>
                  <td style="padding:5px" align="center" class="fb">样式</td>
                  <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.n13}" default="无"/></td>
                </tr>
                <tr>
                  <td style="padding:5px" align="center" class="fb">2</td>
                  <td style="padding:5px" align="center" class="fb">车架</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                  <td style="padding:5px" align="center" class="fb">竖称数量</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.hmscsl}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">尾灯样式</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.wdys}" default="无"/></td>
                </tr>
                <tr>
                  <%--L3--%>
                  <td style="padding:5px" rowspan="2" align="center" class="fb">3</td>
                  <td style="padding:5px" align="center" class="fb">立柱位置</td>
                  <td style="padding:5px" align="center">台阶${contract.n38}</td>
                  <td style="padding:5px" align="center" class="fb">台阶高度</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.tjgd}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">合页样式</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.hyys}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">合页数量</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.hysl}" default="无"/></td>
                </tr>
                <tr>
                  <td style="padding:5px" align="center" class="fb">立柱类型</td>
                  <td style="padding:5px" align="center">${contract.n41}(${contract.n39})</td>
                  <td style="padding:5px" align="center" class="fb">立柱插库</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n40}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">推车器</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.tcqys}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">牌照板</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.pzbys}" default="无"/></td>
                </tr>
                <tr>
                  <%--L4--%>
                  <td style="padding:5px" align="center" class="fb">4</td>
                  <td style="padding:5px" align="center" class="fb">板簧</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n7}
                    <c:choose>
                      <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                      <c:when test="${contract.bhxz eq 1}">(购买)</c:when>
                    </c:choose>
                  </td>
                  <td style="padding:5px" rowspan="3" align="center" class="fb">15</td>
                  <td style="padding:5px" rowspan="3" align="center" class="fb">附件</td>
                  <td style="padding:5px" align="center" class="fb">篷杆数量</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.pgsl}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">篷杆孔</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.pgksl}" default="无"/></td>
                </tr>
                <tr>
                    <%--L5--%>
                  <td style="padding:5px" align="center" class="fb">5</td>
                  <td style="padding:5px" align="center" class="fb">横梁</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n8}（${contract.gclbz}）</td>
                  <td style="padding:5px" align="center" class="fb">篷杆顺编</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n44}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">爬梯</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n27}" default="无"/></td>
                </tr>
                <tr>
                    <%--L6--%>
                  <td style="padding:5px" align="center" class="fb">6</td>
                  <td style="padding:5px" align="center" class="fb">边梁</td>
                  <td style="padding:5px" align="center">${contract.n9}</td>
                  <td style="padding:5px" align="center" class="fb">防水槽</td>
                  <td style="padding:5px" align="center">${contract.n26}</td>
                  <td style="padding:5px" align="center" class="fb">篷布筐</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n24}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">帽罩样式</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n30}" default="无"/></td>
                </tr>
                <tr>
                    <%--L7--%>
                  <td style="padding:5px" align="center" class="fb">7</td>
                  <td style="padding:5px" align="center" class="fb">车厢尺寸</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>
                  <td style="padding:5px" rowspan="3" align="center" class="fb">16</td>
                  <td style="padding:5px" rowspan="3" align="center" class="fb">下盘件</td>
                  <td style="padding:5px" align="center" class="fb">ABS</td>
                  <td style="padding:5px" align="center">${contract.n17}</td>
                  <td style="padding:5px" align="center" class="fb">继动阀</td>
                  <td style="padding:5px" align="center"><c:out value="${contract.n18}" default="无"/></td>
                </tr>
                <tr>
                    <%--L8--%>
                  <td style="padding:5px" align="center" class="fb">8</td>
                  <td style="padding:5px" align="center" class="fb">车厢底板</td>
                  <td style="padding:5px" align="center">${contract.n11}<c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if></td>
                  <td style="padding:5px" align="center" class="fb">平衡梁</td>
                  <td style="padding:5px" align="center">${contract.n47}</td>
                  <td style="padding:5px" align="center" class="fb">轮圈</td>
                  <td style="padding:5px" align="center">${contract.n21}<c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个)</c:if></td>
                  <td style="padding:5px" align="center" class="fb">轮胎</td>
                  <td style="padding:5px" align="center">${contract.n22}<c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if></td>
                </tr>
                <tr>
                    <%--L9--%>
                  <td style="padding:5px" align="center" class="fb">9</td>
                  <td style="padding:5px" align="center" class="fb">紧绳器</td>
                  <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.jsq}" default="无"/></td>
                  <td style="padding:5px" align="center" class="fb">车轴</td>
                  <td style="padding:5px" colspan="3" align="center">${contract.n23}</td>
                </tr>
                <tr>
                    <%--L10--%>
                  <td style="padding:5px" align="center" class="fb">10</td>
                  <td style="padding:5px" align="center" class="fb">工具箱</td>
                  <td style="padding:5px" colspan="3" align="center">
                    <div style="text-align: left;float:right;width: 85%">
                      左:${contract.n14}<br>
                      右:${contract.n15}
                    </div>
                  </td>
                  <td style="padding:5px" rowspan="3" align="center" class="fb">17</td>
                  <td style="padding:5px" rowspan="3" align="center" class="fb">其它</td>
                  <td style="padding:5px" align="center" class="fb">漆面</td>
                  <td style="padding:5px" align="center" colspan="3"><c:out value="${contract.n48}" default="喷漆"/></td>
                </tr>
                <tr>
                    <%--L11--%>
                  <td style="padding:5px" align="center" class="fb">11</td>
                  <td style="padding:5px" align="center" class="fb">备胎支架</td>
                  <td style="padding:5px" align="center">${contract.n16}</td>
                  <td style="padding:5px" align="center" class="fb">升降器</td>
                  <td style="padding:5px" align="center">${contract.n28}</td>
                  <td style="padding:5px" align="center" class="fb">后边梁4.0</td>
                  <td style="padding:5px" align="center">
                    <c:if test="${contract.scc eq 0}">是</c:if>
                    <c:if test="${contract.scc eq 1}">否</c:if>
                  </td>
                  <td style="padding:5px" align="center" class="fb">青藏线</td>
                  <td style="padding:5px" colspan="3" align="center">
                    <c:if test="${contract.qzx eq 0}">是</c:if>
                    <c:if test="${contract.qzx eq 1}">否</c:if>
                  </td>
                  <%--<td style="padding:5px" align="center" class="fb">主跑路线</td>--%>
                  <%--<td style="padding:5px" align="center">${contract.zplx}</td>--%>
                </tr>
                <tr>
                    <%--L12--%>
                  <td style="padding:5px" align="center" class="fb">12</td>
                  <td style="padding:5px" align="center" class="fb">前支腿</td>
                  <td style="padding:5px" align="center">${contract.n19}</td>
                  <td style="padding:5px" align="center" class="fb">水包空</td>
                  <td style="padding:5px" align="center">${contract.n20}</td>
                  <td style="padding:5px" align="center" class="fb">装货类型</td>
                  <td style="padding:5px" align="center">${contract.zhlx}</td>
                  <td style="padding:5px" align="center" class="fb">装货吨位</td>
                  <td style="padding:5px" align="center">${contract.zhdw}</td>
                </tr>
              </table>
            </c:when>
          </c:choose>
        </c:otherwise>
      </c:choose>

      <table style="width:100%;border-collapse:collapse;; margin-top:3px" cellpadding="0" cellspacing="0" border="1">
        <tr>
          <td style="padding:5px;width:6%;" align="center" class="fb">其它<br>选装<br>项目</td>
          <td>
            <textarea id="bz" autoHeight="true"
                      style="font-size:1rem;padding:10px;min-height:50px;border: 0px;width:100%;margin: 0 auto;overflow:hidden;"
                      readonly="readonly">${fn:trim(conBg.qtxz)}<c:if test="${hasRole}">&#10;<c:if test="${not empty contract.yhj}">优惠价：<fmt:formatNumber value="${contract.yhj}" pattern="##"/>元</c:if>&#10;<c:if test="${not empty contract.yf}">运杂费：<fmt:formatNumber value="${contract.yf}" pattern="##"/>元<c:if test="${contract.yf > 0}">（${contract.yflx}）</c:if></c:if></c:if><c:if test="${not empty contract.cjbz}">&#10;成交币种：${contract.cjbz}（<fmt:formatNumber value="${contract.rate}" pattern="#.##"/>）</c:if>
              <c:if test="${not empty conBg.bgjl}">&#10;&#10;====以下是变更记录====&#10;&#10;${fn:trim(conBg.bgjl)}</c:if>
          </textarea>
            <c:if test="${hasRole}">
              <span style="float: right" id="fl"></span>
            </c:if>
            <input id="khfl" type="hidden" value="${contract.khfl}">
            <input id="grfl" type="hidden" value="${contract.grfl}">
          </td>
        </tr>

      </table>

      <!-- 有价价格查看 -->
      <c:if test="${hasRole}">
        <table style="width:100%;top:0">
          <tr>
            <td class="fs" style="padding:2px;border:0;">
              <span>&nbsp;&nbsp;本合同范围内车款价值为：
                <span class="fb"><fmt:formatNumber value="${contract.ycjj-contract.yf}" type="currency"/></span>
                （<span id="ckj" class="fb">${contract.ycjj-contract.yf}</span>），
               车辆运杂费为：<span class="fb"><fmt:formatNumber value="${contract.yf}" type="currency"/>
                  <c:if test="${empty contract.yf}">￥0.00</c:if>
                  <c:if test="${contract.yf eq 0}">￥0.00</c:if>
                </span>，
                <span style="margin-top:20px"><br>合同总成交价为：<span class="fb"><fmt:formatNumber value="${contract.ycjj}" type="currency"/></span>
                （<span id="cjj" class="fb">${contract.ycjj}</span>）。</span>
              </span>
            </td>
          </tr>
          <tr>
            <td class="fb" style="padding:10px;border:0">三、付款方式：<span class="fs">买受人在签订本订单后预付</span><span class="fb">定金:
          <c:choose>
            <c:when test="${empty contract.dj}">&nbsp;&nbsp;&nbsp;&nbsp;</c:when>
            <c:otherwise><fmt:formatNumber value="${contract.dj}" type="currency"/></c:otherwise>
          </c:choose>
                  ，余款:
         <c:choose>
           <c:when test="${empty contract.dj}">&nbsp;&nbsp;&nbsp;&nbsp;</c:when>
           <c:otherwise><fmt:formatNumber value="${contract.ycjj-contract.dj}" type="currency"/></c:otherwise>
         </c:choose>，</span><span class="fs">在提车前全部结清。</span></td>
          </tr>
          <c:if test="${not empty requestScope.djList}">
            <tr>
              <td class="fb" style="padding:10px;border:0">四、定金明细
                <table style="width: 90%">
                  <tr>
                    <td align="center" class="fs">转账人</td>
                    <td align="center" class="fs">定金</td>
                    <td align="center" class="fs">到账日</td>
                    <td align="center" class="fs">账号</td>
                  </tr>
                <c:forEach items="${requestScope.djList}" var="dj">
                  <tr>
                    <td align="center">${dj.zzr}</td>
                    <td align="center"><fmt:formatNumber value="${dj.money}" type="currency"/></td>
                    <td align="center"><fmt:formatDate value="${dj.indate}" pattern="yyyy-MM-dd"/></td>
                    <td align="center">${dj.bankName}</td>
                  </tr>
                </c:forEach>

                </table>
              </td>
            </tr>
          </c:if>
        </table>
        <textarea id="bgjl" rows="15" style="display:none;border:0;width:100%;margin: 0 auto;height:100%;overflow:hidden;" readonly="readonly">${conBg.bgjl}</textarea>
      </c:if>

      <table style="width:100%;top:0">
        <tr>
          <td style="padding:10px;border:0;text-align: right">
            <span style="float: left">打印人员：${gate.name}</span>
            <span style="float: right">打印时间：<fmt:formatDate value="${currentDate}" pattern="yyyy-MM-dd HH:mm"/></span>
          </td>
        </tr>
      </table>
    </div>

    <div style="width:21cm;margin:0 auto;overflow:auto;padding-left: 1px; padding-right: 10px;">
      <c:forEach items="${conBg.bgmxForP}" var="bg" varStatus="st">
        <div id="print${st.index}" style="margin-top: 30px;width: 100%;">
          <style type="text/css">
            table {
              margin: .3125rem; /* 外边距50px */
              border-collapse: collapse; /* 合并为单一的边框线 */
            }

            table tr {
              height: .94rem;
            }

            table tr td {
              /*    border: 1px solid #C0CCDD; */
              vertical-align: middle;
              padding: 1px;
              border: .0625rem solid #000;
              background: #FFF;
              font-family: '宋体';
              font-size: .9rem
            }

            .fb {
              font-family: "宋体";
              font-weight: bold;
              font-size: 1rem;
            }

            .bt {
              font-family: "宋体";
              font-weight: normal;
              font-size: 1.5rem
            }

            .fs {
              font-family: "宋体";
              font-weight: normal;
              font-size: 1rem
            }

            input {
              border: none;
              cursor: pointer;
              border: #95D2FF 1px solid;
              border-radius: 5px;
              padding: 5px;
            }
          </style>
          <div style="width:99%;text-align:center;" class="bt">合同变更单(${st.index + 1})</div>
          <div style="padding: 5px" class="fs">合同号：${contract.contractNo}
            <span style="color:#ED1BAA;font-weight:bold;">(v${bg.contractBg.version})</span>
          </div>
          <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
            <tr>
              <td colspan="3" class="fs" style="padding:5px;">变更内容:</td>
            </tr>
            <tr>
              <td colspan="3" class="fs" style="padding:5px;">${bg.bgjlmx}</td>
            </tr>

              <%--权限范围内查看合计金额--%>
            <c:if test="${hasRole}">
              <tr>
                <td class="fs" style="padding:5px;width: 33%;border-right: 0px">
                  合计：<fmt:formatNumber value="${bg.bgmxcj}" type="currency"/>
                </td>
                <td colspan="2" style="border-left: 0px;width: 67%;text-align: left">
                  <span style="padding: 5px;" id="hjdx${st.index}">
                    <input type="hidden" id="hj${st.index}" name="hj" val="hjdx${st.index}" value="${bg.bgmxcj}">
                  </span>
                </td>
              </tr>
            </c:if>

            <tr>
              <td colspan="3">
                <table cellpadding="0" cellspacing="0" border="0" width="100%"
                       style="width: 100%;margin: 0;border-collapse:collapse;">
                  <tr>
                    <td style="text-align: left;width: 33%;border: 0px;padding: 5px"><span style="margin-left: 2px">发起人：<c:if
                      test="${not empty bg.contractBg.fqr}">${bg.contractBg.fqr}</c:if></span></td>
                    <td style="text-align: left;width: 33%;border: 0px;padding: 5px"><span>销售内勤：<c:if
                      test="${not empty bg.contractBg.xsnq}">${bg.contractBg.xsnq}</c:if></span></td>
                    <td style="text-align: left;width: 34%;border: 0px;padding: 5px"><span>销售助理：<c:if
                      test="${not empty bg.contractBg.xszj}">${bg.contractBg.xszj}</c:if></span></td>
                  </tr>
                  <tr>
                    <td style="text-align: left;width: 33%;border: 0px;padding: 5px"><span
                      style="margin-left: 2px">公告：<c:if
                      test="${not empty bg.contractBg.ggry}">${bg.contractBg.ggry}</c:if></span></td>
                    <td style="text-align: left;width: 33%;border: 0px;padding: 5px"><span>生产派工：<c:if
                      test="${not empty bg.contractBg.scry}">${bg.contractBg.scry}</c:if></span></td>
                    <td style="text-align: left;width: 34%;border: 0px;padding: 5px"><span>销售总监：<c:if
                      test="${not empty bg.contractBg.zjl}">${bg.contractBg.zjl}</c:if></span></td>
                  </tr>
                </table>
              </td>
            </tr>
            <tr>
              <td colspan="2" class="fs" style="padding:2px;border-right: 0px;width: 66%">
                <span style="padding: 5px">申请日期：<fmt:formatDate value="${bg.contractBg.sqdate}" pattern="yyyy-MM-dd"/></span>
              </td>
              <td style="border-left: 0px;width: 34%">
                <span style="padding: 5px;">通过日期：<fmt:formatDate value="${bg.contractBg.tgdate}" pattern="yyyy-MM-dd"/></span>
              </td>
            </tr>
          </table>
          <table style="width:100%;top:0">
            <tr>
              <td style="padding:10px;border:0;text-align: right">
                <span style="float: left">打印人员：${gate.name}</span>
                <span style="float: right">打印时间：<fmt:formatDate value="${currentDate}" pattern="yyyy-MM-dd HH:mm"/></span>
              </td>
            </tr>
          </table>
        </div>
        <div>
          <input style="float: right;margin-right: 10px" type="button" name="pringtBg" onclick="printBg('print'+${st.index})" value="打印变更(v${bg.contractBg.version})">
        </div>
      </c:forEach>
      <br><br><br>
    </div>
  </c:when>
  <c:otherwise>
    <div style="text-align:center;color:red">系统中没有合同信息！</div>
  </c:otherwise>
</c:choose>
  <div id="dg" style="z-index: 9999; position: fixed ! important; right: 25px; top: 15px;">
    <input type="button" id="printHt" value="打印合同" class="add-vin-btn" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px">
  </div>
  <%--高层、张龙105、石钰656、公维萍483、王立彬749--%>
  <c:if test="${gate.sorce eq 0 or gate.ord eq 105 or gate.ord eq 656 or gate.ord eq 483 or gate.ord eq 749}">
    <div id="dg" style="z-index: 9999; position: fixed ! important; right: 25px; top: 70px;">
      <input type="button" id="printXxt" class="add-vin-btn" value="下载信息帖<c:if test="${contract.xxt > 0}">(${contract.xxt})</c:if>"
             style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px">
      <input type="hidden" id="xxtCount" value="${contract.xxt}">
    </div>
  </c:if>

  <%--外贸区&&未录入vin&&张龙||李兆远--%>
  <%--<c:if test="${(empty ggxx.vin and empty ggxx.ggxh  and  contract.area eq 1280) and (gate.ord eq 63 or gate.ord eq 105 or gate.ord eq 89)}">--%>
  <c:if test="${(empty ggxx.vin and empty ggxx.ggxh ) and (gate.ord eq 63 or gate.ord eq 105 or gate.ord eq 89)}">
    <div id="dg" style="z-index: 9999; position: fixed ! important; right: 25px; top: 125px;">
      <input type="button" id="addVinBtn" class="add-vin-btn" value="添加外贸车架号" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px">
    </div>
  </c:if>

  <!-- 弹窗遮罩层 -->
  <div class="modal-overlay" id="modalOverlay"></div>

  <!-- 车架号弹窗 -->
  <div class="vin-modal" id="vinModal">
    <div class="modal-title">公告信息填写</div>
    <input type="text" class="vin-input" id="vinInput" placeholder="请输入17位车架号">
    <input type="text" class="vin-input" id="ggxh" placeholder="公告型号">
    <input type="text" class="vin-input" id="zj" placeholder="轴距">
    <input type="text" class="vin-input" id="hx" placeholder="后悬">
    <input type="text" class="vin-input" id="wxcc" placeholder="外形尺寸">
    <input type="text" class="vin-input" id="zbzl" placeholder="整备质量">
    <div class="btn-group">
      <button class="modal-btn close-btn" id="closeBtn">取消</button>
      <button class="modal-btn submit-btn" id="submitBtn">提交</button>
    </div>
  </div>
  <style>
    /* 添加车架号按钮样式 */
    .add-vin-btn {
      padding: 10px 20px;
      font-size: 16px;
      background-color: #409eff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      transition: background-color 0.3s;
    }

    .add-vin-btn:hover {
      background-color: #66b1ff;
    }

    /* 弹窗遮罩层 */
    .modal-overlay {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0, 0, 0, 0.5);
      /* 初始隐藏 */
      display: none;
      /* 遮罩层层级 */
      z-index: 999;
    }

    /* 弹窗容器 - 核心居中样式 */
    .vin-modal {
      position: fixed;
      /* 水平垂直居中核心 */
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      width: 400px;
      background-color: white;
      border-radius: 8px;
      padding: 20px;
      /* 初始隐藏 */
      display: none;
      /* 弹窗层级高于遮罩 */
      z-index: 1000;
      box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
    }

    /* 弹窗标题 */
    .modal-title {
      font-size: 18px;
      font-weight: 600;
      margin-bottom: 15px;
      color: #333;
    }

    /* 车架号输入框 */
    .vin-input {
      width: 100%;
      height: 40px;
      padding: 0 10px;
      border: 1px solid #dcdfe6;
      border-radius: 4px;
      font-size: 14px;
      margin-bottom: 20px;
      outline: none;
      transition: border-color 0.3s;
    }

    /* 输入框聚焦样式 */
    .vin-input:focus {
      border-color: #409eff;
    }

    /* 按钮组 */
    .btn-group {
      display: flex;
      justify-content: flex-end;
      gap: 10px;
    }

    /* 通用按钮样式 */
    .modal-btn {
      padding: 8px 16px;
      border-radius: 4px;
      font-size: 14px;
      cursor: pointer;
      transition: all 0.3s;
      border: 1px solid transparent;
    }

    /* 提交按钮 */
    .submit-btn {
      background-color: #409eff;
      color: white;
      border-color: #409eff;
    }

    .submit-btn:hover {
      background-color: #66b1ff;
    }

    /* 关闭按钮 */
    .close-btn {
      background-color: #f5f7fa;
      color: #666;
      border-color: #dcdfe6;
    }

    .close-btn:hover {
      background-color: #e5e9f2;
    }
  </style>
  <script>
    // 获取DOM元素
    const addVinBtn = document.getElementById('addVinBtn');
    const modalOverlay = document.getElementById('modalOverlay');
    const vinModal = document.getElementById('vinModal');
    const closeBtn = document.getElementById('closeBtn');
    const submitBtn = document.getElementById('submitBtn');
    const vinInput = document.getElementById('vinInput');

    // 打开弹窗函数
    function openModal() {
      // 显示遮罩和弹窗
      modalOverlay.style.display = 'block';
      vinModal.style.display = 'block';
      // 清空输入框并聚焦
      vinInput.value = '';
      vinInput.focus();
    }

    // 关闭弹窗函数
    function closeModal() {
      // 隐藏遮罩和弹窗
      modalOverlay.style.display = 'none';
      vinModal.style.display = 'none';
    }

    // 提交车架号函数
    function submitVin() {
      const vin = vinInput.value.trim();
      // 简单验证：车架号通常为17位
      // if (!vin) {
      //   alert('请输入车架号！');
      //   vinInput.focus();
      //   return;
      // }
      if (vin.length > 0 && vin.length !== 17) {
        alert('车架号应为17位，请检查！');
        vinInput.focus();
        return;
      }


      <%--alert("${contract.id}");--%>
      <%--alert(vin);--%>

      $.ajax({
        type: 'POST',
        url: 'createWmVin',
        contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        traditional:true, //传统的方式来序列化数据
        data: JSON.stringify({"contListId":"${contract.id}", "vin":vin, "ggxh":$('#ggxh').val(),
          "zj":$('#zj').val(), "hx":$('#hx').val(), "wxcc":$('#wxcc').val(), "zbzl":$('#zbzl').val()}),
        success: function(br) {
          console.log(br);
          console.log(br.status);

          if (br.status) {
            // 验证通过，执行后续逻辑（示例：提示+关闭弹窗）
            alert('车架号 ${vin} 提交成功！');
            window.location = '/htModel?conListId='+"${contract.id}";
            closeModal();
            // 这里可以添加实际的提交逻辑，比如AJAX请求后端接口
            $("#addVinBtn").hide();
            location.reload(true);
          }
          else {
            alert(br.msg);
          }
        }
      });



    }

    // 绑定事件
    // 点击添加按钮打开弹窗
    addVinBtn.addEventListener('click', openModal);
    // 点击关闭按钮关闭弹窗
    closeBtn.addEventListener('click', closeModal);
    // 点击遮罩层关闭弹窗
    modalOverlay.addEventListener('click', closeModal);
    // 防止点击弹窗内部触发遮罩层关闭
    vinModal.addEventListener('click', (e) => e.stopPropagation());
    // 点击提交按钮提交车架号
    submitBtn.addEventListener('click', submitVin);
    // 按ESC键关闭弹窗
    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape') {
      closeModal();
    }
    });
  </script>




  <%--终检贴--%>
  <%--<div id="zjt" style="display: none">--%>
    <%--<div style="font-size: 1.5em;font-weight: bold;">车型：${contract.typeName}</div>--%>
    <%--<div style="padding-top: .5em;font-size: 1.5em;font-weight: bold;">颜色：<c:if test='${ empty contract.n2}'>无</c:if>${contract.n2} / ${contract.n29}</div>--%>
    <%--<div style="padding-top: .5em;font-size: 1.5em;font-weight: bold;">序列号：${contract.prodNo}</div>--%>
    <%--<div style="padding-top: .5em;font-size: 1.5em;font-weight: bold;">质检员：003</div>--%>
    <%--<div style="font-size: 4em;padding-top: .6em;font-weight: bold;">${contract.contractNo}</div>--%>
  <%--</div>--%>

  <%--管理员63，李正伟124,李云523 王晓573  --%>
<%--  <c:if test="${empty contract.zpplanUid and (gate.ord eq 63 or gate.ord eq 124 or gate.ord eq 523 or gate.ord eq 573)}">
    <div id="createZpplan" style="z-index: 9999; position: fixed ! important; right: 25px; top: 100px;">
      <input type="button" value="下装配计划" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px">
    </div>
  </c:if>--%>

  <%--已经调过车的显示调车记录按钮--%>
  <%--李正伟	124,李云523
   张龙105 马中元419,龚波476--%>
  <c:if test="${contract.tcStatus eq 1 and (gate.sorce eq 0 or gate.ord eq 124 or gate.ord eq 523
    or gate.ord eq 105 or (gate.ord eq 419) or (gate.ord eq 476))}">
    <div id="switchLog" style="z-index: 9999; position: fixed ! important; right: 25px; top: 140px;">
      <input type="button" value="调车记录" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px">
    </div>
  </c:if>

  <%--合同明细表为审核通过(临时新增审核不过也可退回)，并且主表为审核通过或下计划完成--%>
  <c:if test="${role.cjTh eq 0 and (contract.status eq 1 or contract.status eq -1) and (contract.lstatus eq 1 or contract.lstatus eq 2)}">
    <div id="htth" style="z-index: 9999; position: fixed ! important; right: 25px; top: 180px;">
      <input id="htback" type="button" value="合同退回" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px;color: red">
    </div>
  </c:if>

  <%--开出门证权限--%>
  <c:if test="${not empty role.cmz}">
    <%--调整结算状态--%>
    <c:if test="${contract.js eq 1 and contract.kuin eq 1}">
      <div id="fytk" style="z-index: 9999; position: fixed ! important; right: 25px; top: 220px;">
        <input type="button" value="发运调库" onclick="changeJs('${contract.contractId}')" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px;color: red">
      </div>
    </c:if>
    <%--查看出门证--%>
    <c:if test="${contract.cmz eq 2}">
      <div id="ckcmzDiv" style="z-index: 9999; position: fixed ! important; right: 25px; top: 220px;">
        <input id="ckcmz" type="button" class="add-vin-btn" value="查看出门证" onclick="ge_cmz()" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px;color: red">
      </div>
    </c:if>
  </c:if>

  <div id="spDialog" style="display: none;">
      <p style="margin: 20px;padding-left: 30px">
        <span class="red">*</span><label id="spyjL">审批意见：</label>
        <textarea id="tspyj" style="resize: none;width: 200px;height: 100px;outline: none;border-radius: 3px;border-color: #95B8E7"></textarea>
      </p>
      <div style="text-align: center">
        <input style="margin-right: 20px" type="button" onclick="$(this).parent().parent().hide(200)" value="取消">
        <input type="button" onclick="spCommit()" value="提交">
      </div>
  </div>

  <%-- 显示图片区域 --%>
  <%--</div>--%>
  <c:import url="../common/showImg.jsp"/>
  <%-- 显示图片区域end --%>

  <%--出门证--%>
  <div id="cmzInfo" style="display: none">
    <c:import url="../common/cmzModel.jsp"/>
  </div>

  <%--修改出门证--%>
  <style type="text/css">
    .cmz-table {
      width: 80%;border-spacing: 0;border-collapse: collapse
    }
    .cmz-table tr {
      height: 28px;
    }
    .cmz-table thead tr td {
      border: 1px solid #95B8E7;
      text-align: center;
      font-weight: bold;
      padding: 5px;
    }
    .cmz-table tbody tr td {
      border: 1px solid #95B8E7;
      text-align: center;
      padding: 1px;

    }
    #cmzDetail {
      text-align: left;
    }
  </style>
  <script type="javascript">

  </script>
  <div id="updatePass" style="text-align: left;display: none">
    <div style="padding: 5px;">合&nbsp;同&nbsp;号&nbsp;：<input type="text" id="conNo" name="conNo" class="easyui-textbox cmz-t" style="width: 330px" required readonly></div>
    <div style="padding: 5px;">车头牌号：<input type="text" id="ctph" name="ctph" class="easyui-textbox cmz-t" style="width: 148px" required></div>
    <div style="padding: 5px">车尾牌号：<input type="text" id="cwph" name="cwph" class="easyui-textbox cmz-t" style="width: 148px" required></div>
    <div style="padding: 5px">购货单位：<input type="text" id="lkdw" name="lkdw" class="easyui-textbox cmz-t" style="width: 148px" required></div>
    <div style="padding: 5px">事由描述：<input type="text" id="syms" name="syms" class="easyui-textbox cmz-t" style="width: 300px" required></div>
    <div style="padding: 5px">交付方式：
      <input type="radio" name="jffs" value="自提" checked>自提
      <input type="radio" name="jffs" value="发运">发运
    </div>
    <input type="hidden" id="passId">
    <div style="padding: 5px;text-align: center">
      <table id="cmzt" class="cmz-table">
        <thead>
        <tr>
          <td width="10%">序号</td>
          <td width="50%"><span style="color: red">*</span>名称</td>
          <td width="20%">单位</td>
          <td width="20%">数量</td>
        </tr>
        </thead>
        <tbody></tbody>
      </table>
      <div style="text-align: center">
        <a href="#" id="addCmz" class="easyui-linkbutton" data-options="iconCls:'icon-add'" onclick="addCmz()" style="height: 28px;margin-top: 10px;float: left">添加明细</a>
        <a href="#" id="saveCmz" class="easyui-linkbutton" data-options="iconCls:'icon-save'" onclick="updateCmz()" style="height: 28px;margin-top: 10px">修改出门证</a>
      </div>
    </div>
  </div>
  <%--修改出门证--%>

  <input type="hidden" id="contractIdsStr" name="contractIdsStr" value="${contract.contractId}">
  <input type="hidden" id="contractNo" name="contractNo" value="${contract.contractNo}">
  <input type="hidden" id="curName" name="curName" value="${gate.name}">
  <input type="hidden" id="conListId" name="conListId" value="${contract.id}">
</form>
</body>
</html>