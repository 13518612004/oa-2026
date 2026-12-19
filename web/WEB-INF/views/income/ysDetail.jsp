<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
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
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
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

table tbody tr:HOVER {
  background:#FFFFEE;
}
input[type=text], input[type=button], select {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px
}
	.conDetail {
		background: #E8E8E7;
		width: 550px;
		height: 550px;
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


	$('#conDetail').css('left', (document.body.clientWidth-600)/2 + 'px');
	$('#conDetail').css('top', (document.body.clientHeight-500)/2 + 'px');
	  
	$("tbody tr:odd").addClass("even");
    onFocus("company");

      // 查询
      $("#query").click(function() {

        // input元素去空格
        $('input').each(function () {
            var val = $(this).val();
            $(this).val($.trim(val));
        });

        $("body").mLoading();
        $.ajax({
            type: 'POST',
            url: 'queryYsDetail',
            // contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            // traditional:true, //传统的方式来序列化数据
            data: $("form").serialize(),
            success: function(br) {
                console.log(br);
                console.log(br.length);

                // 清除tbody中的数据
                if ($('#dataGrid tbody tr').length > 0) {
                    $('#dataGrid tbody tr').remove();
                }

                if (br != '') {
                    var ysList = br.ysList;
                    var conNo = br.contractNo;

                    var index = 0;
                    var ind = 0;
                    var flag = false;
                    for (index in ysList) {
                      if (ysList[index].status === 4) {continue}
												console.log(conNo + '-'+ysList[index].contractNo+ '-'+(conNo === ysList[index].contractNo))
                        var conStyle = (conNo === ysList[index].contractNo) ? "style=\"color:red\"" : "";

												if (conStyle != '') {flag = true;}
												if ((conNo == ysList[index].contractNo) && (ysList[index].ysStatus) == 2) {flag = false;}
												var conNo1 = (ysList[index].contractNo == null) ? '未生成' : ysList[index].contractNo;

                        /*$('#dataGrid tbody').append(
                            '<tr style="text-align: center">'
                            + '<td>' + (Number(ind) + 1) + '</td>'
                            + '<td>' + ((ysList[index].isuse === 1) ? '<span style="color:red">未记账<span>' : '<span style="color:green">已记账<span>') + '</td>'
                            + '<td width="30px">' + rzzt(ysList[index].status) + '</td>'
                            + '<td align="left"><a href="#" onclick="showModel('+ysList[index].companyName+')">' + ysList[index].title + '</a></td>'
                            + '<td>' + ysList[index].zzr + '</td>'
                            + '<td>' + ysList[index].bankName + '</td>'
                            + '<td width="60px">' + ysList[index].indateStr + '</td>'
                            + '<td width="50px" align="right">' + formatMoney(ysList[index].dzmoney) + '</td>'
                            + '<td width="50px" align="right">' + formatMoney(ysList[index].kymoney) + '</td>'
                            + '<td width="50px" align="center"'+conStyle+'>' + conNo1 + '</td>'
                            + '<td width="50px" align="right">' + formatMoney(ysList[index].htdj) + '</td>'
                            + '<td width="50px" align="right">' + formatMoney(ysList[index].djmx) + '</td>'
                            + '<td width="50px" align="center" ' + jszt(ysList[index].js, conNo1) + '</td>'
                            // + '<td width="50px" align="center" ' + jszt(ysList[index].ysStatus) + '</td>'
                            + '<td width="140px">' + ysList[index].wxRemark + '</td>'
                            + '</tr>'
                        );*/

                      $('#dataGrid tbody').append(
                          '<tr style="text-align: center">'
                          + '<td>' + (Number(ind) + 1) + '</td>'
                          + '<td>' + ((ysList[index].isuse === 1) ? '<span style="color:red">未记账<span>' : '<span style="color:green">已记账<span>') + '</td>'
                          + '<td>' + rzzt(ysList[index].status) + '</td>'
                          + '<td align="left"><a href="#" onclick="showModel('+ysList[index].companyName+')">' + ysList[index].title + '</a></td>'
                          + '<td>' + ysList[index].zzr + '</td>'
                          + '<td>' + ysList[index].bankName + '</td>'
                          + '<td>' + ysList[index].indateStr + '</td>'
                          + '<td align="right">' + formatMoney(ysList[index].dzmoney) + '</td>'
                          + '<td align="right">' + formatMoney(ysList[index].kymoney) + '</td>'
                          + '<td align="center"'+conStyle+'>' + conNo1 + '</td>'
                          + '<td align="right">' + formatMoney(ysList[index].htdj) + '</td>'
                          + '<td align="right">' + formatMoney(ysList[index].djmx) + '</td>'
                          + '<td align="center" ' + jszt(ysList[index].js, conNo1) + '</td>'
                          // + '<td width="50px" align="center" ' + jszt(ysList[index].ysStatus) + '</td>'
                          + '<td style="color:red">' + ysList[index].wxRemark + '</td>'
                          + '</tr>'
                      );
                      ind++;
                    }

										flag ? $('#queryJs').show() : $('#queryJs').hide();
                    $("tbody tr:odd").addClass("even");
                    $("#total").html('共计'+ysList.length+'条');

                    if (ind == 0) {
                        $('#dataGrid tbody').append(
                            '<tr><td colspan="20">查无资料!<span style="color:red">（仅支持查询2022年2月1日以后到账定金的使用）</span></td></tr>'
                        );
                    }
                }
                else {
                    $('#dataGrid tbody').append('<tr><td colspan="20" width="31px" style="color:red">查无资料！</td></tr>');
                    $("#total").html('共计0条');
                }
                $("body").mLoading("hide");
            },
            error :function (e) {
                alert(e);
                $("#total").html('共计0条');
                alert('查询异常!');
                $("body").mLoading("hide");
            }
          });
      });
    
    //查看进度明细
    $("a.findJd").click(function() {
    	var top = (screen.availHeight-600)/2;
    	var left = (screen.availWidth-1400)/2;
    	var contractId = $(this).attr("val");
    	window.open("getProgress?contractId="+contractId, "生产进度查询明细", 
    			"height=600,width=1400,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=no, resizable=no,location=no, status=no");
    });

    // 结算查询
    $('#queryJs').click(function () {
				$('#conDetail').slideDown(200);
      	$('#commit').show();
      	$('#ssje').attr('readonly', false);
      	$('#kpje').attr('readonly', false);
      	$('#jsBz').attr('readonly', false);

        $.ajax({
            type: 'POST',
            url: 'queryJsDetail',
            // contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            // traditional:true, //传统的方式来序列化数据
            data: $("form").serialize(),
            success: function (br) {
              console.log(br);
                if (br != '') {
                    $('#conNo').html(br.contractNo);
                    $('#cjj').html(formatMoney(br.cjj));
                    $('#cjje').val(br.cjj);
                    $('#djspan').html(formatMoney(br.dj));
                    $('#dj').val(br.dj);
                    $('#kf').html(formatMoney(br.khfl));
                    $('#khfl').val(br.khfl);
                    $('#gf').html(formatMoney(br.grfl));
                    $('#grfl').val(br.grfl);
                    $('#ys').html(formatMoney(br.ys));
                    $('#ysje').val(br.ys);

                    // 清空数据
                    $('#ssje').val('');
                    $('#kpje').val('');
                    $('#jsBz').val('');
                    $('#ssjedx').html('');
                    $('#kpjedx').html('');

                    $('#yssyId').val(br.yssyId);
                    $('#contractId').val(br.contractId);
                }
                else {
                    alert("查无资料！");
                }
            }
        });
    });

    // 结算提交
    $('#commit').click(function () {

        $.ajax({
            type: 'POST',
            url: 'createJs',
            // contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            // traditional:true, //传统的方式来序列化数据
            data: $("form").serialize(),
            success: function (br) {
                if (br != '') {
                    $("#message").html(br.msg);
                    $("#conDetail").slideUp();
                    $('#queryJs').hide();
                    $("#query").click();
                }
            }
        });
    });
  });
  // 查询结算明细
  function showJsDetail(conNo) {
    $('#conDetail').slideDown(200);
    $('#commit').hide();
    $('#ssje').attr('readonly', true);
    $('#kpje').attr('readonly', true);
    $('#jsBz').attr('readonly', true);

    // 原合同号
    var oldConNo = $('#contractNo').val();
    // 赋值要查询的合同号
    $('#contractNo').val(conNo);

    $.ajax({
      type: 'POST',
      url: 'queryJsDetail',
      // contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
      // traditional:true, //传统的方式来序列化数据
      data: $("form").serialize(),
      success: function (br) {
        // 还原原合同号
        $('#contractNo').val(oldConNo);

        console.log(br);
        if (br != '') {
          $('#conNo').html(br.contractNo);
          $('#cjj').html(formatMoney(br.cjj));
          $('#cjje').val(br.cjj);
          $('#djspan').html(formatMoney(br.dj));
          $('#dj').val(br.dj);
          $('#kf').html(formatMoney(br.khfl));
          $('#khfl').val(br.khfl);
          $('#gf').html(formatMoney(br.grfl));
          $('#grfl').val(br.grfl);
          $('#ys').html(formatMoney(br.ys));
          $('#ysje').val(br.ys);

          // 赋值数据
          $('#ssje').val(br.ssje);
          $('#kpje').val(br.kpje);
          $('#jsBz').val(br.jsBz);
          $('#ssjedx').html('');
          $('#kpjedx').html('');

          $('#yssyId').val(br.yssyId);
          $('#contractId').val(br.contractId);
        }
        else {
          alert("查无资料！");
        }
      }
    });
  }

  // 入账状态
  function rzzt(status) {
      var result;
      switch (status) {
          case 1 :
              result = '未入账';
              break;
          case 2 :
              result = '已入账';
              break;
          case 3 :
              result = '不通过';
              break;
          case 4 :
              result = '系统退';
              break;
          case 5 :
              result = '手动退';
              break;
      }

      return result;
  }

  // 结算状态(结算状态, 合同号)
  function jszt(status, conNo) {
      var result;
      switch (status) {
          case -1 :
						result = 'style="color: orange">待结算';
						break;
          case 1 :
						result = 'style="color: blue">未结算';
						break;
          case 2 :
						result = 'style="color: green;cursor:pointer" onclick="showJsDetail('+conNo+')">已结算';
						break;
        	case 3 :
						result = 'style="color: green;cursor:pointer" onclick="showJsDetail('+conNo+')">已结算(X)'; // 220707add
						break;
        	// case 4 :
					// 	result = 'style="color: orange">待结算(开出门证)'; // 220707add
					// 	break;
      }

      return result;
  }
</script>
</head>
<body>
  <form id="ysList">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">财务管理 > 预收列表</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
					<c:import url="../main/left.jsp"/>
          <div>
						<table style="margin: 0 auto;">
              <thead>
	              <tr>
									<td style="border: 1px;width: 300px">合同号：<input type="text" id="contractNo" name="contractNo"></td>
	                <td style="border: 1px"><input type="button" id="query" name="query" value="查询"></td>
	                <td style="border: 1px"><input type="button" id="queryJs" name="queryJs" value="结算" style="display: none"></td>
                </tr>
              </thead>
            </table>
          </div>
          <div class="detail">
	          <table id="dataGrid" style="width: 93%;margin:auto;">
	            <thead>
	             <tr>
	              <td class="vert" width="4%">序号</td>
	              <td class="vert" width="4%">记账</td>
	              <td class="vert" width="4%">入账</td>
	              <td class="vert" width="10%">预收主题</td>
	              <td class="vert" width="8%">转账人</td>
	              <td class="vert" width="6%">预收账号</td>
	              <td class="vert" width="6%">到账日期</td>
	              <td class="vert" width="6%">到账金额</td>
	              <td class="vert" width="8%">可用金额</td>
	              <td class="vert" width="8%">合同号</td>
	              <td class="vert" width="8%">合同定金</td>
	              <td class="vert" width="6%">定金明细</td>
	              <td class="vert" width="6%">状态</td>
	              <td class="vert" width="8%">备注</td>
	             </tr>
	            </thead>
	            <tbody></tbody>
	          </table>
	          <div style="margin-top: 40px;">&nbsp;</div>
	          
	          <!-- 标识只查询，不计算时间差 -->
	          <input type="hidden" id="flag" name="flag" value="1">
        </div>
			</div>

			<div id="conDetail" class="conDetail">
				<div style="width: 100%;text-align: center;height:30px;background-color: #E9E9E8">
					<%--<img id="close" onclick="$('#yssyDetail').slideUp(200)" title="关闭" style="float:right;background-color: #E9E9E8;width: 25px;height: 25px;cursor: pointer;"  src="/oa/img/close.png">--%>
				</div>
				<div style="width: 100%;height:500px;overflow: auto;margin-top: 10px">
					<table id="jsList" style="width:350px;margin:auto;">
						<thead>
              <tr><td align="center" width="30%">合同号</td><td><span id="conNo"></span></td></tr>
              <tr><td align="center">成交价</td><td><span id="cjj"></span></td></tr>
              <tr><td align="center">定金</td><td><span id="djspan"></span></td></tr>
              <tr><td align="center">KF</td><td><span id="kf"></span></td></tr>
              <tr><td align="center">GF</td><td><span id="gf"></span></td></tr>
              <tr><td align="center">应收</td><td><span id="ys"></span></td></tr>
              <tr>
								<td align="center">实收</td>
								<td>
									<span id="ssjedx" style="color: red;font-weight: bold"></span><br>
									<input style="text-align: right;width: 80px" maxlength="6" type="text" id="ssje" name="ssje" placeholder="金额  " onkeyup="$('#ssjedx').html(daxie(this.value))">
								</td>
							</tr>
              <tr>
                <td align="center">开票</td>
                <td>
                  <span id="kpjedx" style="color: red;font-weight: bold"></span><br>
                  <input style="text-align: right;width: 80px" maxlength="6" type="text" id="kpje" name="kpje" placeholder="金额  " onkeyup="$('#kpjedx').html(daxie(this.value))">
								</td>
              </tr>
						</thead>
						<tbody></tbody>
					</table>

					<div style="width:100%;margin:auto;margin-top:10px;">
						<textarea id="jsBz" name="jsBz" cols="4" style="margin:auto;min-width: 350px;min-height: 70px;border-radius: 5px;resize: none" placeholder="备注："></textarea>
					</div>
					<div style="margin:auto;margin-top:10px">
						<input type="button" id="commit" value="确认">
						<input type="button" style="margin-left: 20px" id="cancel" value="取消" onclick="$('#conDetail').slideUp(200)">
					</div>
				</div>
			</div>

    </div>
      <input type="hidden" id="yssyId" name="yssyId">
      <input type="hidden" id="contractId" name="contractId" value="0">
      <input type="hidden" id="cjje" name="cjje" value="0">
      <input type="hidden" id="dj" name="dj" value="0">
      <input type="hidden" id="khfl" name="khfl" value="0">
      <input type="hidden" id="grfl" name="grfl" value="0">
      <input type="hidden" id="ysje" name="ysje" value="0">
  </form>
</body>
</html>