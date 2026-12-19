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
  <script type="text/javascript" src="<c:url value='/js/echarts.min.5.3.2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/task.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/taskChart.js'/>"></script>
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
    input[type=text], input[type=number], input[type=button], select {
      border:none;
      border:1px solid #95B8E7;
      height: 25px;
      border-radius: 5px
    }
  </style>
  <script type="text/javascript">
    $(function() {
      $('#year').change(function () {
        getMcostBI();
      });
      getMcostBI();
    });
  </script>
</head>
<body>
<form id="processMonthly">
  <div class="main">
    <c:import url='../main/top.jsp' />
    <div style="width: 100%; text-align: center; margin: auto;">
      <p style="text-align: left;" class="grad">财务管理 > 单台成本</p>
    </div>
    <div id="message" style="color: red; margin: 0 auto;">${message}</div>
    <div style="margin-top: 3px;background: #F1F3F4;">
      <c:import url="../main/left.jsp"/>
      <div style="text-align: right;margin-right: 5%;padding-top: 10px"><span style="font-family: '微软雅黑';font-weight: bold;font-size: 18px">年份：</span>
        <select id="year" name="year">
          <option value="2023" selected>2023</option>
          <option value="2022" selected>2022</option>
        </select>
      </div>
      <div>
        <div style="margin-left:150px;width:90%;height:40%;text-align: left;" class="costBi">
          <div id="processMcost" style="float: left;height: 100%;width: 60%;display: inline-block;"></div>
          <div id="processMcostMonth" style="float: left;height: 100%;width: 39.5%;display: inline-block;"></div>
        </div>
        <div style="margin-left:150px;margin-top: 20px;width:90%;height:40%;text-align: left;" class="costBi">
          <div id="processMcost11" style="float: left;height: 100%;width: 60%;display: inline-block;">
            <p style="font-family: '微软雅黑';font-size: 18px;font-weight: bold;"></p>
            <table id="tb" style="width: 99%;margin-left: 0;text-align: center;display: none"></table>
          </div>
          <div id="yearAvg" style="float: left;height: 100%;width: 39.5%;display: inline-block;"></div>
        </div>
      </div>
    </div>
  </div>
</form>
</body>
</html>