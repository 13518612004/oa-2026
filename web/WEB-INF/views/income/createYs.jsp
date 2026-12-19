<%@ page language="java" contentType="text/html; charset=utf-8"
				 pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%--
	预收待审页面
	zhangl
	2020-04-08
--%>
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
	<title>首达汽车企业管理</title>
	<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
	<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
	<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">
	<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
	<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
	<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
	<style type="text/css">
		input:HOVER {
			cursor: pointer;
		}

		.even{background:#D5EBF9;}

		#swTable tbody tr:HOVER {
			background:#FFFFEE;
		}

    /*table tbody tr td {*/
      /*border: 1px solid #000;*/
    /*}*/

		input[type=text], input[type=button], input[type=number], textarea, select {
			border:none;
			border:1px solid #95B8E7;
			height: 25px;
			border-radius: 5px;
		}

		#yssyDetail {
			/*     background: #E8E8E7;FA2 AAABAD*/
			/*E8E8E7*/
			background: #E8E8E7;
			width: 800px;
			height: 350px;
			overflow:auto;
			position:fixed;
			z-index: 1000;
			filter:alpha(Opacity=95);-moz-opacity:0.95;opacity: 0.95;
			display: none;
			border-radius: 10px;
			box-shadow: 5px 5px 5px #888888;
		}
	</style>
	<script type="text/javascript">
    $(function() {

      $("tbody tr:odd").addClass("even");

      $('#yssyDetail').css('left', (document.body.clientWidth-800)/2 + 'px');
      $('#yssyDetail').css('top', (document.body.clientHeight-350)/2 + 'px');

      jeDate("#indateStr",{format: "YYYY-MM-DD"});

      // 确认提交
      $("#commit").click(function () {

        // 重新组合一下主题
        createTitle();

        // 验证必输项不得为空
        var serId = 0;
        var info = "";
        // 预收主题
        if ($.trim($("#title").val()) == "") {
          serId++;
          info += spliceInfoPc(serId, "预收主题");

        }
        // 客户名称
        if ($("#company").val().trim() == "") {
          serId++;
          info += spliceInfoPc(serId, "客户名称");
        }
        // 到账日期
        if ($("#indateStr").val().trim() == "") {
          serId++;
          info += spliceInfoPc(serId, "到账日期");
        }
        // 收款账号
        if ($("#account").val().trim() == "") {
          serId++;
          info += spliceInfoPc(serId, "收款账号");
        }
        // 金额
        if ($("#money").val().trim() == "") {
          serId++;
          info += spliceInfoPc(serId, "金额");
        }
        // 转账人
        if ($("#zzr").val().trim() == "") {
          serId++;
          info += spliceInfoPc(serId, "转账人");
        }

        // 显示提示信息
        if (info.length > 0) {
          alert(info);
        }
        else {
          commit('createYs', '${pageContext.request.contextPath}/income/createYs');
        }
      });

      // 金额大写
      $("#money").keyup(function () {
        $("#jedx").html(daxie($("#money").val()));
      });

      // 查询客户名称
      $("#query").click(function () {
        var khmc = $.trim($("#khmc").val());
        if (khmc == '') {
          alert("请输入客户名称！");
          $("#khmc").focus();
          return;
        }

        $.ajax({
          url:"/oa/getCompany",//请求路径
          type: 'post',
          data : JSON.stringify({'khmc': khmc}),
          dataType: 'json',
          contentType : "application/json;charset=utf-8",
          success:function(data){

            $("#company option").remove();

            if (data.length > 0) {
              $("#msg").html("查到"+ data.length + "个");

              var index;
              for (index in data) {
              $("#company").append(
                  '<option value="'+ data[index].ord +'">'+ data[index].name +'</option>'
                );
              }
            }
            else {
              $("#company").append('<option value="">请选择</option>');
              alert("查无资料！");
            }
          },
          error:function(data) {
            console.log("失败啦：" + data);
            console.log(data);
          }
        });
      });
    });

     // 生成title
    function createTitle() {
      $("#title").val($("#company").find("option:selected").text() + $("#indateStr").val().replace(/-/g, ''));
    }

    // 返回客户定金页面打开
    function backKhDj(swId, companyName) {
			$("#switchId").val(swId);
			$("#comSpan").html(companyName);
			$("#khmc").val(companyName);
			$("#backDj").slideDown(200);
    }
	</script>
</head>
<body>
<form id="createYs">
	<div class="main">
		<c:import url='../main/top.jsp'/>
		<div style="width:100%;text-align: center;margin: auto;">
			<p style="text-align: left;" class="grad">财务管理 > 预收新增</p>
		</div>
		<div id="message" class="msg">${message}</div>
		<div style="margin-top: 15px;">
			<c:import url='../main/left.jsp'/>
			<div class="detail">
        <h1>调车明细表</h1>
				<table id="swTable" style="width: 60%;margin:auto">
					<thead>
						<tr>
							<td class="vert">序号</td>
							<td class="vert">原区域</td>
							<td class="vert">合同号</td>
							<td class="vert">客户</td>
							<td class="vert">定金</td>
							<td class="vert">调车日期</td>
							<td class="vert">操作</td>
						</tr>
					</thead>
					<c:forEach items="${requestScope.switchList}" var="sw" varStatus="status">
						<tbody>
							<tr>
								<td align="center">${status.index+1}</td>
								<td align="center">${sw.oldAreaName}</td>
								<td align="center">${sw.contractNo}</td>
								<td align="center">${sw.oldCompanyName}</td>
								<td align="center"><fmt:formatNumber value="${sw.oldDj}" type="currency"/></td>
								<td align="center"><fmt:formatDate value="${sw.spDate}" pattern="yyyy-MM-dd"/></td>
								<td align="center"><a href="#" onclick="backKhDj(${sw.id}, '${sw.oldCompanyName}')">退回</a></td>
							</tr>
						</tbody>
					</c:forEach>
					<c:if test="${empty requestScope.switchList}">
						<tr><td colspan="10">查无资料！</td></tr>
					</c:if>
				</table>

				<div id="backDj" style="display:none;margin-top: 15px;">
          <h1 style="text-align: center">预收退回到(<span id="comSpan" style="font-family: '宋体'"></span>)名下</h1>
					<table style="width: 60%;margin:auto; border: 0">
						<tr>
							<td>
								<span class="red">*</span>预收主题：
								<input type="text" id="title" name="title" style="width:50%" readonly>
							</td>
						</tr>
						<tr>
							<td><span class="red">*</span>记账状态：
								<select id="isuse" name="isuse">
									<option value="2">已记账</option>
									<option value="1">未记账</option>
								</select>
							</td>
						</tr>
						<tr>
							<td><span class="red">*</span>客户名称：
								<select id="company" name="company">
									<option value="">请选择</option>
								</select>
								<span class="red">*</span>
								<input style="width: 10%" type='text' id="khmc" placeholder="必输">
								<input type="button" id="query" value="查询">
								<span id="msg" style="color: blue"></span>
							</td>
						</tr>
						<tr>
							<td><span class="red">*</span>到账日期：
								<input style="text-align: center" type="text" id="indateStr" name="indateStr" readonly>
								<%--<input type="text" id="mydate" value="<fmt:formatDate value="${ys.indate}" pattern="yyyy-MM-dd"/>">--%>
							</td>
						</tr>
						<tr>
							<td><span class="red">*</span>收款类型：
								<select id="type" name="type" style="width: 18%">
									<option value="1">合同定金</option>
								</select>
							</td>
						</tr>
						<tr>
							<td><span class="red">*</span>收款账号：
								<select id="account" name="account">
									<c:forEach items="${banks}" var="bank">
										<option value="${bank.account}" <c:if test="${ys.account eq bank.account}">selected</c:if>>${bank.name}</option>
									</c:forEach>
								</select>
							</td>
						</tr>
						<tr>
							<td><span class="red">*</span>收款金额：
								<input type="number" id="money" name="money" onkeydown="if(value.length>7) value=value.slice(0,7)" onkeyup="zzs(this)" onchange="createTitle()"
											 value='<fmt:formatNumber value="${ys.money}"  pattern="##"/>'>
								<span id="jedx" style="color:red"></span>
							</td>
						</tr>
						<tr>
							<td><span class="red">*</span>转账人员：
								<input type="text" id="zzr" name="zzr" value="${ys.zzr}" onchange="createTitle()">
								<span style="color: blue">如果已记账，可填写“客户余额”</span>
							</td>
						</tr>
						<tr>
							<td>备注信息：
								<textarea style="width: 25%;height: 100%" id="remark" name="remark">${ys.remark}</textarea>
							</td>
						</tr>
						<tr>
							<td align="center"><input type="button" id="commit" name="commit" value="提交"></td>
						</tr>
					</table>
				</div>
			</div>
		</div>
	</div>

  <div id="dateBox"></div>

	<%--用于保存合同号--%>
	<input type="hidden" id="contractNo" name="contractNo">
	<%--预收id--%>
	<input type="hidden" id="id" name="id">
	<input type="hidden" id="status" name="status" value="${param.status}">
	<input type="hidden" id="stop" name="stop" value="${param.stop}">
  <%--调车id--%>
	<input type="hidden" id="switchId" name="switchId">
</form>
</body>
</html>