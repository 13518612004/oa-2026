<%--
  Created by IntelliJ IDEA.
  User: zhl
  Date: 2024/6/25
  Time: 11:35
  录入质检结果.
--%>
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
  <%--<jsp:useBean id="now" class="java.util.Date" scope="page"/>--%>
    <%--<c:set var="date" value="${now}"/>--%>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/quality/create.js'/>"></script>
  <style type="text/css">
    body {
      font-size: 16px
    }

    .even {
      background: #E9E9E9;
    }

    /*D5EBF9*/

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

    .ysInput {
      width: 4em;
      float: right;
      border: #DDDDDD .0625em solid;
      border-radius: .5em;
      text-align: right;
    }

    .red {
      color: red
    }
    label {
      margin-left:.1em;
      padding: .1em .2em;
    }

    * { touch-action: pan-y; }
  </style>
  <script type="text/javascript">
    $(function () {
      $("#home").click(function () {
        window.location = "/oa/contract/init";
      });

      // 返回上一页
      $("#back").click(function () {
        showLoader();
        commit2("quality", "/oa/contract/getContractDetail");// 返回上一页
      });
    });

  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="quality" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#" id="home" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>过程检验登记</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>
    <div data-role="content" id="content">
      <table data-role="table" data-mode="" class="ui-responsive" id="myTable2">
        <tr>
          <td>合同号：${contract.conNo}</td>
        </tr>
        <tr>
          <td>车样式：${contract.gcysName}</td>
        </tr>
      </table>
      <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
      </table>

      <div id="caokong" class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
        <div class="ui-block-a" style="width:50%;border-radius: 5px;">
          <input type="button" name="commit" id="zc" value="暂存">
        </div>
        <div class="ui-block-b" style="width:50%;border-radius: 5px;">
          <input type="button" name="commit" id="tj" value="提交">
        </div>
      </div>



    </div>

    <input type="hidden" id="qualityData" name="qualityData">
    <input type="hidden" id="contractId" name="contractId" value="${contract.contractId}">
    <input type="hidden" id="conListId" name="conListId" value="${contract.conListId}">
    <input type="hidden" id="type" name="type" value="${contract.type}">
    <%--明细状态--%>
    <input type="hidden" id="status" name="status" value="${contract.status}">
    <%--合同状态--%>
    <input type="hidden" id="cstatus" name="cstatus" value="${contract.cstatus}">
    <input type="hidden" id="typeId" name="typeId" value="${contract.typeId}">
    <input type="hidden" id="companyId" name="companyId" value="${contract.companyId}">
    <input type="hidden" id="trans" name="trans" value="${contract.trans}">
    <input type="hidden" id="salesStatus" name="salesStatus" value="${contract.salesStatus}">
    <input type="hidden" id="version" name="version" value="${contract.version}">
    <input type="hidden" id="person" name="person" value="${contract.person}">
    <input type="hidden" id="contractNo" name="contractNo" value="${param.contractNo}">
    <input type="hidden" id="gcysName" name="gcysName" value="${contract.gcysName}">
    <input type="hidden" id="qualityJd" name="qualityJd" value="${contract.qualityJd}">
    <input type="hidden" id="finalQuality" name="finalQuality" value="${contract.finalQuality}">

    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" id="back" data-icon="arrow-l">返回</a>
          </li>
        </ul>
      </div>
    </div>
  </form>
</div>
</body>
</html>
