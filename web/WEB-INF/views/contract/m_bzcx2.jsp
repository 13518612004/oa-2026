<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css"></link>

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

.mleft {
	margin-left: 16px
}

.w15 {width: 15%}
.w8 {width: 85%}
.wid {width: 100%;}

.red {
	color: red
}

/*文本居中*/
.tc {text-align:center;}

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
		
// 		$("#zxj")[0].addEventListener('DOMMouseScroll', MouseWheel, false);
//         function MouseWheel(event) {
//             event = event || window.event;
//             event.preventDefault();
//         }
		
		// 引入日历盒
		$("#dateBox").DateTimePicker();
		
		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});
		
		// 新旧选项事件
		$("[name=trans]").change(function() {
			  if ($(this).val() == 1) { // 旧车
 				  $("#jcpz1").show();
				  $("#xshDiv").show();
				  $("#bhxzDiv").show(); // 板簧：自备 厂配
				  
			  }
			  else if ($(this).val() == 0) { // 新车
				  $("#jcpz1").hide();
				  $("#jcpz2").hide();
				  $("#xshDiv").hide();
				  $("#bhxzDiv").hide(); // 板簧：自备 厂配
          $("input[name='xsh']").removeAttr('checked').checkboxradio('refresh'); // 取消选中项 
				  $("input[name='xsh']:first").prop("checked",true).checkboxradio('refresh'); // 选中第一个
			  }
		});
		
		// 重新上户、原车手续
		$("[name=xsh]").change(function() {
			  if ($(this).val() == 0) { // 重新上户
				  $("#jcpz1").show();
				  $("#jcpz2").hide();
			  }
			  else if ($(this).val() == 1) {
				  $("#jcpz1").show();
          $("#jcpz2").show();
			  }
		});	
		
		
		// 提交
		$("#commit").click(function() {
			
			// 验证必输项不得为空
			var serId = 0;
			var info = "";
			// 合同日期
			if ($.trim($("#htrqStr").val()) == "") {
				serId++;
				info += serId + "、【合同日期】不能为空！<br>\n"
			}
			// 出车日期
      if ($("#ccrqStr").val().trim() == "") {
        serId++;
        info += serId + "、【出车日期】不能为空！<br>\n"
      }
      // 牵引车
      if ($("#qyc").val().trim() == "") {
        serId++;
        info += serId + "、【牵引车】不能为空！<br>\n"
      }
      // 客户名称 
      if ($("#company").val().trim() == "") {
        serId++;
        info += serId + "、【客户名称】不能为空！<br>\n"
      }
      // 联系人
      if ($("#person").val().trim() == "") {
        serId++;
        info += serId + "、【联系人】不能为空！<br>\n"
      }
      // 规格型号
      if ($("#ggxx").val().trim() == "") {
        serId++;
        info += serId + "、【规格型号】不能为空！<br>\n"
      }
      // 离地高
      if ($("#ldgd").val().trim() == "" || Number($("#ldgd").val().trim()) <= 0) {
        serId++;
        info += serId + "、【离地高】数据错误！<br>\n"
      }
      // 前置距
      if ($("#qzj").val().trim() == "" || Number($("#qzj").val().trim()) <= 0) {
        serId++;
        info += serId + "、【前置距】数据错误！<br>\n"
      }
      // 后置距
      if ($("#hzj").val().trim() == "" || Number($("#hzj").val().trim()) <= 0) {
        serId++;
        info += serId + "、【后置距】数据错误！<br>\n"
      }
      // 中心距
      if ($("#zxj").val().trim() == "" || Number($("#zxj").val().trim()) <= 0) {
        serId++;
        info += serId + "、【中心距】数据错误！<br>\n"
      }
      
      // 如果选择置换车，则以下项目不得为空
      if ($("input[name='trans']:checked").val() == 1) {
    	  
    	  // 空载黄油嘴离地高
	      if ($("#hyz").val().trim() == "" || Number($("#hyz").val().trim()) <= 0) {
	        serId++;
	        info += serId + "、【黄油嘴离地高】数据错误！<br>\n"
	      }    	  
    	  
    	  // 原车手续 都需要验证
	      if ($("input[name='xsh']:checked").val() == 1) {
	    	
		      // 前悬 
		      if ($("#qx").val().trim() == "" || Number($("#qx").val().trim()) <= 0) {
		        serId++;
		        info += serId + "、【前悬】数据错误！<br>\n"
		      }	   
		      // 轴距
		      if ($("#zj").val().trim() == "" || Number($("#zj").val().trim()) <= 0) {
		        serId++;
		        info += serId + "、【轴距】数据错误！<br>\n"
		      }
		      // 外形尺寸
          if ($("#xcz").val().trim() == "") {
            serId++;
            info += serId + "、【行车证外形尺寸】不能为空！<br>\n"
          }
	      }
      }
      
      // 标准单价
      if ($("#price").val().trim() == "") {
        serId++;
        info += serId + "、【标准单价】不能为空！<br>\n"
      }
      // 成交单价
      if ($("#cjj").val().trim() == "") {
        serId++;
        info += serId + "、【成交价】不能为空！<br>\n"
      }            
      //  区域做车标准
      if ($("#qybz").val().trim() == "") {
        serId++;
        info += serId + "、【区域做车标准】不能为空！<br>\n"
      }

      // 成交单价不小于零
      if (Number($("#cjj").val().trim()) <= 0) {
        serId++;
        info += serId + "、【成交价】必须大于零！<br>\n"
      }

      // 客户返利
      if ($("#khfl").val().trim() == '') {
        serId++;
        info += serId + "、【客户返利】不能为空！<br>\n"
      }

      // 显示提示信息
      if (info.length > 0) {
    	  $("#data").html(info);
    	  $("#infoP").click();
      }
      else {    	  
				commit2("contract", "createNewStand");
      }
		});
		
		// 查询客户信息
		$("#queryKh").click(function() {
			
		});
		
		// 给联系人隐藏域赋值
		$("#person").change(function() {
			// ('#lxr option:first').attr('selected','selected');
// 			$('#lxr').find("option").eq(2).prop("selected",true);
			//alert($("#lxr").val());
// 			$("#person").val($("#lxr").val());
		});
		
		$("#toTop").click(function() {
			backTop();
		});
				
		// 选轮圈型号后必须填写数量
		$("#gq").change(function() {if ($("#gq").val() != "") $("#gqsl").focus();});
		// 选轮胎型号后必须填写数量
    $("#ltxh").change(function() {if ($("#ltxh").val() != "") $("#ltsl").focus();});
		
		// 动态计算成交价
		$("#price").keyup(function() {calcCjj();checkCjj();});
		$("#jpj").keyup(function() {calcCjj();checkCjj();});
		$("#yhj").keyup(function() {calcCjj();checkCjj();});
		$("#yf").keyup(function() {calcCjj();checkCjj();});
	
		// 动态计算加配价
		//$("input[name='cpriceList']").on("keyup", "link",function() {
		$("body").delegate(".cprice_input", "keyup", function() {
				if($("#price").val() == "") {
					alert("请输入【标准单价】！");
					$("#price").focus();
					$(this).val("0");
				}
				var sumPrice = 0;
				$("input[name='cpriceList']").each(function() {
					sumPrice += Number($(this).val());
				});
				
			$("#jpj").val(sumPrice);
			$("#jpj").keyup();
		});
		
		// 挂车样式变化，鹅颈车 穿梁24根，直梁车 穿梁20根，骨架车无
		$("#gcys").change(function() {
			var gcys = $(this).val();
		  if (gcys == 1 || gcys == 2 || gcys == 3) {
			  $("#gclbz").val("24根");
		  }
		  else if (gcys == 5 || gcys == 6 || gcys == 7 || gcys == 8 || gcys == 10) {
	      $("#gclbz").val("20根");
	    }
	    // 骨架车
	    else if (gcys == 4 || gcys == 9 ) {
        $("#gclbz").val("");
			}
		});		
	}); 
	// $ end
	
	// 成交价不得小于零
	checkCjj = function() {
		var cjj = $("#cjj");
    if (cjj.val() <= 0) {
      alert("成交价必须大于零！");
    }
	};
	
	// 查询联系人
	getPersons = function(customerId) {

    var list = {"customerId" : customerId};
    $.ajax({
      type: 'POST',
      url: 'getPerson',
      contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
      traditional:true, //传统的方式来序列化数据
      data: JSON.stringify(list),
      success: function(result) {
    	 // 清空联系人
    	 //添除选中项
//        $('#lxr option:selected').remove();
    	 $("#person option").remove();
    	 $("#person").append("<option value=''>请选择</option>");
    	  
    	  // 循环添加联系人
    	  var c;
    	  for(c in result) {
    		  $("#person").append("<option value='"+result[c].ord+"'>" + result[c].name + "-" +result[c].mobile + "</option>");        
    	  }
    	  
    	  $("#person").change();
    	  // 锚点到牵引车
    	  //$('body,html').animate({scrollTop: $('#qyc').offset().top}, 500);

    	  // 延时提示选择联系人
    	  setTimeout('$("#showm").click()',500); 
      }
    });
   };// getPersons end
	 
  // 回到页面最顶端
	backTop = function() {
	  // $(window).scrollTop(500);
		$('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
	};
	
	// 客户名称点击事件
	comClick = function(obj) {
		// 页面显示客户名称
		$("#companyName").val($("#"+obj.id).text());
		// 客户id
		$("#company").val(obj.id);
		// 关闭panel
		$("#overlayPanel").panel("close");
		
		backTop();
		getPersons(obj.id);
	};
		
	commit2 = function(loginForm, action) {
// 		  $("body").mLoading();
		  $("#" + loginForm).attr("method", "post");
		  $("#" + loginForm).attr("action", action);
		  $("#" + loginForm).submit();
	};
	
	// 强制正整数
	zzs = function(obj) {		
		if(obj.value.length==1){this.value=obj.value.replace(/[^1-9]/g,'')}else{obj.value=obj.value.replace(/\D/g,'')}
	};
	
	function numberCheck(num,len) {
		// 如果为负号则正常显示 
		if (num == '-') { return num;}
		
    //得到第一个字符是否为负号
    var t = num.charAt(0);
    //alert("t"+t)
    //先把非数字的都替换掉，除了数字和. 
    num = num.replace(/[^\d\.]/g,''); 
    //必须保证第一个为数字而不是. 
    num = num.replace(/^\./g,''); 
    //保证只有出现一个.而没有多个. 
    num = num.replace(/\.{2,}/g,'.'); 
    //保证.只出现一次，而不能出现两次以上 
    num = num.replace('.','$#$').replace(/\./g,'').replace('$#$','.');
    //保留小数
    if(len < 0) len = 0;
    num = Number(num).toFixed(len);
    //如果第一位是负号，则允许添加
    if(t == '-'){
      num = '-'+num;
       
       // 只能为正数
    	//num = num;
    }
    
    if (num == 0 || num == -0) {
    	num = '';
    }
    else {
    	num = Number(num);
    }
    return num;
	}
	
	// 禁用鼠标滚轮事件
	function stopScrollFun(evt) {  
	  evt = evt || window.event;  
	    if(evt.preventDefault) {  
	    // Firefox  
	      evt.preventDefault();  
	      evt.stopPropagation();  
	    } else {  
	      // IE  
	      evt.cancelBubble=true;  
	      evt.returnValue = false;  
	  }  
	  return false;  
	}
</script>
</head>
<body>
	<div data-role="page" id="page1">	
		<form id="contract"  data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>首达汽车定车合同</h1>
			<a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
		</div>
		
    <!-- 提示信息开始 -->
		<div data-role="popup" id="myConfirm" data-dismissible="false" data-transition="slideup" data-overlay-theme="b">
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
			
		<div data-role="main">
			<div class="ui-field-contain">
	      <label style="width:100%;">销售区域：</label>
			  <select id="aid" name="aid" style="width:80%">
					<c:if test="${not empty ywqy}">
	          <c:forEach items="${ywqy}" var="yw">
	            <option value="${yw.aid}">${yw.qy}</option>
	          </c:forEach>
	        </c:if>
					<option value="1147-9001">其它大区</option>
			  </select>
			  
			  <label style="margin-top:.8em;width:100%;">销售人员：</label>
			  <select id="salesUid" name="salesUid">
			    <option value="${user.ord}">${user.name}</option> 
			  </select>
			  
		    <!-- 客户列表开始 -->
			  <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
		      <h2>我的客户</h2>
		      <div class="ui-filterable">
	          <input id="myFilter" data-type="search" placeholder="根据名称搜索..">
		      </div>
		      
					<ul data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">
					  <c:forEach items="${requestScope.customers}" var="customer">
							<li>
							  <a href="#" onclick="comClick(this);" id="${customer.ord}">${customer.name}</a>
							</li>
					  </c:forEach>
					</ul>
					<c:if test="${empty requestScope.customers}">
					 <div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
					</c:if>
	      </div>
	      <!-- 客户列表结束-->
			  
			  <div class="ui-grid-a">
				  <label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户名称：</label>
					<div class="ui-block-a" style="width:85%">
						<input type="text" name="companyName" id="companyName" readonly placeholder="点击右侧查询按钮选择客户">
						<input type='hidden' id="company" name="company">
					</div>				
					<div class="ui-block-b" style="width:15%">
	          <a href="#overlayPanel" data-role="button" data-icon="search" data-iconpos="notext"></a>
	        </div>
		  	</div>
		  	
		  	<a href="#mypop" id="showm" style="display:none;" data-rel="popup" data-position-to="#person"></a>
		  	<div data-role="popup" id="mypop" class="ui-content" data-arrow="t">
		  	 <p style="color:red">请选择联系人！</p>
		  	</div>
		  	
				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系人： </label>
				<select id="person" name="person"><option value=''>请选择</option></select>

	      <label style="margin-top:.8em;width:100%;">个人客户：</label>
	      <div class="ui-grid-a">
	        <div class="ui-block-a" style="width: 25%">
	          <input type="text" name="khmc" id="khmc" placeholder="客户名">
	        </div>
	        <div class="ui-block-b" style="margin-left: 5px;width: 70%">
	          <input type="text" name="khdh" id="khdh" placeholder="电话">
	        </div>
	      </div>
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>合同日期：</label>
        <input type="date" data-field="date" id="htrqStr" name="htrqStr" readonly>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>出车日期：</label>
        <input type="date" data-field="date" id="ccrqStr" name="ccrqStr" readonly>
        <label style="margin-top:.8em;width:100%;">
	        <div style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px;width:100%;height:20px">车辆配置信息</div>
        </label>
        
       <label style="margin-top:.8em;width:100%;">新旧车：</label>
       <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
         <label><input type="radio" name="trans" id="trans1" value="0" checked>新车</label> 
         <label><input type="radio" name="trans" id="trans2" value="1">置换</label>
       </fieldset>
        
        
        <div id="xshDiv" style="display:none;">
	        <label style="margin-top:.8em;width:100%;color:red">是否新上户：</label>
	        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
	          <label><input type="radio" name="xsh" id="xsh1" value="0" checked>新车公告</label> 
	          <label><input type="radio" name="xsh" id="xsh2" value="1">原车手续</label>
	        </fieldset>
        </div>

        <label style="margin-top:.8em;width:100%;">销售方式：</label>
        <fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="salesType" id="salesType0" value="0" checked="checked">零售</label> 
          <label><input type="radio" name="salesType" id="salesType1" value="1">团购</label>
          <label><input type="radio" name="salesType" id="salesType2" value="2">转介绍</label>
        </fieldset>

        <label style="margin-top:.8em;width:100%;">动力类型：</label>
        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
          <label><input type="radio"  name="qydl" id="qydl1" value="1" checked>油</label>
          <label><input type="radio" name="qydl" id="qydl2" value="2">LNG</label>
          <label><input type="radio" name="qydl" id="qydl3" value="3">CNG</label>
        </fieldset>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>牵引车：</label>
        <input type="text" name="qyc" id="qyc" placeholder="牵引车型号">
	      
	      <label style="margin-top:.8em;width:100%;">挂车样式：</label>
	      <select id="gcys" name="gcys">
	        <c:if test="${not empty options.f1}">
	          <c:forEach items="${options.f1}" var="gcys">
	            <option value="${gcys.id}">${gcys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
				
				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：</label>
				<input type="text" style="text-align: center;" id="ggxx" name="ggxx" placeholder="长*宽*高">
				
				<label style="margin-top:.8em;width:100%;">车厢颜色：</label>
				<select id="cxys" name="cxys">
	        <c:if test="${not empty options.f2}">
	          <c:forEach items="${options.f2}" var="cxys">
	            <option value="${cxys.id}">${cxys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">大梁颜色：</label>
	      <select id="dlys" name="dlys">
          <c:if test="${not empty options.f29}">
            <c:forEach items="${options.f29}" var="f29">
              <option value="${f29.id}">${f29.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>数量：</label>
	      <input type="number" style="text-align:center;" id="count" name="count" value="1" placeholder="必填" readonly>
	      	      
	      <label style="margin-top:.8em;width:100%;">是否活运：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="sfhy" id="sfhy1" value="0">是</label> 
	        <label><input type="radio" name="sfhy" id="sfhy2" value="1" checked="checked">否</label>
	      </fieldset>
	      
	      <label style="margin-top:.8em;width:100%;">销售状态：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="salesStatus" id="salesStatus" value="1">样车</label>
	        <label><input type="radio" name="salesStatus" id="salesStatus" value="0" checked="checked">已定</label>
	      </fieldset>
	      	      
	      <label style="margin-top:.8em;width:100%;">牵引座：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="qyz" id="qyz1" value="0" checked="checked">自备</label> 
	        <label><input type="radio" name="qyz" id="qyz2" value="1">厂配</label>
	      </fieldset>
	      
	      <label style="margin-top:.8em;width:100%;">牵引销：</label>
        <select id="qyx" name="qyx">
          <c:if test="${not empty options.f3}">
            <c:forEach items="${options.f3}" var="qyx">
              <option value="${qyx.id}">${qyx.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>离地高：</label>
	      <input type="number" style="text-align:center;" id="ldgd" name="ldgd"  placeholder="必填" onmousewheel="stopScrollFun" onDOMMouseScroll="stopScrollFun">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>前置距：</label>
	      <input type="number" style="text-align:center;" id="qzj" name="qzj" placeholder="必填" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>后置距：</label>
	      <input type="number" style="text-align:center;" id="hzj" name="hzj" placeholder="必填" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>中心距：</label>
	      <input type="number" style="text-align:center;" id="zxj" name="zxj" placeholder="必填">
	      
	      <!-- 置换车配置信息 -->
	      <div id="jcpz1" style="display:none;width: 100%">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>空载黄油嘴离地高：</label>
					<input type="number" style="text-align:center;" id="hyz" name="hyz" placeholder="数字">
				</div>
				<div id="jcpz2" style="display:none;width: 100%">
					<label style="margin-top:.8em;width:100%;"><span id="s_qx" class="red">*</span>前悬：</label>
          <input type="number" style="text-align:center;" id="qx" name="qx" placeholder="数字">
          
          <label style="margin-top:.8em;width:100%;"><span id="s_zj" class="red">*</span>轴距：</label>
          <input type="number" style="text-align:center;" id="zj" name="zj" placeholder="数字">
          
          <label style="margin-top:.8em;width:100%;"><span id="s_zj" class="red">*</span>行车证外形尺寸：</label>
          <input type="text" style="text-align:center;" id="xcz" name="xcz" placeholder="外形尺寸">
	      </div>
	      
				<label style="margin-top:.8em;width:100%;width: 100%">车架：</label>
				<%-- 上翼板 --%>
				<div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="syb" name="syb" style="">
		          <c:if test="${not empty options.f4}">
		            <c:forEach items="${options.f4}" var="syb">
		              <option value="${syb.id}">${syb.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="sybbz" name="sybbz" style="">
              <option value="115">上宽115</option>
              <option value="140">上宽140</option>
            </select>
          </div>
        </div>
        
				<%-- 下翼板 --%>
				<div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="xyb" name="xyb">
		          <c:if test="${not empty options.f5}">
		            <c:forEach items="${options.f5}" var="xyb">
		             <option value="${xyb.id}">${xyb.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="xybbz" name="xybbz" style="">
              <option value="140">下宽140</option>
              <option value="160">下宽160</option>
            </select>
          </div>
        </div>
        
        <%-- 立板 --%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="lb" name="lb">
		          <c:if test="${not empty options.f6}">
		            <c:forEach items="${options.f6}" var="lb">
		             <option value="${lb.id}">${lb.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="lbbz" name="lbbz" style="">
              <option value="开孔">开孔</option>
              <option value="不开孔">不开孔</option>
            </select>
          </div>
        </div>
					      
	      <label style="margin-top:.8em;width:100%;">贯穿梁：</label>
	      <select id="gcl" name="gcl">
	        <c:if test="${not empty options.f8}">
	          <c:forEach items="${options.f8}" var="gcl">
	            <option value="${gcl.id}">${gcl.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">穿梁备注：</label>
	      <input type="text" style="text-align:center;" id="gclbz" name="gclbz" value="24根" placeholder="选填">
	
	      <label style="margin-top:.8em;width:100%;">边梁：</label>
	      <select id="bl" name="bl">
	        <c:if test="${not empty options.f9}">
	          <c:forEach items="${options.f9}" var="bl">
	            <option value="${bl.id}">${bl.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">防水槽：</label>
	      <select id="fsc" name="fsc">
          <c:if test="${not empty options.f26}">
            <c:forEach items="${options.f26}" var="fsc">
              <option value="${fsc.id}">${fsc.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢尺寸：</label>
	      <select id="cxcc" name="cxcc">
	        <c:if test="${not empty options.f25}">
	          <c:forEach items="${options.f25}" var="cxcc">
	            <option value="${cxcc.id}">${cxcc.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">方管：</label>
	      <select id="fg" name="fg">
	        <c:if test="${not empty options.f10}">
	          <c:forEach items="${options.f10}" var="fg">
	            <option value="${fg.id}">${fg.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢底板：</label>
	      <select id="cxdb" name="cxdb">
	        <c:if test="${not empty options.f11}">
	          <c:forEach items="${options.f11}" var="fg">
	            <option value="${fg.id}">${fg.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢底板备注：</label>
	      <input type="text" style="text-align: center;" name="cxdbbz" id="cxdbbz" placeholder="备注">
	      
	      <label style="margin-top:.8em;width:100%;">侧栏板样式：</label>
	      <select id="clbys" name="clbys">
	        <c:if test="${not empty options.f12}">
	          <c:forEach items="${options.f12}" var="clbys">
	            <option value="${clbys.id}">${clbys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">侧栏板备注：</label>
	      <input type="text" style="text-align: center;" name="clbbz" id="clbbz" placeholder="备注">
	      
	      <label style="margin-top:.8em;width:100%;">后门样式：</label>
	      <select id="hmys" name="hmys">
	        <c:if test="${not empty options.f13}">
	          <c:forEach items="${options.f13}" var="hmys">
	            <option value="${hmys.id}">${hmys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;;"><span style="color: #FF0000">蓬杆单侧开孔：</span></label>
        <input type="text" style="text-align: center;" name="pgksl" id="pgksl" placeholder="可备注">
	      
	      <label style="margin-top:.8em;width:100%;">蓬杆数量：</label>
	      <input type="number" style="text-align: center;" name="pgsl" id="pgsl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量">
	      
	      <label style="margin-top:.8em;width:100%;">爬梯：</label>
	      <select id="pt" name="pt">
          <c:if test="${not empty options.f27}">
            <c:forEach items="${options.f27}" var="pt">
              <option value="${pt.id}">${pt.pname}</option>
            </c:forEach>
          </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">小框：</label>
	      <select id="xk" name="xk">
	        <c:if test="${not empty options.f24}">
	          <c:forEach items="${options.f24}" var="xk">
	            <option value="${xk.id}">${xk.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
        
	      <label style="margin-top:.8em;width:100%;">紧绳器：</label>
	      <input type="text" style="text-align: center;" name="jsq" id="jsq" placeholder="可备注">
	      
	      <label style="margin-top:.8em;width:100%;">工具箱左：</label>
	      <select id="gjxz" name="gjxz">
	        <c:if test="${not empty options.f14}">
	          <c:forEach items="${options.f14}" var="gjxz">
	            <option value="${gjxz.id}">${gjxz.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">工具箱右：</label>
	      <select id="gjxy" name="gjxy">
	        <c:if test="${not empty options.f15}">
	          <c:forEach items="${options.f15}" var="gjxy">
	            <option value="${gjxy.id}">${gjxy.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">备胎支架：</label>
	      <select id="btzj" name="btzj">
	        <c:if test="${not empty options.f16}">
	          <c:forEach items="${options.f16}" var="btzj">
	            <option value="${btzj.id}">${btzj.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">升降器：</label>
        <select id="sjq" name="sjq">
          <c:if test="${not empty options.f28}">
            <c:forEach items="${options.f28}" var="sjq">
              <option value="${sjq.id}">${sjq.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;">ABS：</label>
	      <select id="abs" name="abs">
	        <c:if test="${not empty options.f17}">
	          <c:forEach items="${options.f17}" var="abs">
	            <option value="${abs.id}">${abs.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">继动阀：</label>
	      <select id="jdf" name="jdf">
	        <c:if test="${not empty options.f18}">
	          <c:forEach items="${options.f18}" var="jdf">
	            <option value="${jdf.id}">${jdf.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">前支腿：</label>
	      <select id="qzt" name="qzt">
	        <c:if test="${not empty options.f19}">
	          <c:forEach items="${options.f19}" var="qzt">
	            <option value="${qzt.id}">${qzt.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">水包空：</label>
	      <select id="sbk" name="sbk">
	        <c:if test="${not empty options.f20}">
	          <c:forEach items="${options.f20}" var="sbk">
	            <option value="${sbk.id}">${sbk.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      	      
	      <label style="margin-top:.8em;width:100%;">板簧：</label>
	      <label id="bhxzDiv" style="display:none;width:100%">
		      <select id="bhxz" name="bhxz">
		       <option value="0">自备</option>
		       <option value="1">厂配</option>
		      </select>
	      </label>
        <select id="bh" name="bh">
          <c:if test="${not empty options.f7}">
            <c:forEach items="${options.f7}" var="bh">
              <option value="${bh.id}">${bh.pname}</option>
            </c:forEach>
          </c:if>
        </select>  
        
        <label style="margin-top:.8em;width:100%;">车轴：</label>
        <select id="cz" name="cz">
          <c:if test="${not empty options.f23}">
            <c:forEach items="${options.f23}" var="cz">
              <option value="${cz.id}">${cz.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;">轮圈：</label>
         <div class="ui-grid-a">
           <div class="ui-block-a" style="width:70%">
             <select id="gq" name="gq">
                <c:if test="${not empty options.f21}">
                  <c:forEach items="${options.f21}" var="lut">
                    <option value="${lut.id}">${lut.pname}</option>
                  </c:forEach>
                </c:if>
              </select>
           </div>        
           <div class="ui-block-b" style="width:25%">
            <input type="number" id="gqsl" name="gqsl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量">
           </div>
        </div>
	      
	      <label style="margin-top:.8em;width:100%;">轮胎：</label>
	      <div class="ui-grid-a">
          <div class="ui-block-a" style="width: 60%">
            <select id="ltxh" name="ltxh">
		          <c:if test="${not empty options.f22}">
		            <c:forEach items="${options.f22}" var="lut">
		              <option value="${lut.id}">${lut.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left: 5px;width: 35%">
            <input type="number" name="ltsl" id="ltsl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量">
          </div>
        </div>
        	      
	      <label style="margin-top:.8em;width:100%;">上叉车：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="scc" id="scc1" value="0">是</label>
	        <label><input type="radio" name="scc" id="scc2" value="1" checked="checked">否</label>
	      </fieldset>
	      
	      <label style="margin-top:.8em;width:100%;">青藏线：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="qzx" id="qzx1" value="0" style="padding: 1px">是</label>
	        <label><input type="radio" name="qzx" id="qzx2" value="1" checked="checked">否</label>
	      </fieldset>
	      
	      <label style="margin-top:.8em;width:100%;;color:red">区域做车标准：</label>
	      <input type="text" id="qybz" name="qybz" placeholder="必须带客户区域">
	      
	      <label style="width:100%">
	       <div style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px">价格及选配</div>
	      </label>
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>标准单价(元)：</label>
        <input type="number" style="text-align:center;" id="price" name="price" placeholder="请输入单价" onkeyup="zzs(this)" onafterpaste="zzs(this)">
     
        <label style="margin-top:.8em;width:100%;">加配价(元)：</label>
        <input style="text-align:center;" type="number" id="jpj" name="jpj" placeholder="填写下面[其它选装项]的加配价后自动计算" readonly>
        
        <!-- 有价格查看权 -->
        <c:if test="${hasYhjRole}">
	        <label style="margin-top:.8em;width:100%;">优惠价(元)：</label>
	        <input style="text-align:center;" type="number" id="yhj" name="yhj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="选填优惠价">
	        <label style="margin-top:.8em;width:100%;color:red">实际优惠价：</label>
	        <input style="text-align:center;" type="number" id="sjyh" name="sjyh" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="优惠（元）">
        </c:if>
        
        <label style="margin-top:.8em;width:100%;">运费(元)：</label>
        <input style="text-align:center;" type="number" id="yf" name="yf" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="选填运费">
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>成交价(元)：</label>
        <input style="text-align:center;" type="number" id="cjj" name="cjj" placeholder="标准单价+加配价-优惠价+运费(自动计算)" readonly>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>定金(元)：</label>
        <input style="text-align:center;" type="number" id="dj" name="dj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="定金(元)">

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户返利(元)：</label>
        <input style="text-align:center;" type="number" id="khfl" name="khfl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数字/0">
	      
	      <label style="margin-top:.8em;width:100%;">其它选装项：</label>
	      <script type="text/javascript">
	       $(function() {
	    	   
	    	   $.fn.selectRange = function(start, end) {  
    		    return this.each(function() {  
   		        if (this.setSelectionRange) {  
 		            this.focus();  
 		            this.setSelectionRange(start, end);  
   		        } else if (this.createTextRange) {  
 		            var range = this.createTextRange();  
 		            range.collapse(true);  
 		            range.moveEnd('character', end);  
 		            range.moveStart('character', start);  
 		            range.select();  
   		        }  
    		    });  
	    		};
	    	   
	    	   var ser = 2;
	    	   // 动态添加备注信息   
	    	   $("#addBz").click(function() {
	    		   $("#qtxz").append(
								'<div class="ui-grid-a">' +
								'<div class="ui-block-a" style="width: 80%">' +
		    				  '<textarea rows="1" cols="50" id="bz'+ser+'" name="bzList">'+ser+'、</textarea>' +
								'</div>' +
								'<div class="ui-block-b" style="width:18%;float:right">' +
								  '<input type="text" id="cprice'+ser+'" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="加配价">' +
								'</div>' +
								'</div>'
	    		   ).trigger("create");
	    		   // 文字后焦点
	    		   $("#bz"+ser).selectRange(3,5);
	    		   ser++;
	    	   });
	       });
	      </script>
	      <div id="qtxz" style="width:100%;">
		      <div class="ui-grid-a">
	          <div class="ui-block-a" style="width: 80%">
	            <textarea rows="1" cols="50" id="bz1" name="bzList">1、</textarea>
	          </div>
	          <div class="ui-block-b" style="width:18%;float:right">
	            <input type="text" id="cprice1" name="cpriceList" style="height:50px" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="加配价">
	          </div>
	        </div>
	      </div>
        <a href="#" id="addBz" style="color: red" class="ui-btn">添加选装</a>

				<div style="text-align: center;">
					<a href="#" id="commit" style="width:100%" data-role="button" data-ajax="false">提交</a>
				</div>
				
			  <div style="height:20px;"></div>
	    </div>
	  </div>  
    
<!--     <div data-role="footer" data-position="fixed" onclick="backTop()"> -->
<!--       <h1>返回顶端</h1> -->
<!--     </div> -->
    
<!--     <div id="footer" data-role="footer" data-position="fixed"> -->
<!-- 	    <div data-role="navbar"> -->
<!-- 	      <ul> -->
<!-- 		      <li> -->
<!-- 		          <a href="#" data-icon="comment">消息</a> -->
<!-- 		      </li> -->
<!-- 		      <li> -->
<!-- 		         <a href="#" data-icon="user">联系人</a> -->
<!-- 		      </li> -->
<!-- 		      <li> -->
<!-- 		        <a href="#" data-icon="star">动态</a> -->
<!-- 		      </li> -->
<!-- 	      </ul> -->
<!-- 	    </div> -->
<!--     </div> -->
			<div id="dateBox"></div>
    <%--<c:import url="../picture.jsp"/>--%>
	</form>
		<div data-role="content">

		</div>
 </div>
</body>
</html>