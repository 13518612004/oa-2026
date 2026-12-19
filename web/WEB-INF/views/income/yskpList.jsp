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

    input[type="text"]:focus {
      outline: none;  /* 关掉原生焦点黑框 */
      /* 如果你想要自己统一的边框，可以在这里定义border */
      /* border:1px solid #999; */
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
    .my_td {
      border: 1px;
      width: 250px
    }
    .my_text {
      text-align: left;
      width:150px;
    }
  </style>
  <script type="text/javascript">

    //冻结table的表头
    function fixupFirstRow(tab) {
      var div=tab.parentNode;

      if(div.className.toLowerCase() === "detail"){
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

      jeDate("#wjBegin", {format: "YYYY-MM-DD"});
      jeDate("#wjEnd", {format: "YYYY-MM-DD"});
      jeDate("#jsBegin", {format: "YYYY-MM-DD"});
      jeDate("#jsEnd", {format: "YYYY-MM-DD"});
      jeDate("#kpBegin", {format: "YYYY-MM-DD"});
      jeDate("#kpEnd", {format: "YYYY-MM-DD"});

      $("tbody tr:odd").addClass("even");
      // onFocus("company");

      //查看进度明细
      $("a.findJs").click(function () {
        var top = (screen.availHeight - 600) / 2;
        var left = (screen.availWidth - 1400) / 2;
        var contractId = $(this).attr("val");
        window.open("queryForJs?contractNo=" + contractId, "合同结算",
            "height=800,width=1400,top=" + top + ",left=" + left + ",toolbar=no,menubar=no,scrollbars=no, resizable=no,location=no, status=no");
      });

      $('#query').click(function () {
        commit("ysList", "contJsKp");
      });
    });

    function queryDetail(contractNo) {
      var top = (screen.availHeight - 600) / 2;
      var left = (screen.availWidth - 1400) / 2;
      var win = window.open("queryJsDetials?contractNo=" + contractNo, "结算明细",
          "height=860,width=1400,top=" + top + ",left=" + left + ",toolbar=no,menubar=no,scrollbars=no, resizable=no,location=no, status=no");
    }
  </script>
</head>
<body>
<form id="ysList">
  <div class="main">
    <c:import url='../main/top.jsp'/>
    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align: left;" class="grad">财务管理 > 结算列表</p>
    </div>
    <div id="message" class="msg">${message}</div>
    <div style="margin-top: 3px;">
      <c:import url="../main/left.jsp"/>
      <div>
        <table style="margin: 0 auto;">
          <thead>
          <tr>
            <td class="my_td">合同号：
              <input type="text" name="contractNo" class="my_text" value='<c:out value="${param.contractNo}" default="${year}"/>'>
            </td>
            <td class="my_td">
              开票名：<input type="text" name="title" class="my_text" value='${param.title}'>
            </td>
            <td class="my_td">完结状态：
              <select id="wj" name="wj" class="text">
                <option <c:if test="${param.wj eq 0}">selected</c:if> value="0">请选择</option>
                <option <c:if test="${param.wj eq 1}">selected</c:if> value="1">已完结</option>
                <option <c:if test="${param.wj eq 2 or empty param.wj}">selected</c:if> value="2">未完结</option>
              </select>
            </td>
            <td class="my_td">
              结算日期：
              <input class="text" type="text" id="jsBegin" name="jsBegin" style="width:70px;"
                     value="${param.jsBegin}" readonly="readonly">~
              <input type="text" class="text" id="jsEnd" name="jsEnd" style="width:70px;" readonly="readonly" value="${param.jsEnd}">
            </td>
            <td class="my_td"></td>
          </tr>
          <tr>
            <td class="my_td">客户名：
              <input class="my_text" type="text" id="companyName" name="companyName" style="text-align: left;width:150px;" value="${param.companyName}">
            </td>
            <td class="my_td">
              转账人：<input type="text" class="my_text" name="zzr" value='${param.zzr}'>
            </td>
            <td class="my_td">
              完结日期：
              <input class="text" type="text" id="wjBegin" name="wjBegin" style="width:70px;"
                     value="${param.wjBegin}" readonly="readonly">~
              <input type="text" class="text" id="wjEnd" name="wjEnd" style="width:70px;" readonly="readonly" value="${param.wjEnd}">
            </td>
            <td class="my_td">
              开票日期：
              <input class="text" type="text" id="kpBegin" name="kpBegin" style="width:70px;"
                     value="${param.kpBegin}" readonly="readonly">~
              <input type="text" class="text" id="kpEnd" name="kpEnd" style="width:70px;" readonly="readonly" value="${param.kpEnd}">
            </td>
            <td style="border: 1px" align="center"><input type="button" id="query" name="query" value="查询">
            </td>
          </tr>
          </thead>
        </table>
      </div>
      <%--<div id="total" style="width: 70%;text-align: left;padding-left: 9%"></div>--%>
      <div class="detail">
        <table id="dataGrid" style="width: 97%;margin:auto;">
          <thead>
          <tr class="vert">
            <td align="center" width="3%">序号</td>
            <td align="center" width="5%">合同号</td>
            <td align="center" width="5%">状态</td>
            <td align="center" width="8%">车型</td>
            <td align="center" width="8%">客户名</td>
            <td align="center" width="4%">成交价</td>
            <%--<td align="center" width="4%">返利</td>--%>
            <td align="center" width="4%">定金</td>
            <td align="center" width="4%">应收</td>
            <td align="center" width="4%">实收</td>
            <td align="center" width="4%">多打款</td>
            <td align="center" width="5%">结算日期</td>
            <td align="center" width="6%">开票名</td>
            <td align="center" width="4%">开票额</td>
            <td align="center" width="5%">开票类型</td>
            <td align="center" width="5%">开票日期</td>
            <td align="center" width="5%">完结日期</td>
          </tr>
          </thead>
          <%--<tbody>--%>
          <c:forEach var="cont" items="${requestScope.contList}" varStatus="status">
            <tr>
              <td align="center">${status.index+1}</td>
              <td align="center">${cont.contractNo}</td>
              <td align="center">
                <c:choose>
                  <c:when test="${cont.salesStatus eq 0}">已定</c:when>
                  <c:when test="${cont.salesStatus eq 1}">样车</c:when>
                </c:choose>
                <c:choose>
                  <c:when test="${cont.trans eq 0}">（新）</c:when>
                  <c:when test="${cont.trans eq 1}">（旧）</c:when>
                </c:choose>
              </td>
              <td>${cont.carType}</td>
              <td>${cont.company}</td>
              <td align="right"><fmt:formatNumber value="${cont.cjj}" type="currency" currencySymbol="￥" /></td>
              <%--<td align="right"><fmt:formatNumber value="${(empty cont.khfl) ? 0 : cont.khfl}" type="currency" currencySymbol="￥" />
                <c:if test="${cont.grfl > 0}"><br><fmt:formatNumber value="${empty cont.grfl ? 0 : cont.grfl}" type="currency" currencySymbol="￥" /></c:if>
              </td>--%>
              <td align="right"><fmt:formatNumber value="${empty cont.dj ? 0 : cont.dj}" type="currency" currencySymbol="￥" /></td>
              <%--<td align="right"><fmt:formatNumber value="${cont.ysje}" type="currency" currencySymbol="￥" /></td>--%>
              <td align="right"><fmt:formatNumber value="${empty cont.ssje ? (cont.cjj- cont.khfl-cont.khfl-cont.dj): cont.ssje}" type="currency" currencySymbol="￥" /></td>
              <td align="right">
                <c:choose>
                  <c:when test="${not empty cont.ssje}"><a onclick="queryDetail('${cont.contractNo}')"><fmt:formatNumber value="${cont.ssje}" type="currency" currencySymbol="￥" /></a></c:when>
                  <c:when test="${cont.wj ne 1}"><div style="text-align: center"><a class="findJs" href="#" val="${cont.contractNo}">结算</a></div></c:when>
                </c:choose>
              </td>
              <td align="right">
                <c:choose>
                  <c:when test="${not empty cont.dsje and cont.dsje < 0}">
                    <span class="rdd">
                      <fmt:formatNumber value="${empty cont.dsje ? 0 : cont.dsje}" type="currency" currencySymbol="￥" />
                    </span>
                  </c:when>
                  <c:otherwise><fmt:formatNumber value="${empty cont.dsje ? 0 : cont.dsje}" type="currency" currencySymbol="￥" /></c:otherwise>
                </c:choose>
              </td>
              <td align="center"><fmt:formatDate value="${cont.jsDate}" pattern="yyyy-MM-dd"/></td>
              <td>${cont.title}</td>
              <td align="right"><fmt:formatNumber value="${cont.taxAmount}" type="currency" currencySymbol="￥" /></td>
              <td>
                <c:choose>
                  <c:when test="${cont.type1 eq 1}">上户</c:when>
                  <c:when test="${cont.type1 eq 2}">增值</c:when>
                </c:choose>
                <c:choose>
                  <c:when test="${cont.nature eq 1}">（正常）</c:when>
                  <c:when test="${cont.nature eq 2}">（提前）</c:when>
                </c:choose>
              </td>
              <td align="center"><fmt:formatDate value="${cont.invoiceDate}" pattern="yyyy-MM-dd"/></td>
              <td align="center">
                <c:choose>
                  <c:when test="${cont.wj eq 1}"><span style="color: green"><fmt:formatDate value="${cont.wj_date}" pattern="yyyy-MM-dd"/></span>
                  </c:when>
                  <c:when test="${cont.jsType ne 1}">无需开票</c:when>
                  <c:otherwise>
                    <c:if test="${empty cont.ssje}"><span style="color: #ff5404;">未结算</span></c:if>
                    <c:if test="${empty cont.title}"><span style="color: #b31a06;">未开票</span></c:if>
                  </c:otherwise>
              </c:choose>
              </td>
            </tr>
          </c:forEach>
          <%--</tbody>--%>
        </table>
        <div style="margin-top: 40px;">&nbsp;</div>

        <%--<input type="hidden" id="contractNo" name="contractNo">--%>

      </div>
    </div>
  </div>
</form>
</body>
</html>
