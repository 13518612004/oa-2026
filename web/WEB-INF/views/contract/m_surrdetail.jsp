<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <style type="text/css">
    body {
      font-size: 16px
    }
    .even {
      background: #E9E9E9;
    }
    .odd {
      background: #FFFFEE;
    }

    /*文本居中*/
    .tc {
      text-align: center;
    }

    .v-align {
      margin: 0 auto;
      height: 40px;
      text-align: center;
      line-height: 40px;
      border: 1px solid #ddd;
      color: #000;
      font-weight: bold;
      background-color: #E9E9E9
    }

    .ggxx {
      height: 40px;
      background: #E9E9E9;
      margin: 0 auto;
      text-align: center;
      line-height: 40px
    }

    .red {
      color: red
    }

    div .ui-li-thumb {
      width: 100%;
      text-align: left;
    }
  </style>
  <script type="text/javascript">

    $(function () {
      $("tbody tr:even").addClass("even");
      $("#home").click(function () {
        window.location = "1";
      });

      $("#toTop").click(function () {
        backTop();
      });

      // 审批结果事件
      $("[name=result]").change(function () {
        // 否决
        if ($(this).val() == 2) {
          alert("请填写否决原因");
        }
      });

      // 返回上一页
      $("#back").click(function () {
        showLoader();
        if ($('#createFlag').val() != '') {
          // 返回库存查看
          window.location = '/oa/contract/getKucun?type=3';
        }
        else {
          // 返回投降待审
          window.location = "0";
        }
      });

      $('#commit').click(function () {
        // alert($("[name=result]:checked").val());
        // alert($.trim($('#remark').val()) == '');
        if ($("[name=result]:checked").val() == 2 && $.trim($('#remark').val()) == '') {
          alert("否决审批，请填写原因。");
        }
        else {
          commit2("surrender", "createSurrenderSp");
        }
      });
    }); // end

    // 回到页面最顶端
    backTop = function () {
      $('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
    };
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="surrender" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>合同投降</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>
    <div data-role="content">
      <table>
        <input type="hidden" id="funId" value="${contract.sid}">
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
          <tr>
            <td>合同号:</td>
            <td style="font-weight:bold;">${contract.contractNo}
          </tr>
          <tr>
            <td>销售人员:</td>
            <td>${contract.areaName}-${contract.salesUser}</td>
          </tr>
          <tr>
            <td>汽贸(客户):</td>
            <td>${contract.companyName}</td>
          </tr>
          <tr>
            <td>联系人:</td>
            <td>${contract.lxrxx}</td>
          </tr>
          <tr>
            <td>库龄:</td>
            <c:set var="tlVar" value=""/>
            <c:if test="${not empty contract.tl}" >
              <c:set var="tlVar" value="/调${contract.tl}天"/>
            </c:if>
            <td><c:out value="预${contract.yl}天/实${contract.sl}天 ${tlVar}"/></td>
          </tr>
          <tr>
            <td>新旧车:</td>
            <td>
              <c:if test="${contract.trans eq 0}">新车</c:if>
              <c:if test="${contract.trans eq 1}">置换</c:if>
            </td>
          </tr>
          <tr>
            <td>挂车样式:</td>
            <td>${contract.n1}</td>
          </tr>
          <tr>
            <td>规格型号:</td>
            <td>${contract.ggxx}</td>
          </tr>
          <tr>
            <td>颜色(车厢/底盘):</td>
            <td>${contract.n2}/${contract.n3}</td>
          </tr>
          <tr class="red">
            <td>定金(元):</td>
            <td>
              <fmt:formatNumber value="${contract.dj}" type="currency"/>
            </td>
          </tr>
          <tr>
            <td>客户返利(元):</td>
            <td><fmt:formatNumber value="${contract.khfl}" type="currency"/><c:if test="${empty contract.khfl}">无</c:if></td>
          </tr>
          <tr>
            <td>个人返利(元):</td>
            <td><fmt:formatNumber value="${contract.grfl}" type="currency"/><c:if test="${empty contract.grfl}">无</c:if></td>
          </tr>
          <tr>
            <td>成交价(元):</td>
            <td><fmt:formatNumber value="${contract.ycjj}" type="currency"/></td>
          </tr>
          <tr>
            <td><span class="red">*</span>投降备注:</td>
            <td>
              <textarea id="reason" name="reason" readonly>${contract.reason}</textarea>
            </td>
          </tr>
          <tr>
            <td colspan="2">客户的《库存告知函》聊天截屏图片：</td>
          </tr>
          <tr>
            <td colspan="2">
              <div style="width: 94%; margin: auto">
                <%--查看图片组件--%>
                <c:import url="../common/showImg.jsp"/>
                <%--查看图片组件结束--%>
              </div>
            </td>
          </tr>
        </table>
        <c:if test="${empty contract}">
        <div>查无资料！</div>
        </c:if>
    </div>

    <label style="width: 94%; margin: auto;"><h3>审批流程：</h3></label>
    <ul data-role="listview" data-theme="a" style="width: 94%; margin: auto">
      <c:forEach var="appPro" items="${appProList}" varStatus="vs">
        <li>
          <%--<a href="#" style="font-size: 1em" >--%>
            <div class="ui-li-thumb">
            </div>
            <fieldset data-role="controlgroup" data-type="horizontal">
              <p style="font-size: 1em">${vs.index + 1}.审批人：<span style="font-weight: bold">
                <c:choose>
                  <c:when test="${empty appPro.spPerson}">${appPro.appUid}</c:when>
                  <c:otherwise>${appPro.spPerson}</c:otherwise>
                </c:choose>
                <%--<c:out value="${appPro.spPerson}" default="${appPro.appUid}" /></span>--%>
              <%--<p style="font-size: 1em">审批结果：--%>
                <c:choose>
                  <c:when test="${empty appPro.result}"><span style="color: blue;font-weight: bold">（待审）</span></c:when>
                  <c:when test="${appPro.result eq 1}"><span style="color: green;font-weight: bold">（同意）</span></c:when>
                  <c:when test="${appPro.result eq 2}"><span style="color: red;font-weight: bold">（否决）</span></c:when>
                </c:choose>
              </p>
              <p style="font-size: 1em">审批意见：${appPro.remark}</p>
              <p style="font-size: 1em">审批时间：<fmt:formatDate value="${appPro.spDate}" pattern="yyyy-MM-dd HH:mm:ss" /></p>
            </fieldset>
          <%--</a>--%>
        </li>
      </c:forEach>
    </ul>

    <!-- 审批片段开始 -->
    <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
      <!-- 是审批人并且状态为我的审批 -->
      <c:if test="${contract.sp}">
        <div class="v-align">合同投降审批</div>
        <label>审批结果：</label>
        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
          <label style="margin-left:5px;padding: 1px 8px;">
            <input type="radio" style="font-size: 10px" name="result" id="result1" value="1" checked><span>同意</span></label>
          <label style="margin-left:5px;padding: 1px 8px;">
            <input type="radio" style="font-size: 10px" name="result" id="result2" value="2"><span>否决</span>
          </label>
        </fieldset>

        <label for="remark">审批意见：</label>
        <textarea rows="1" cols="10" id="remark" name="remark"></textarea>

        <!-- 当前审批流id和合同id -->

        <div style="text-align: center;margin-top:15px;">
          <a href="#" id="commit" data-role="button" data-ajax="false" style="margin:auto;background-color:#3388DC;width:25%">提交</a>
        </div>
      </c:if>
    </div>
    <!-- 审批片段结束-->

    <!-- 页脚b -->
    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" id="back" data-icon="arrow-l">返回</a>
          </li>
          <c:if test="${contract.sp and contract.status eq 0}">
            <li>
              <a href="#overlayPanel" id="sp" data-icon="comment">审批</a>
            </li>
          </c:if>
        </ul>
      </div>
    </div>
    <!-- 页脚e -->
    <%--审批阶段--%>
    <input type="hidden" id="ord" name="ord" value="${contract.spOrd}">
    <%--投降id--%>
    <input type="hidden" id="funId" name="funId" value="${contract.sid}">
    <input type="hidden" id="spId" name="spId" value="${modelId}">
    <input type="hidden" id="createFlag" name="createFlag" value="${createFlag}">
  </form>
</div>
</body>
</html>