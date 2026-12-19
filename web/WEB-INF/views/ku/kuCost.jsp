<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>">
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>--%>

<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>

<script type="text/javascript" src="<c:url value='/js/jquery.fileDownload.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/oa/ku/kuCost.js'/>"></script>
<style type="text/css">
	input:HOVER {
		cursor: pointer;
	}
	.even{background:#D5EBF9;}

	.odd{background:#FFFFEE;}

	.selected{background:#FF9900;}

	table tbody tr:HOVER {
		background:#FFFFEE;
	}
	input[type=text], [type=number], input[type=button], select {
		border:none;
		border:1px solid #95B8E7;
		height: 25px;
		border-radius: 5px
	}
	.kl-title {
		/*float: left;*/
		width: 80%;
		padding: 0;
		margin-left: 16%;
	}
	.kl-title li {
		text-align: left;
		list-style: none;
		height: 35px;
	}
</style>
</head>
<body>
  <form id="form1">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">库存管理 > 库存成本</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
					<c:import url="../main/left.jsp"/>
					<div style="width: 50%; margin:auto;">
						<h1 style="text-align: center;">库存成本分类汇总</h1>
					</div>
          <div class="detail" style="width: 50%">
	          <table id="kuList" style="width: 93%;margin:auto;">
	            <thead>
	             <tr>
	              <td class="vert" width="3%">序号</td>
								<td class="vert" width="5%">一类</td>
	              <td class="vert" width="8%">子类</td>
	              <td class="vert" width="6%">成本</td>
	              <td class="vert" width="6%">合计</td>
	             </tr>
	            </thead>
              <tbody>
							</tbody>
	          </table>
	          <div style="margin-top: 50px;">&nbsp;</div>
        </div>
			</div>
    </div>
  </form>
</body>
</html>