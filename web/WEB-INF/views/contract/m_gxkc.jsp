<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%-- 共享库存 --%>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css"></link>

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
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

    .htlb {
      cursor: pointer;
      display: inline-block;
      width: 100%;
    }

    .htlb:hover {
      background: #E3F2BB;
    }

    /*文本居中*/
    .tc {
      text-align: center;
    }
  </style>
  <script type="text/javascript">
      $(function () {

          // 引入日历盒
          $("#dateBox").DateTimePicker();

          // 隔行变色
          $("tbody tr:even").addClass("even");

          $("#home").click(function () {
              $("body").mLoading();
              window.location = "/oa/contract/init";
          });

          $("#toTop").click(function () {
              backTop();
          });

          // 返回上次点击位置
          if ($("#listId").val() != '') {
              backTo($("#listId").val());
          }

          // 获取库存列表
          // var list = {"customerId" : customerId};
          $.ajax({
              type: 'POST',
              url: 'getAreas',
              contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
              traditional: true, //传统的方式来序列化数据
              // data: JSON.stringify(list),
              success: function (result) {
                  var index;
                  for(index in result) {
                     $("#area").append("<option value='"+result[index].ord+"'>" + result[index].sort1 + "</option>"); // + "-" +result[index].ord
                  }

                  //var a = ("${param.area}" == "") ? "1015" : "${param.area}";

                  $("#area").val(("${param.area}" == "") ? "1015" : "${param.area}");
                   $("#area").change();
                  //$("#area option:selected").text($("#area option:selected").text());
                  //alert($("#area option:selected").text());
              }
          });
      });

      // 合同详情
      htDetail = function (id, contractNo) {

          if ($.trim(id) == '0') {
              $("#msg").html("系统中没有合同（" + contractNo + "）的数据！");
              $("#showMsg").click();

          }

          // showLoader();
          // $("#conListId").val(id);
          // commit2("gxkc", "getContractDetail");
      };

      // 检索请求
      quyerHtList = function () {
          if ($("#area").val() == "1015") {
              $("#area").val("");
          }
          commit2("gxkc", "getGxkc");
      }
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="gxkc" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1 style="color:#FF0000">共享库存>60天</h1>

      <a href="#searchPanel" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">检索</a>
    </div>

    <div data-role="panel" id="searchPanel" data-display="push" data-position="right" data-position-fixed="true">
      <!-- 			  <h5 style="text-align:center;">检索条件</h5> -->
      <div class="ui-filterable">
        <label for="typeName">车型：</label>
        <input id="typeName" name="typeName" data-type="search" placeholder="模糊检索条件" value="${param.typeName}">
      </div>
      <div class="ui-filterable"><label for="area">区域：</label>
        <select id="area" name="area"></select>
      </div>

      <div style="text-align:center; width:100%;">
        <a href="#" onclick="quyerHtList()" data-role="button" data-icon="search" data-inline="true" style="width:50px">检索</a>
      </div>
    </div>

    <a href="#mypop" id="showMsg" style="display:none;" data-rel="popup" data-position-to="window"></a>
    <div data-role="popup" id="mypop" class="ui-content" data-transition="slideup" data-overlay-theme="b">
      <p id="msg" style="color:red">系统中没有合同明细数据！</p>
    </div>

    <div data-role="content">
      <c:if test="${not empty requestScope.gxkcList}">
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable" style="margin-top:5px">
          <tbody>
          <c:forEach items="${requestScope.gxkcList}" var="cont" varStatus="status">
            <tr id="${cont.listId}">
              <td>
                <div style="width: 100%" class="htlb">
                     <%--onclick="htDetail(${cont.listId}, ${cont.contractNo})"--%>
                  <span>${status.index+1}.</span>
                  <span style="margin-top:1px">合同号:${cont.contractNo}
                    <c:if test="${not empty cont.version}"><span
                          style="color:#FFA500">(v${cont.version})</span></c:if>
                  </span>
                  <span style="float:right;">${cont.areaName}</span>
                </div>
                <div style="width: 100%">
                  <span>${cont.typeName}</span>
                  <span style="float:right;"><c:out value="${cont.salesUser}" default="无数据"/> </span>
                </div>
                <div style="width: 100%;padding: 0px">
                  <c:if test="${cont.trans eq 0}"><span style="border-right: orange 2px solid">新车&nbsp;</span></c:if>
                  <c:if test="${cont.trans eq 1}"><span style="color: #FF3F42;border-right: orange 2px solid">置换&nbsp;</span></c:if>

                  <c:if test="${cont.salesStatus eq 0}"><span style="border-right: orange 2px solid">已定&nbsp;</span></c:if>
                  <c:if test="${cont.salesStatus eq 1}"><span style="color: #FF3F42;border-right: orange 2px solid">样车&nbsp;</span></c:if>
                  <span><c:out value="${cont.companyName}" default="无数据"></c:out></span>
                  <span style="float:right;text-shadow:none;border-radius: 3px
                  <c:choose>
                  <c:when test='${cont.kuling le 7}'>;background:green;color: #fff;
                    <c:set var="one" value="${one+1}"/>
                  </c:when>
                  <c:when test="${cont.kuling ge 8 and cont.kuling le 20}">;background:#ABDBFF;color: #fff;
                    <c:set var="two" value="${two+1}"/>
                  </c:when>
                  <c:when test="${cont.kuling ge 21 and cont.kuling le 30}">;background:orange;color: #fff;
                    <c:set var="three" value="${three+1}"/>
                  </c:when>
                  <c:when test="${cont.kuling ge 31 and cont.kuling le 60}">;background:yellow;color: #000;
                    <c:set var="four" value="${four+1}"/>
                  </c:when>
                  <c:when test="${cont.kuling gt 60}">;background:red;color: #fff;
                    <c:set var="five" value="${five+1}"/>
                  </c:when>
                  </c:choose>
                          ">入库:
                      <fmt:formatDate value="${cont.kuinDate}" pattern="MM-dd"/>
                      (${cont.kuling}天)
                  </span>
                </div>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </c:if>
      <c:if test="${empty requestScope.gxkcList}">
        <div>查无资料！</div>
      </c:if>
    </div>

    <%--footer --%>
    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" onclick="backTop()" data-icon="arrow-u"></a>
          </li>
          <li>
            <a href="#" onclick="window.location='init'" data-icon="home"></a>
          </li>
        </ul>
      </div>
    </div>

    <%-- 用于返回铆钉标识 --%>
    <input type="hidden" id="listId" value="${param.conListId}">
    <!-- 合同列表id -->
    <input type="hidden" id="conListId" name="conListId">
    <!-- 查看状态 0：待审批 -1：审批不过 1：审批通过 -->
    <input type="hidden" id="ckType" value="${param.status}">
    <!-- 类型 -->
    <input type="hidden" id="type" name="type" value="${param.type}">
    <%-- 权限状态 --%>
    <input type="hidden" id="status" name="status" value="${param.status}">
    <%-- 权限状态 --%>
    <input type="hidden" id="paramArea" value="${param.area}">
  </form>
  <div id="dateBox"></div>
</div>
</body>
</html>