<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>
<style type="text/css">
body {
	/*font-size: 16px*/
}

input::-webkit-outer-spin-button,
input::-webkit-inner-spin-button { // chrome
     -webkit-appearance: none;
     appearance: none;
     margin: 0;
}
input::-webkit-inner-spin-button{
      -webkit-appearance:textfield;
}
input[type="number"]{
      -moz-appearance:textfield;
}

</style>
<script type="text/javascript">
	$(function() {

		$('form').on('focus', 'input[type=number]', function (e) {
			  $(this).on('mousewheel.disableScroll', function (e) {
			    e.preventDefault();
			  });
			});
			
		$('form').on('blur', 'input[type=number]', function (e) {
			  $(this).off('mousewheel.disableScroll');
			});
		
		$("input[type='number']").each(function(i) {
			 $(this)[0].addEventListener('DOMMouseScroll', MouseWheel, false);
	      function MouseWheel(event) {
	          event = event || window.event;
	          event.preventDefault();
	      }
		});

    $('#myProduct').css('width', ($(document).width()*0.9));

		// 初始化日历盒
    $('.datebox').mdater();

		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});

		// 回车查询事件
		$('.cxwl').keyup(function (e) {
        if (e.which === 13) {$('#query').click();}
    });

		// 查询
		$('#query').click(function () {
        $('#pageIndex').val(1);
        queryProduct();
    });

    // 下一页
    $('#next').click(function () {
        $('#pageIndex').val(Number($('#pageIndex').val())+1);
        queryProduct();
        $.pageControll();
    });

    // 上一页
    $('#prev').click(function () {
        $('#pageIndex').val(Number($('#pageIndex').val())-1);
        queryProduct();
        $.pageControll();
    });

    $.pageControll = function () {
      ($('#pageIndex').val() === '1') ?  $('#prev').hide() : $('#prev').show();
      ($('#pageCount').val() === $('#pageIndex').val()) ? $('#next').hide() : $('#next').show();
    };

    // 根据id查询库存
    $.comClick = function(obj) {
        $('#myProduct').popup('close');

        var kuSumSpan = '';
        var koptions = '';

        $.ajax({
            type: 'POST',
            url: '/oa/depot/queryKuSumById',
            contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional: true, //传统的方式来序列化数据
            data: JSON.stringify({ord:obj.id}),
            success : function (data) {

                if (data.length > 0) {
                  kuSumSpan = "<span onclick=\"$(this).parent().parent().parent().remove()\" style='float: right;padding: .2em;cursor: pointer;' title='点击删除'>库存";
                  for (var i = 0; i < data.length; i++) {
                      kuSumSpan += data[i].kusum + data[i].uname;
                      koptions += '<option value='+data[i].unit+'>'+data[i].uname+'</option>';
                      if ( i < data.length - 1) {
                          kuSumSpan += ";"
                      }
                  }
                  kuSumSpan += "</span>";
                }
                else {kuSumSpan = "<span onclick=\"$(this).parent().parent().parent().remove()\" style='float: right;padding: .2em;color: red;cursor: pointer;' title='点击删除'>无库存</span>";}

                var html2 = "";
                if (koptions !== '') {
                    // html2 =  "<input name='sqcounts' type='number' style='color: #0000ff;' placeholder='申请数量'><select name='punits'>"+koptions+"</select>"
                    // + "<input name='pids' type='text' value='" + obj.id + "'>"
                    html2 =
                    '<div class="ui-grid-a">'
                      + '<div class="ui-block-a" style="width: 30%;"><input name="sqcounts" type="number" style="color: #0000ff;" placeholder="申请数量"></div>'
                      + '<div class="ui-block-b" style="width: 30%;padding-left: .3em;margin-top: -0.2em"><select name="punits">' + koptions + '</select></div>'
                      + '<div class="ui-block-c" style="width: 30%;padding-left: 10em;margin-top: 0.5em">'
                      // + '<a href="#" onclick="$(this).parent().parent().parent().parent().remove()" data-role="button" data-icon="delete" data-iconpos="notext"></a></div></div>'
                      + '<input name="pids" type="hidden" value="' + obj.id + '">'
                      + '</div>';
                }
                $('#prodContent').append(
                    "<div style='border:solid #DDDDDD 2px;background-color: #DCEFFF; border-radius: .5em; margin-top: .2em;'><div style='padding: .4em'>"
                    + "<label>名称：" + $('#'+obj.id).attr("pname") +"&nbsp;&nbsp;("+ $('#'+obj.id).attr("pno") +")"+ kuSumSpan + "</label>"
                    + "<label>规格：" + $('#'+obj.id).attr("ptype") + "</label>"
                    + html2
                    + "</div></div>"
                ).trigger('create');
            }
        });

        $('#prodContent div:last label input').focus();
    };

    // 申请数量累计
    // $('input[name="sqcounts"]').keyup(function () {console.log("循环申请数");
    //     $('#apcount').val(Number($('#apcount').val())+$(this).val());
    // });

    // $('#prodContent').on('keyup', 'div div div input', function () {
    //     $('#apcount').val(Number($('#apcount').val())+$(this).val());
    // });

    // 提交出库
    $('#commit').click(function () {

        $('input[name="sqcounts"]').each(function () {
            $('#apcount').val(Number($('#apcount').val())+Number($(this).val()));
        });

        if ($('#zdy5').val() === '') {
            $('#data').html('领料单位不能为空！');
            $('#infoP').click()
        }
        else if ($('input[name="pids"]').length === 0) {
            $('#data').html('请点击右上角查询按钮添加出库明细！');
            $('#infoP').click()
        }
        else if ($('#apcount').val() === '0') {
            $('#data').html('申请数量不能为空！');
            $('#infoP').click();
            // 清空合计的申请数量
            $('#apcount').val('0');
        }
        else {
          commit("kuout", "createKuout");
        }
    });
  });

	// 查询物料信息
	function queryProduct() {
	    var pname = $('#pname').val().trim();
	    var type1 = $('#type1').val().trim();
	    var order1 = $('#order1').val().trim();

	    if (pname === '' && type1 === '' && order1 === ''){
	        alert('查询条件不能为空！');
	        return;
      }

      var list = {
          "title" : pname,
          "type1" : type1,
          "order1" : order1,
          "pageIndex" : $('#pageIndex').val().trim(),
          "pageSize" : $('#pageSize').val()
      };

      $('#plist').empty();
      $.ajax({
          type: 'POST',
          url: '/oa/depot/queryProduct',
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional: true, //传统的方式来序列化数据
          data: JSON.stringify(list),
          success: function (result) {
              var pList = result.productList;
              var pageModel = result.pageModel;

              if (pList.length > 0) {
                  for (var i = 0; i < pList.length; i++) {

                      var myContent = ((pList[i].type1.length > 20) ? "" : pList[i].title+"&nbsp;&nbsp;") + pList[i].type1;
                      var data = "<li>"
                          + "<a href=\"#\" onclick=\"$.comClick(this);\" id="+ pList[i].ord +" pname='"+pList[i].title+"' ptype='"+pList[i].type1+ "' pno='"+pList[i].order1+"'>"+myContent+"</a>" // +"&nbsp;&nbsp;"+pList[i].danwei
                          + "</li>";
                      $('#plist').append(data).trigger("create");
                  }

                  $('#plist').listview('refresh');
                  $('#pageCount').val(pageModel.pageCount);

                  // 分页
                  $('#spageIndex').html($('#pageIndex').val());
                  $('#spageCount').html($('#pageCount').val());

                  // 是否显示翻页按钮
                  ($('#pageCount').val() > 1) ? $('#pageDiv').show(200): $('#pageDiv').hide(200);
                  // 第一页不显示上一页
                  ($('#pageIndex').val() === '1') ? $('#prev').hide() : $('#prev').show();
                  ($('#pageIndex').val() < $('#pageCount').val()) ? $('#next').show() : $('#next').hide();
              }
              else {
                  $('#plist').append('查无资料！').trigger("create");
                  $('#pageDiv').hide(200);
              }
          },
          error: function () {
              alert("系统异常!");
          }
      });
  }
</script>
</head>
<body>
<div data-role="page" id="page1">
	<form id="kuout"  data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" data-position-to="window" id="homea" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>出库申请</h1>
			<%--<a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>--%>
      <a href="#myProduct" data-role="button" data-rel="popup" data-icon="search" data-iconpos="notext"></a>
		</div>

    <%-- 提示信息 --%>
    <a href="#info" id="infoP" data-rel="popup" class="open-popup" data-targit="" data-position-to="window" data-role="none"></a>
    <div id="info" data-role="popup">
      <h3>请完善以下数据：</h3>
      <p id="data" style="color:red"></p>
    </div>
    <%-- 提示信息 --%>

		<!-- 提示信息开始 -->
		<div data-role="popup" id="myConfirm" data-dismissible="false" data-transition="slideup" data-overlay-theme="b" style="margin-top: .2em;">
			<div data-role="header"><h1>温馨提示</h1></div>
			<div data-role="main" class="ui-content">
				<h3>您确定要返回主页吗？</h3>
				<p style="color:red;float:right;margin-right:20px">若返回，未保存数据会丢失！ </p>
			</div>
			<div class="ui-grid-a" style="width: 100%">
				<div class="ui-block-a" style="width:50%;text-align:center;">
					<a data-rel="back" class="ui-btn ui-btn-inline ui-corner-all">取消</a>
				</div>
				<div class="ui-block-b" style="width:50%;text-align:center;">
					<a id="home" class="ui-btn ui-btn-inline">确定</a>
				</div>
			</div>
		</div>
		<!-- 提示信息结束 -->

		<a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none"></a>
		<div id="info" data-role="popup">
			<h3>请完善以下数据：</h3>
			<p id="data" style="color:red"></p>
		</div>

		<div data-role="main" style="padding-left:.5em;padding-right:.5em">
			<div class="ui-field-contain">
				<c:if test="${not empty message}">
					<h3 style="color: red">${message}</h3>
				</c:if>

        <div id="prodContent" class="content">
          <div class="ui-grid-a">
            <div class="ui-block-a" style="width: 60%">
              <label style="margin-top: 1em">出库主题：${ym}-${dept.sort1}</label>
              <input type="hidden" id="title" name="title" value="${ym}-${dept.sort1}">
            </div>
            <div class="ui-block-b" style="width: 40%">
              <input type="text" id="conNO" name="conNO" value="" placeholder="合同号（如20220304001）">
            </div>
          </div>

          <div class="ui-grid-a">
            <div class="ui-block-a" style="width: 25%"><label style="margin-top: 1em">领料单位：</label></div>
            <div class="ui-block-b" style="width: 75%">
              <select id="zdy5" name="zdy5">
               <option value="${dept.ord}">${dept.sort1}</option>
              </select>
            </div>
          </div>

          <div class="ui-grid-a">
            <div class="ui-block-a" style="width: 25%"><label style="margin-top: 1em">出库类型：</label></div>
            <div class="ui-block-b" style="width: 75%">
              <select id="zdy6" name="zdy6">
                <%--<c:forEach items="${outTypes}" var="ot">--%>
                <%--<option value="${ot.ord}">${ot.sort1}</option>--%>
                <%--</c:forEach>--%>
                <option value="1261">生产领料</option>
              </select>
            </div>
          </div>
        </div>
        <div class="content">
          <label>出库概要：</label>
          <input type="text" id="intro" name="intro">
        </div>
        <input type="button" id="commit" value="提交">
			</div>
		</div>

    <!-- 物料列表开始 -->
    <div data-role="popup" id="myProduct" data-transition="slide" data-position-to="#homea">
      <div data-role="header" style="width: 98%"><span style="padding-left: .5em;">物料查询</span></div>
      <div class="ui-filterable">
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 20%;"><label style="margin-top:.5em;padding:.5em;">名称：</label></div>
					<div class="ui-block-b" style="width: 80%;padding-right: 1em"><input type="text" id="pname" name="pname" class="cxwl" value=""></div>
				</div>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 20%;"><label style="margin-top:.5em;padding:.5em;">规格：</label></div>
					<div class="ui-block-b" style="width: 80%;padding-right: 1em"><input type="text" id="type1" name="type1" class="cxwl"></div>
				</div>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 20%;"><label style="margin-top:.5em;padding:.5em;">编号：</label></div>
					<div class="ui-block-b" style="width: 80%;padding-right: 1em"><input type="text" id="order1" name="order1" class="cxwl"></div>
				</div>
      </div>
        <a id="query" class="ui-btn ui-corner-all ui-shadow">查询</a>

      <div class="ui-filterable">
        <%--<div><label style="font-size: 1em;margin-top: .5em;"><span id="spageIndex"></span>/<span id="spageCount"></span>页</label></div>--%>
        <ul id="plist" data-role="listview" data-filter="false" data-input="#myFilter" data-autodividers="false" data-inset="true"></ul>

        <div id="pageDiv" class="ui-grid-a hand" style="width: 100%;display: none">
          <div class="ui-block-a v-align click" style="width:50%;">
            <label style="font-size: 1em;margin-top: .5em;text-align: right"><span id="spageIndex"></span>/<span id="spageCount"></span>页</label>
          </div>
          <div class="ui-block-b v-align click" style="width:50%;">
            <fieldset data-role="controlgroup" data-type="horizontal" style="text-align: center">
              <a href="#" id="prev"  data-role="button" data-rel="popup" data-icon="arrow-l" data-iconpos="notext"></a>
              <a href="#" id="next" data-role="button" data-rel="popup" data-icon="arrow-r" data-iconpos="notext"></a>
            </fieldset>
          </div>
        </div>
      </div>
    </div>
    <!-- 物料列表结束-->
    <input type="hidden" id="pageIndex" value="1">
    <input type="hidden" id="pageCount">

    <%-- 待审批 --%>
    <input type="hidden" name="complete1" value="1">
    <input type="hidden" name="status" value="4">

    <%--申请数量--%>
    <input type="hidden" id="apcount" value="0">

    <input type="hidden" id="pageSize" name="pageSize" value="10">



	</form>
</div>
</body>
</html>