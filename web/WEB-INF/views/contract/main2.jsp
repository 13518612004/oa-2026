<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/mstyle.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css"></link>

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/echarts.min.js'/>"></script>
  <style type="text/css">

    table {
      margin: 20px; /* 外边距50px */
      border-collapse: collapse; /* 合并为单一的边框线 */
    }

    table tr {
      height: 35px;
    }

    table tr td {
      vertical-align: middle;
      padding: 10px;
      border: 1px solid #95D2FF;
    }

    table tr:HOVER {
      background: #FFFFEE;
    }

    #sortName:HOVER {
      cursor: pointer;
    }

    input:HOVER {
      cursor: pointer;
    }

    .carType {
      list-style-type: demical;
    }

    select {
      border-radius: 3px;
      text-align: center;
      text-align-last: center;
    }

    input {
      border-radius: 3px;
    }
  </style>
  <script type="text/javascript">
      $(function () {
          $("tbody tr:even").addClass("even");

          $("#salesStatus").change(function () {
              commit("areaStock", "getAreaStock");
          });


      });


  </script>
</head>
<body style="text-align:center">
<form id="contract">


  <!-- 弹窗 -->
  <a href="#myPop" data-position-to="window" data-rel="popup" data-inline="true"
     class="ui-btn ui-btn-inline ui-corner-all">显示弹框</a>

  <div data-role="popup" id="myPop" data-dismissible="false" data-transition="slideup" data-overlay-theme="b">
    <!-- flip flow pop slide-->
    <!--      <a href="#" data-rel="back" class="ui-btn ui-btn-inline  ui-corner-all ui-btn-icon-notext ui-btn-left ui-icon-delete"></a> -->

    <div data-role="header"><h1>温馨提示</h1></div>
    <div data-role="main" class="ui-content">
      <h3>您确定要返回主页吗？</h3>
      <p style="color:red;float:right;margin-right:20px">返回本页数据会丢失！！！ </p>
    </div>
    <div class="ui-grid-a" style="width: 100%">
      <div class="ui-block-a" style="width:50%;text-align:center;">
        <a data-rel="back" class="ui-btn ui-btn-inline ui-corner-all">取消</a>
      </div>
      <div class="ui-block-b" style="width:50%;text-align:center;">
        <a data-rel="" class="ui-btn ui-btn-inline">确定</a>
      </div>
    </div>
  </div>
  <!-- 弹窗结束 -->


  <div class="main">
    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align: left;" class="grad">销售管理 > 新增合同 </p>
    </div>
    <div id="message" class="msg">${message}</div>
    <div>
      <li>合同添加</li>
      <li>合同列表</li>
    </div>
    <div style="margin-top: 10px">
      <div style="text-align:center;margin:0 auto;">
        <div style="font-size: 1em;font-weight: bold;">首达汽车定车合同</div>
        <div>
          <label>销售类型：</label>
          <select id="salesStatus" name="salesStatus" style="width:90px">
            <option value="0" <c:if test="${param.salesStatus eq 0}">selected</c:if>>已售</option>
            <option value="1" <c:if test="${param.salesStatus eq 1}">selected</c:if>>样车</option>
          </select>
        </div>
        <div class="detail">
          <div style="width:95%;border: 1px solid #999888;margin-top:10px;margin:0 auto">
            <div id="container" style="display:table-cell;height:300px;width:900px;"></div>
            <div id="container2" style="display:table-cell;height:300px;width:900px;"></div>
          </div>
          <div style="margin-top:10px;">
            <table style="width:95%;min-width:800px;margin:auto;">
              <tr>
                <td class="vert">序号</td>
                <td class="vert">销售区域</td>
                <td class="vert">≤7天</td>
                <td class="vert">8-20天</td>
                <td class="vert">21-30天</td>
                <td class="vert">31-60天</td>
                <td class="vert">60天以上</td>
                <td class="vert" style="font-weight: bold;">汇总</td>
              </tr>
            </table>
          </div>
        </div>
      </div>
    </div>
  </div>

  <table data-role="table" class="ui-responsive" id="myTable">  <!-- class="ui-responsive"  -->
    <thead>
    <tr>
      <th style="text-align:center;width: 50%">选项</th>
      <th style="text-align:center;width: 50%">明细</th>
    </tr>
    </thead>
    <tbody>
    <tr>
      <td style="text-align: center;border: 1px solid red"><label>客户名称</label></td>
      <td style="text-align: left;border: 1px solid blue">
        <select id="dd"> <!-- style="height:10px;width: 20px;font-size: .9em" -->
          <option>张三</option>
          <option>李四</option>
          <option>王无</option>
        </select>
      </td>
    </tr>
    <tr>
      <td style="text-align: center;border: 1px solid red">
        <div data-role="fieldcontain">
          <label for="switch">切换开关：</label>
          <select name="switch" id="switch" data-role="slider">
            <option value="0">内</option>
            <option value="1" selected="selected">外</option>
          </select>
        </div>
      </td>
      <td style="text-align: left;border: 1px solid blue">
        <fieldset data-role="fieldcontain">
          <label for="day">选择天</label>
          <select name="day" id="day">
            <option value="mon">星期一</option>
            <option value="tue">星期二</option>
            <option value="wed">星期三</option>
            <option value="thu">星期四</option>
            <option value="fri">星期五</option>
            <option value="sat">星期六</option>
            <option value="sun">星期日</option>
          </select>
        </fieldset>
      </td>
    </tr>
    </tbody>
  </table>
</form>
</body>
</html>