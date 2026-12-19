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
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/oa/ku/stock.js'/>"></script>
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
<script type="text/javascript">
  var setting = {
    check:{
      enable: true
    },
    data: {
      simpleData: {
        enable: true
      }
    },
    callback: {
      onClick: onClick
    }
  };

  var zNodes = ${menus};
  console.log(zNodes);
  function onClick(event, treeId, treeNode, clickFlag) {}
</script>
</head>
<body>
  <form id="dullKuList">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">库存管理 > 呆滞物料列表</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
					<c:import url="../main/left.jsp"/>
						<%--树--%>
						<div style="margin-top: -10px; margin-left: 40%;position:absolute;z-index: 10000">
							<div class="content_wrap" style="display: none;">
								<div class="zTreeDemoBackground left">
									<img id="myClose" style="height: 20px;margin-top: 50px;float:right;margin-right:30px;z-index: 100;cursor: pointer" title="关闭" src="<c:url value='/img/yes.png'/>">
									<ul id="treeDemo" class="ztree" >
									</ul>
								</div>
							</div>
						</div>

					<%--<div style="width: 80%">--%>
						<ul class="kl-title">
							<li>
								<label>物料分类：</label>
								<input type="text" id="sortName" readonly placeholder="   点击此处打开分类选项" style="width: 80%">
								<input type="hidden" id="sortStr" name="sortStr">
								<img id="myClear" style="height: 20px;cursor: pointer;" title="关闭" src="<c:url value='/img/close1.png'/>">
							</li>
							<li>
								<label>库龄区间：</label>
								<input type="number" id="klb" name="klb" style="width: 100px; padding-left:10px" placeholder="天">~
								<input type="number" id="kle" name="kle" style="width: 100px; padding-left:10px" placeholder="天">
							</li>
							<li>
								<label>下盘配件：</label>
								<select id="xppj" name="xppj" style="width: 100px;padding-left:10px">
									<option value="">请选择</option>
									<option value="1">车桥</option>
									<option value="2">板簧</option>
									<option value="3">轮胎</option>
									<option value="4">钢圈</option>
									<option value="5">ABS</option>
								</select>
								<input type="button" id="query" value="查询" style="margin-left: 15px">
							</li>
						</ul>
          <%--</div>--%>

          <div class="detail" style="width: 90%">
	          <table id="dullList" style="width: 93%;margin:auto;">
	            <thead>
	             <tr>
	              <td class="vert" width="3%">序号</td>
								 <td class="vert" width="5%">仓库</td>
	              <td class="vert" width="8%">分类</td>
	              <td class="vert" width="6%">编号</td>
	              <td class="vert" width="6%">名称</td>
	              <td class="vert" width="10%">型号</td>
	              <td class="vert" width="5%">库龄（天）</td>
	              <td class="vert" width="5%">停用（天）</td>
	              <td class="vert" width="6%">状态</td>
	              <td class="vert" width="5%">入库</td>
	              <td class="vert" width="5%">库存</td>
	              <td class="vert" width="4%">单位</td>
								 <c:if test="${dzwlcb eq 1}">
									<td class="vert" width="6%">单价（元）</td>
									<td class="vert" width="6%">成本（元）</td>
								 </c:if>
	             </tr>
	            </thead>
              <tbody>
							</tbody>
	          </table>
	          <div style="margin-top: 50px;">&nbsp;</div>
	          <!-- 标识只查询，不计算时间差 -->
        </div>
			</div>
    </div>
		<input type="hidden" id="cb" value="${dzwlcb}">
  </form>
</body>
</html>