<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/task.js'/>"></script>
  <style type="text/css">
    input:HOVER {
      cursor: pointer;
    }
    /* FFF38F */
    .even {
      background: #D5EBF9;
    }

    .odd {
      background: #FFFFEE;
    }

    .selected {
      background: #FF9900;
    }

    table tr:HOVER {
      background: #FFFFEE;
    }

    .table tr:hover {
      background: #fff;
    }
    .table tr td {
      background: #fff;
      border: 0;
    }
    input[type=text], input[type=number], input[type=button] {
      border:none;
      border:1px solid #95B8E7;
      height: 25px;
      border-radius: 5px
    }
  </style>
  <script type="text/javascript">
    $(function() {
      jeDate("#yearMonth",{isinitVal:true, format: "YYYY-MM"});
      $("tr:odd").addClass("even");
      f('${requestScope.process}');
      $('#geData').click(function () {
        commit("processMonthly", "updateMcost");
      });
    });
  </script>
</head>
<body>
<form id="processMonthly">
  <div class="main">
    <c:import url='../main/top.jsp' />
    <div style="width: 100%; text-align: center; margin: auto;">
      <p style="text-align: left;" class="grad">生产管理 > 新增工序月报</p>
    </div>
    <div id="message" style="color: red; margin: 0 auto;">${message}</div>
    <div style="margin-top: 3px;">
      <c:import url="../main/left.jsp"/>
      <c:if test="${flag ne 1}">
        <div>
          <table class="table" style="margin: 0 auto;border: 1px">
            <tr>
              <td style="border: 0px">报产年月：</td>
              <td style="border: 0px">
                <input class="text" type="text" id="yearMonth" name="yearMonth"
                       value="${yearMonth}" readonly="readonly">
              </td>
              <td>
                <input type="button" id="commit" name="commit" value="提交">
                <c:if test="${gate.ord eq 63}">
                  <input type="button" id="geData" name="geData" value="生成数据" style="margin-left: 40px">
                </c:if>
              </td>
            </tr>
          </table>
        </div>
      </c:if>
      <%--<div class="detail"></div>--%>
      <div style="margin-left:115px;margin-top:100px;">
        <div id="sb" style="float: left;display: inline-block;width: 30%;"></div>
        <div id="md" style="float: left;display: inline-block;width: 69%;"></div>
      </div>
    </div>
  </div>
</form>
</body>
</html>