<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css"></link>--%>
  <link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
  <script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <style type="text/css">

    #sortName:HOVER {
      cursor: pointer;
    }

    #updateMod {

      width: 300px;
      height: 200px;
      text-align: center;
      /* 	position:absolute; */
      background-color: #FEDB01;
      display: none
    }

    input[type=text], input[type=number], input[type=button], select {
      border: none;
      border: 1px solid #95B8E7;
      height: 25px;
      border-radius: 5px
    }
  </style>
  <script type="text/javascript">
      $(function () {
          $("tbody tr:even").addClass("even");
          $("tbody tr:selected").addClass("selected");
          $("tbody tr:hover").addClass("hover");
          jeDate("#yearMonth", {format: "YYYY-MM", isinitVal: true});

          // 点击上传按钮
          $("#add").click(function () {

              var top = (document.body.clientHeight - 200) / 2;
              var left = (document.body.clientWidth - 300) / 2;

              $("#updateMod").css("top", top + "px");
              $("#updateMod").css("left", left + "px");
              $("#updateMod").show(500);
          });

          // 关闭上传组件
          $("#shutdown").click(function () {

              $("#updateMod").hide(700);
          });

          var uploading = false;

          $("#salaryFileBt").click(function () {

              var a = String();

              if (uploading) {
                  alert("文件正在上传中，请稍候");
                  return false;
              }

              var filePath = $("#salaryFile").val();
              var extStart = filePath.lastIndexOf(".");
              var ext = filePath.substring(extStart, filePath.length).toUpperCase();

              if (ext != ".XLS") {

                  alert("请上传格式为.XLS的文件");
                  return false;
              }

              // 显示图片
              $("#logo").show();

              var formData = new FormData($('#listForm')[0]); //$('#listForm')[0]
              $.ajax({
                  url: "<c:url value='upload'/>",
                  type: 'POST',
                  data: formData,
                  cache: false,
                  processData: false,
                  contentType: false,
                  dataType: "json",
                  beforeSend: function () {
                      uploading = true;
                  },
                  success: function (data) {
                      if (data.msg != "") {
                          $("#logo").hide();
                          $("#shutdown").click();
                          alert(data.msg);
                          commit("listForm", "query");
                      } else {
                          //showError(data.msg);
                          alert("上传失败");
                      }
                      uploading = false;
                  }
              });
          });

          $("#query").click(function () {
              $("#listForm").attr("enctype", "application/x-www-form-urlencoded");
              commit("listForm", "query");
          });


          $("#download").click(function () {

              var $eleForm = $("<form method='get'></form>");
              $eleForm.attr("action", 'download?fileName=' + fileName);
              $(document.body).append($eleForm);
              //提交表单，实现下载  
              $eleForm.submit();
          });
      });

      // 下载文件
      function downloadFile(fileName) {
          window.open('download?fileName=' + fileName, '_black');
// 		window.open('download?fileName=' + fileName,'','height=200, width=400, top=265,left=645,' 
// 				+ 'toolbar=no, menubar=no, scrollbars=no, resizable=no,location=no, status=no');
// 		alert("开始提交");
// 		 var $eleForm = $("<form method='get'></form>");  
// 		       $eleForm.attr("action",'download?fileName=' + fileName);
// 		       $("body").append($eleForm);  
// 		       //提交表单，实现下载  
// 		       $eleForm.submit();
      }
  </script>
</head>
<body>
<form id="listForm" enctype="multipart/form-data">
  <div class="main">
    <c:import url='../main/top.jsp'/>
    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align:left;" class="grad">工资列表 > 列表明细</p>
    </div>
    <div style="margin-top: 10px;width: 100%">
      <div style="margin-top: 3px;">
        <c:import url="../main/left.jsp"/>
        <div style="padding:5px; float: left">
          查询年月：
          <input type="text" id="yearMonth" name="yearMonth" class="text" readonly="readonly"
                 value="${param.yearMonth}">
          <input type="button" id="query" value="查询">
          <input type="button" style="margin-right: 50px" id="add" value="点击上传"/>
        </div>
        <table style="width: 90%;margin:auto;">
          <tr>
            <td style="width:10%;text-align:center;font-weight:bold;" class="vert">序号</td>
            <td style="width:20%;text-align:center;font-weight:bold;" class="vert">总工资表</td>
            <td style="width:20%;text-align:center;font-weight:bold;" class="vert">工资明细下载</td>
            <td style="width:15%;text-align:center;font-weight:bold;" class="vert">上传人员</td>
            <td style="width:15%;text-align:center;font-weight:bold;" class="vert">上传日期</td>
          </tr>

          <c:choose>
            <c:when test="${!empty salaries}">
              <c:forEach items="${salaries}" var="salaryMap" varStatus="status">
                <tr>
                  <td style="text-align:center;">
                      ${status.index+1}
                  </td>
                  <td align="center">
                    <a href="javascrip:void(0)" onclick="downloadFile('${salaryMap.salary.fileName}')" target="_self">
                      <c:out value="${salaryMap.salary.fileName}"/></a>
                  </td>
                  <td align="center">
                    <c:if test="${!empty salaryMap.salaryList}">
                      <c:forEach items="${salaryMap.salaryList}" var="salaryList">
                        <a href="javascrip:void(0)" onclick="downloadFile('${salaryList.fileName}')" target="_self">
                          <c:out value="${fn:substring(salaryList.fileName, 0, 4)}"/></a>
                        &nbsp;&nbsp;
                      </c:forEach>
                    </c:if>
                  </td>
                  <td align="center">${salaryMap.salary.createUser}</td>
                  <td align="center"><fmt:formatDate value="${salaryMap.salary.createDate}"
                                                     pattern="yyyy-MM-dd HH:mm:ss"/></td>
                </tr>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <c:if test="${!empty param.flag}">
                <tr>
                  <td colspan="20">查无资料！</td>
                </tr>
              </c:if>
            </c:otherwise>
          </c:choose>
        </table>
      </div>

      <div id="updateMod" style="margin:0px auto;position: fixed;z-index: 999;border-radius: 5px">
        <img id="shutdown" title="关闭" style="float:right;cursor: pointer;width: 24px;height: 24px"  src="/oa/img/close.png">
        <%--<a id="shutdown" href="#" style="float:right;">关闭</a>--%>
        <div style="margin:20px auto;">
          <div>
            <div id="loadImg">
              <img id="logo" style="display: none" src='<c:out value="/oa/img/loading.gif"/>' draggable="false">
              <div id="licenseBox" style="margin-top:20px;text-align: center;border-radius: 3px">
                <span style="padding: 10px;height:30px;font-weight:bold;">点击我上传工资表</span>
                <input type="file" id="salaryFile" name="file" style="padding:20px 60px;height:60px;width:300px"
                       accept=".xls">
              </div>
            </div>
          </div>
          <div>
            <button id="salaryFileBt" style="margin-top:10px;border-radius: 5px" type="button">点击上传</button>
          </div>
        </div>
      </div>

    </div>
    <input type="hidden" id="flag" name="flag" value="1">
    <c:import url='../main/foot.jsp'/>
  </div>
</form>
</body>
</html>