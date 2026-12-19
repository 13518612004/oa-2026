<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%--
  调车明细页面（调车审核）
  20200426 zhangl
--%>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/m_style.css'/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>


  <style type="text/css">
    body {
      font-size: 16px
    }

    .red {
      color: red
    }

    .even {
      background: #E9E9E9;
    }

    input::-webkit-outer-spin-button,
    input::-webkit-inner-spin-button {
    / / chrome -webkit-appearance: none;
      appearance: none;
      margin: 0;
    }

    input::-webkit-inner-spin-button {
      -webkit-appearance: textfield;
    }

    input[type="number"] {
      -moz-appearance: textfield;
    }

  </style>
  <script type="text/javascript">
    $(function () {

      $("tbody tr:even").addClass("even");

      // 提交审批
      $("#commit").click(function () {
        var serId = 0;
        var info = "";
        if (textIsEmpty("spbz")) {
          serId++;
          info += spliceInfo(serId, '审批意见');
        }

        // 提成系数
        if ($('#priceNum').val() == 0) {
          serId++;
          info += spliceInfo(serId, '提成系数');
        }

        // 显示提示信息
        if (info.length > 0) {
          $("#data").html(info);
          $("#info").popup('open');
        }
        else {
          showLoader();
          console.log('提交中');
          $("#id").val($("#id").val().trim());
          commit2("switchDetail", "updateSpSwitch");
        }
      });
    });
    // $ end
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="switchDetail" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#" onclick="backHome()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>调车明细</h1>
      <c:if test="${tcRole and (switchDetail.status eq 1)}">
        <a href="#audit" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">审核</a>
      </c:if>
    </div>

    <!-- 提示信息开始 -->
    <div id="info" data-role="popup">
      <h3>请完善以下数据：</h3>
      <p id="data" style="color:red"></p>
    </div>
    <!-- 提示信息结束 -->

    <%--有审批权限的，才可以审批
        审批模块
    --%>
    <div id="audit" data-role="panel" data-display="push" data-position="right">
      <h3 style="text-align: center">调车审核</h3>

      <label>审批结果：</label>
      <fieldset data-role="controlgroup" data-type="horizontal">
        <label style="margin-left:5px;padding: 1px 8px;">
          <input type="radio" style="font-size:10px" name="status" id="status1" value="2" checked><span>同意</span>
        </label>
        <label style="margin-left:5px;padding: 1px 8px;">
          <%--<input type="radio" style="font-size:10px" name="status" id="status2" value="2"><span>否决</span>--%>
        </label>
      </fieldset>

      <label><span class="red">*</span>审批意见：</label>
      <textarea rows="1" id="spbz" name="spbz"></textarea>
      <a href="#" id="commit" data-role="button">提交</a>
      <div data-role="content" style="border-radius: .3em;border: .08em #DDDDDD solid;color:#3388CC">
        如果有调车内容填写错误或取消调车申请的，暂时联系系统管理员。
      </div>
    </div>

    <p></p>
    <c:if test="${not empty message}"><div data-role="content" class="red">${message}</div></c:if>
    <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
      <tbody>
      <tr>
        <td>调车类型：</td>
        <td>
          <c:choose>
            <c:when test="${switchDetail.type eq 1}">跨区域调已定</c:when>
            <c:when test="${switchDetail.type eq 2}">跨区域调样车</c:when>
            <c:when test="${switchDetail.type eq 3}">本区域调已定</c:when>
            <c:when test="${switchDetail.type eq 4}">本区域调样车</c:when>
          </c:choose>
        </td>
      </tr>
      <tr>
        <td style="width: 40%">合同号：</td>
        <td style="width: 60%">${switchDetail.contractNo}</td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0">销售区域：</div></td>
        <td>
          <div>原：${switchDetail.oldAreaName}</div>
          <div>现：${switchDetail.newAreaName}</div>
        </td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0">客户名称：</div></td>
        <td>
          <div>原：${switchDetail.oldCompanyName}</div>
          <div>现：${switchDetail.newCompanyName}</div>
        </td>
      <tr>
        <td><div data-role="content" style="padding-left: 0">联系人：</div></td>
        <td>
          <div>原：${switchDetail.oldPersonName}</div>
          <div>现：${switchDetail.newPersonName}</div>
        </td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0">个人客户：</div></td>
        <td>
          <div>原：${switchDetail.oldKhmc}-${switchDetail.oldTel}</div>
          <div>现：${switchDetail.newKhmc}-${switchDetail.newTel}</div>
        </td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0">客户定金：</div></td>
        <td>
          <div>原：<fmt:formatNumber type="currency" value="${switchDetail.oldDj}"/><c:if test="${ empty switchDetail.oldDj}">无</c:if></div>
          <div>现：<fmt:formatNumber type="currency" value="${switchDetail.newDj}"/><c:if test="${ empty switchDetail.newDj}">无</c:if></div>
        </td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0">客户返利：</div></td>
        <td>
          <div>原：<fmt:formatNumber type="currency" value="${switchDetail.oldFl}"/><c:if test="${ empty switchDetail.oldFl}">无</c:if></div>
          <div>现：<fmt:formatNumber type="currency" value="${switchDetail.newFl}"/><c:if test="${ empty switchDetail.newFl}">无</c:if></div>
        </td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0">个人返利：</div></td>
        <td>
          <div>原：<fmt:formatNumber type="currency" value="${switchDetail.oldGrfl}"/><c:if test="${ empty switchDetail.oldGrfl}">无</c:if></div>
          <div>现：<fmt:formatNumber type="currency" value="${switchDetail.newGrfl}"/><c:if test="${ empty switchDetail.newGrfl}">无</c:if></div>
        </td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0;color: red">提成系数：（必选）</div></td>
        <td>
          <select id="priceNum" name="priceNum">
            <option value="0">请选择</option>
            <option value="2.5" <c:if test="${switchDetail.priceNum eq 2.5}">selected</c:if>>2.5：加价≥2500元，或返利少返≥2500元</option>
            <option value="2.2" <c:if test="${switchDetail.priceNum eq 2.2}">selected</c:if>>2.2：加价[2000元,2500元)，或返利少返2000元</option>
            <option value="1.9" <c:if test="${switchDetail.priceNum eq 1.9}">selected</c:if>>1.9：价格加价1500元（含）-2000元，或返利少返1500元</option>
            <option value="1.6" <c:if test="${switchDetail.priceNum eq 1.6}">selected</c:if>>1.6：价格加价1000元（含）-1500元，或返利少返1000元</option>
            <option value="1.3" <c:if test="${switchDetail.priceNum eq 1.3}">selected</c:if>>1.3：价格加价500元（含）-1000元，或返利少返500元</option>
            <option value="1.0" <c:if test="${switchDetail.priceNum eq 1.0}">selected</c:if>>1.0：不使用权限</option>
            <option value="0.95" <c:if test="${switchDetail.priceNum eq 0.95}">selected</c:if>>0.95：0＜优惠≤500</option>
            <option value="0.90" <c:if test="${switchDetail.priceNum eq 0.90}">selected</c:if>>0.90：500＜优惠≤1000</option>
            <option value="0.85" <c:if test="${switchDetail.priceNum eq 0.85}">selected</c:if>>0.85：1000＜优惠≤1500</option>
            <option value="0.80" <c:if test="${switchDetail.priceNum eq 0.80}">selected</c:if>>0.80：1500＜优惠≤2000</option>
            <option value="0.70" <c:if test="${switchDetail.priceNum eq 0.70}">selected</c:if>>0.70：2000＜优惠≤3000</option>
            <option value="0.50" <c:if test="${switchDetail.priceNum eq 0.50}">selected</c:if>>0.50：优惠＞3000，或申请底价</option>
          </select>
        </td>
      </tr>
      <tr>
        <td><div data-role="content" style="padding-left: 0">调车备注：</div></td>
        <td>
          <textarea>${switchDetail.bz}</textarea>
        </td>
      </tr>
      <tr>
        <td>提报人员：</td>
        <td>${switchDetail.createName}</td>
      </tr>
      <tr>
        <td>提报日期：</td>
        <td><fmt:formatDate value="${switchDetail.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
      </tr>
      <c:if test="${switchDetail.status eq 2}">
        <tr style="color: blue;border-top: #000 1px solid">
          <td>审批备注：</td>
          <td>${switchDetail.spbz}</td>
        </tr>
      </c:if>
      </tbody>
    </table>

    <input type="hidden" id="id" name="id" value="${switchDetail.id}">
  </form>
</div>
</body>
</html>