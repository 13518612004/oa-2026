<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- 客服出门证20220629 -->

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.easyui.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/easyui-lang-zh_CN.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>
<style type="text/css">
  .even{background:#D5EBF9;}
</style>
<script type="text/javascript">
  $(function() {

    $('#m_cmz').dialog({
      title : '客服出门证',
      width : 800,
      height : 600,
      closed : false,
      cache : false,
      modal : true
		});

     $('#contractNo').textbox('textbox').bind('click', function () {
      $('#conListDialog').dialog({
        title : '待开出门证合同列表',
        width : 800,
        height : 600,
        closed : false,
        cache : false,
        modal : true,
				onOpen : function() {
					$.ajax({
						type: 'post',
						url: "queryForCMZ",
						contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
						// data: JSON.stringify(d),
						dataType: "json",
						success: function (data) {
              console.log(data)
              console.log(data.length)

							// 确定
							var conF = '';
              var tb = "<table id='conList' style='text-align: center' width='95%'><tr class='vert'><td width='10%'>选择</td><td width='20%'>合同号</td><td width='10%'>区域</td><td width='45%'>客户</td><td width='15%'>结算状态</td></tr><tbody>";

              if (data.length > 0) {
                for (var i = 0; i < data.length; i++) {
                  var status = '';
                  if (data[i].js === -1) {status = '待结算'}
                  else if (data[i].js === 2) {status = '已结算'}
                  else if (data[i].js === 1) {status = '未结算'}
                  tb +=
										"<tr>" +
												"<td><input type=\"checkbox\" name=\"checkCon\" status=" + data[i].js + " value='" + data[i].contractNo + "'></td>"+
												"<td>" + data[i].contractNo + "</td>"+
												"<td>" + data[i].areaName + "</td>"+
												"<td>" + data[i].companyName + "</td>"+
												"<td>" + status + "</td>"+
										"</tr>";
                }

                var conF = '<div style="text-align: center"><input type="button" value="确定" onclick="confirmConList()"></div>';
              }
              else {
                tb +=
                    "<tr><td colspan='5'>查无资料！</td></tr>";
							}

              tb += "</tbody></table>";

              $("#conList tbody tr:even").addClass("even");

              $('#conListDialog').html(tb);
              $('#conListDialog').append(conF);
						}
					});
				}
      });

      console.log('结束dialog。。。OK');
    });

  });

  function confirmConList() {

    var conStr = '';
    var index = 0;
    $('#tprice').textbox('setValue', '');
    var tprice = $('#tprice').textbox("getValue");
    var flag = true;
    $('input[name="checkCon"]').each(function () {
      // if ($(this).)
      console.log($(this).is(':checked'));
      console.log($(this).get(0).checked);
      if ($(this).get(0).checked) {
        if (isEmpty(tprice)) {
          $('#tprice').textbox('setValue', $(this).attr('status'));
          tprice = $('#tprice').textbox('getValue');
        }
        if (tprice != $(this).attr('status')) {
          alert('结算状态不统一，出门证无法一起开！');
          flag = false;
          return false;
				}
        conStr += $(this).val() + ',';
        index++;
      }
    });

    if (index > 0) {
      conStr = conStr.substring(0, conStr.length-1);
    }
    if (flag) {
      $('#contractNo').textbox('setValue', conStr);
      $('#conListDialog').dialog('close');
		}
  }
</script>
</head>
<body>
  <form id="pzxx">
  <div class="main">
    <c:import url='../main/top.jsp'/>
		<div style="width:100%;text-align: center;margin: auto;">
			<p style="text-align: left;" class="grad">出门管理 > 新增出门证</p>
		</div>
		<div id="message" class="msg">${message}</div>
      <div id="conListDialog" style="display:none;"></div>
			<div style="margin-top: 3px;">
				<c:import url="../main/left.jsp"/>
				<div id="m_cmz" style="width: 50%;margin: auto;font-family: 微软雅黑">
          <div style="margin-left: 15px;margin-top: 15px;text-align: left;margin-bottom: -15px">
            <div id="contractNoDiv" style="padding: 5px">合&nbsp;同&nbsp;号&nbsp;：<input type="text" id="contractNo" name="contractNo" class="easyui-textbox cmz-t" style="width: 300px" data-options="readonly:true" required></div>
          </div>
					<c:import url="../common/cmzModel.jsp"/>
				</div>
			</div>
		</div>

    <input type="hidden" id="tprice" class="easyui-textbox" value="">
		<%--是否客服提报--%>
    <input type="hidden" id="iskf" class="easyui-textbox" value="1">
    <input type="hidden" id="curName" class="easyui-textbox" value="${gate.name}">
  </form>
</body>
</html>