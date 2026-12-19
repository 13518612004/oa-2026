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
  <%--<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css">--%>
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/contract/contractBg.js?v=20240522'/>"></script>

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
    //     .focus(function() {
    //   ltext = $(this).attr('id') + '^^' +$(this).find('option:selected').text();
    //   console.log(ltext);
    // });
	 
	  // 用于点击【添加选装项】的序列号
	  var ser = $("#serNumb").val();
    
    // 引入日历盒
    // $("#dateBox").DateTimePicker();
    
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
  
    // 加载客户信息
    getPersons("${detail.company}", 1);
    
    $("#home").click(function() {
      $("body").mLoading();
      window.location = "/oa/contract/init";
    });

    // 初始化预提日期220705
    $('#ccrqStr').mdater();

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
      // 预提日期
      if ($("#ccrqStr").val().trim() == "") {
        serId++;
        info += serId + "、【预提日期】不能为空！<br>\n"
      }
      // 牵引车
      if ($("#qyc").val().trim() == "") {
        serId++;
        info += serId + "、【牵引车】不能为空！<br>\n"
      }
      // 客户名称 
//       if ($("#company").val().trim() == "") {
//         serId++;
//         info += serId + "、【客户名称 】不能为空！<br>\n"
//       }
      // 联系人
//       if ($("#person").val().trim() == "") {
//         serId++;
//         info += serId + "、【联系人】不能为空！<br>\n"
//       }
      // 规格型号
      if ($("#ggxx").val().trim() == "") {
        serId++;
        info += serId + "、【规格型号】不能为空！<br>\n"
      }
      // 离地高
      if ($("#ldgd").val().trim() == "") {
        serId++;
        info += serId + "、【离地高】不能为空！<br>\n"
      }
      // 前置距
      if ($("#qzj").val().trim() == "") {
        serId++;
        info += serId + "、【前置距】不能为空！<br>\n"
      }
      // 后置距
      if ($("#hzj").val().trim() == "") {
        serId++;
        info += serId + "、【后置距】不能为空！<br>\n"
      }
      // 中心距
      if ($("#zxj").val().trim() == "") {
        serId++;
        info += serId + "、【中心距】不能为空！<br>\n"
      }
      
      // 如果选择置换车，则以下项目不得为空
      if ($("input[name='trans']:checked").val() == 1) {
        
        // 空载黄油嘴离地高
        if ($("#hyz").val().trim() == "") {
          serId++;
          info += serId + "、【黄油嘴离地高】不能为空！<br>\n"
        }
        
        // 置换车用原车手续时验证
        if ($("input[name='xsh']:checked").val() == 1) {
        
	        // 前悬 
	        if ($("#qx").val().trim() == "") {
	          serId++;
	          info += serId + "、【前悬】不能为空！<br>\n"
	        }    
	        // 轴距
	        if ($("#zj").val().trim() == "") {
	          serId++;
	          info += serId + "、【轴距】不能为空！<br>\n"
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
        info += serId + "、【成交价】不能为空！"
      }
      
      // 成交单价
      if (Number($("#cjj").val()) <= 0) {
        serId++;
        info += serId + "、【成交价】必须大于零！"
      }

      // // 客户返利
      // if ($("#khfl").val().trim() == '') {
      //   serId++;
      //   info += serId + "、【客户返利】不能为空！<br>\n"
      // }

      if ($('#flag').val() == 1) {
        // 生成变更数据
        var bgData = {};
        // 循环合同变更明细，获取符合选项配置的项目
        $('textarea[name=bzList]').each(function () {
          console.log($(this).val() + '-' + $(this).attr('modelId') + '-' + $(this).attr('type') + '-' + $(this).attr('cval'));
          bgData[$(this).attr('modelId')] = $(this).attr('cval');
        });
        var xx = JSON.stringify(bgData);
        console.log("变更bgData："+ (Object.keys(bgData).length === 0));
        console.log("变更Json："+ xx);
        console.log("变更Json length："+ xx.length);
        $('#bgzc').val(JSON.stringify(bgData));
      }

      $('[name="bzList"]').each(function(i) {
        $(this).val($.trim($(this).val()));
        if ($(this).val() == '' && $('[name="cpriceList"]').eq(i).val() != 0) {
          serId++;
          info += spliceInfo(serId, '差价'+$('[name="cpriceList"]').eq(i).val()+'元', '备注为空不允许填差价')
        }
      });

      if (info.length > 0) {
        $("#data").html(info);
        $("#infoP").click();
      }
      else {
        $(this).hide(100);
        // alert('显示提交！');
        //  TODO: 临时修改
        commit2("htxg", "updateHt");
      }
    });
    
    // 查询客户信息
    $("#queryKh").click(function() {
      
    });
    
    // 给联系人隐藏域赋值
    $("#person").change(function() {
      // ('#lxr option:first').attr('selected','selected');
//      $('#lxr').find("option").eq(2).prop("selected",true);
      //alert($("#lxr").val());
//      $("#person").val($("#lxr").val());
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
    

    // 成交价不得小于零
    checkCjj = function() {
      var cjj = $("#cjj");
      if (cjj.val() <= 0) {
        alert("成交价必须大于零！");
      }
    };
    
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
     // TODO: 待变更2310
     // 动态添加备注信息   
     $("#addBz").click(function() {
       $("#qtxz").append(
          '<div class="ui-grid-a">' +
            '<div class="ui-block-a" style="width: 73%">' +
              '<textarea rows="1" cols="50" id="bz'+ser+'" name="bzList" placeholder="不用写序号，系统自动生成"></textarea>' +
            '</div>' +
            '<div class="ui-block-b" style="width:25%;float:right">' +
              '<input type="text" id="cprice'+ser+'" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">' +
            '</div>' +
          '</div>'
       ).trigger("create");
       // 文字后焦点
       // $("#bz"+ser).selectRange(0,1);
       $("#bz"+ser).focus();
       ser++;
     });
     
  // 动态计算加配价
    $("body").delegate(".cprice_input", "keyup", function() {
      if($("#price").val() == "") {
        alert("请输入【标准单价】！");
        $("#price").focus();
        $(this).val("0");
      }

      // var sumPrice = 0;
      // 新增原加配件价格计算 231125
      var sumPrice = ($('#flag').val() == 1) ? Number($('#jpj_last').val()) : 0;
      $("input[name='cpriceList']").each(function() {
        sumPrice += Number($(this).val());
      });    
      
	    $("#jpj").val(sumPrice);
	    $("#jpj").keyup();
    });
    
//     // 新旧选项事件
//     $("[name=trans]").change(function() {
// 	    if ($(this).val() == 1) { // 旧车
// 	      $("#jcpz").show();
// 	      $("#xshDiv").show();
// 	    }
// 	    else if ($(this).val() == 0) { // 新车
// 	      $("#jcpz").hide();
// 	      $("#xshDiv").hide();
// 	      $("input[name='xsh']").removeAttr('checked').checkboxradio('refresh'); // 取消选中项 
// 	      $("input[name='xsh']:first").prop("checked",true).checkboxradio('refresh'); // 选中第一个
// 	    }
//     });
    
    // 新旧选项事件
    $("[name=trans]").change(function() {
        if ($(this).val() == 1) { // 旧车
          $("#jcpz1").show();
          //$("#xshDiv").show();
          $("#bhxzDiv").show();// 板簧：自备 选配
          $("[class='xshcls']").show();
        }
        else if ($(this).val() == 0) { // 新车
          $("#jcpz1").hide();
          $("#jcpz2").hide();
//           $("#xshDiv").hide();
          $("[class='xshcls']").show();
          $("#bhxzDiv").hide(); // 板簧：自备 选配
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
    
    // 重新核算成交价
    calcCjj();

    // 套餐不允许变更 231008add
    // $("#pack").attr('disabled', 'true');
    // // 车轴出定制款外不允许变更 231008add
    // if ($('#pack').val() != '定制版') {
    //   $("#cz").attr('disabled', 'true');
    // }
  }); // $ end
  
  
  // 查询联系人
  getPersons = function(customerId, flag) {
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
        
        // 页面初始加载联系人
        if (flag == 1) {
	        var per = "${detail.person}"; 
	        	
	        //$("#person option").find("option[val="+per+"]").attr("selected",true);
// 	        alert("per:"+per);
	        $("#person option").each(function() {
	        	if ($(this).val() == per) {
	        		$(this).attr("selected",true);
	        	}
	        });
        }
        
        $("#person").change();
        if (flag !== 1) {        
	        // 锚点到牵引车
	        //$('body,html').animate({scrollTop: $('#qyc').offset().top}, 500);
	
	        // 延时提示选择联系人
	        setTimeout('$("#showm").click()',500); 
        }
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
  
  //合同详情
  htDetail = function(id) {
    $("#conListId").val(id);
    commit2("htxg", "getContractDetail");
  }
</script>
</head>
<body>
  <div data-role="page" id="page1"> 
    <form id="htxg"  data-ajax="false">
      <input type="hidden" id="funId" name="funId" value="${detail.contractId}">
      <div data-role="header" data-position="fixed">
        <a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
        <h1>首达汽车定车合同</h1>
        <a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="ui-icon-up" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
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
        <label>销售区域：<span style="margin-left: 20px">${detail.areaName}</span></label>
<!--         <select id="aid" name="aid" style="width:80%"> -->
<%--           <c:if test="${not empty ywqy}"> --%>
<%--             <c:forEach items="${ywqy}" var="yw"> --%>
<%--               <option value="${yw.aid}">${yw.qy}</option> --%>
<%--             </c:forEach> --%>
<%--           </c:if> --%>
<!--           <option value="1147-9001">其它大区</option> -->
<!--         </select> -->
        <label style="margin-top:.8em;width:100%;">销售人员：
          <span style="margin-left: 20px">${detail.salesUser}</span>
        </label>
<!--         <select id="salesUid" name="salesUid"> -->
<%--           <option value="${user.ord}">${user.name}</option>  --%>
<!--         </select> -->
        
        <!-- 客户列表开始 -->
        <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
          <h2>我的客户</h2>
          <div class="ui-filterable">
            <input id="myFilter" data-type="search" placeholder="根据名称搜索..">
          </div>
          
          <ul data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">
            
            <c:forEach items="${requestScope.customers}" var="customer">
              <li>
                <a href="#" onclick="comClick(this);" id="${customer.ord}">${customer.ord}-${customer.name}</a>
                <c:if test="${detail.company eq customer.ord}"><c:set var="comName" value="${customer.name}" /></c:if>
              </li>
            </c:forEach>
          </ul>
          <c:if test="${empty requestScope.customers}">
           <div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
          </c:if>
        </div>
        <!-- 客户列表结束-->
        
        <label style="margin-top:.8em;width:100%;">客户名称：<span style="margin-left: 20px">${detail.companyName}</span></label>
        
<!--         <div class="ui-grid-a"> -->
<!--           <label for="khname" style="margin-top: .8em">客户名称：</label> -->
<!--           <div class="ui-block-a" style="width:100%"> -->
<%--             <input type="text" name="companyName" id="companyName" readonly placeholder="点击右侧查询按钮选择客户" value="${detail.companyName}"> --%>
<%--             <input type='text' id="company" name="company" value="${detail.company}"> --%>
<!--           </div>         -->
<!--           <div class="ui-block-b" style="width:15%"> -->
<!--             <a href="#overlayPanel" data-role="button" data-icon="search" data-iconpos="notext"></a> -->
<!--           </div> -->
<!--         </div> -->
        
<!--         <a href="#mypop" id="showm" style="display:none;" data-rel="popup" data-position-to="#person"></a> -->
<!--         <div data-role="popup" id="mypop" class="ui-content" data-arrow="t"> -->
<!--          <p style="color:red">请选择联系人！</p> -->
<!--         </div> -->
        
        <label style="margin-top:.8em;width:100%;">联  系  人：<span style="margin-left: 25px">${detail.lxrxx}</span></label>
<!--         <select id="person" name="person"><option value=''>请选择</option></select> -->

        <label style="margin-top:.8em;width:100%;">个人客户：</label>
        <label class="ui-grid-a">
          <div class="ui-block-a" style="width: 25%">
            <input type="text" name="khmc" id="khmc" placeholder="客户名" lname="个人名称：" value="${detail.khmc}" AUTOCOMPLETE="off">
          </div>
          <div class="ui-block-b" style="margin-left: 5px;width: 70%">
            <input type="text" name="khdh" id="khdh" placeholder="电话" lname="个人电话：" value="${detail.khdh}" AUTOCOMPLETE="off">
          </div>
        </label>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>合同日期：</label>
        <input type="text" data-field="date" id="htrqStr" name="htrqStr" lname="合同日期：" readonly value='<fmt:formatDate value="${detail.htrq}" pattern="yyyy-MM-dd"/>'>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>预提日期：</label>
        <input type="text" data-field="date" id="ccrqStr" name="ccrqStr" lname="预提日期：" readonly value='<fmt:formatDate value="${detail.ccrq}" pattern="yyyy-MM-dd"/>'>
        
        <label style="margin-top:10px;text-align:center;width:100%;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px">车辆配置信息</label>
                
        <label style="margin-top:.8em;width:100%;">销售方式：</label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="salesType" id="salesType0" value="0" lname="销售方式：" <c:if test="${detail.salesType eq 0 }">checked</c:if>>零售</label>
          <label><input type="radio" name="salesType" id="salesType1" value="1" lname="销售方式："  <c:if test="${detail.salesType eq 1 }">checked</c:if>>团购</label>
          <label><input type="radio" name="salesType" id="salesType2" value="2" lname="销售方式："  <c:if test="${detail.salesType eq 2 }">checked</c:if>>转介绍</label>
        </fieldset>
        
        <label style="margin-top:.8em;width:100%;">新旧车：</label>
        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
          <label><input type="radio" name="trans" id="trans1" value="0" lname="新旧车：" <c:if test="${detail.trans eq 0}">checked="checked"</c:if>>新车</label>
<%--          <label><input type="radio" name="trans" id="trans2" value="1" lname="新旧车：" <c:if test="${detail.trans eq 1}">checked="checked"</c:if>>置换</label>--%>
        </fieldset>
        
         <div id="xshDiv" <c:if test="${detail.trans eq 0}">style="display:none"</c:if>>
          <label class="xshcls" style="margin-top:.8em;width:100%;"><span class="red">车辆手续：</span></label>
          <fieldset class="xshcls" data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
            <label><input type="radio" name="xsh" id="xsh1" value="0" lname="车辆手续：" <c:if test="${detail.xsh eq 0}">checked="checked"</c:if>>新车公告</label>
            <label><input type="radio" name="xsh" id="xsh2" value="1" lname="车辆手续：" <c:if test="${detail.xsh eq 1}">checked="checked"</c:if>>原车手续</label>
          </fieldset>
        </div>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>牵引车：</label>
        <label style="width: 100%"><input type="text" name="qyc" id="qyc" placeholder="牵引车型号" lname="牵引车：" value="${detail.qyc}" AUTOCOMPLETE="off"></label>
        
        <label style="margin-top:.8em;width:100%;">动力类型：</label>
        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
          <label><input type="radio" style="font-size: 12px" name="qydl" id="qydl1" lname="动力类型：" value="1" <c:if test="${detail.qydl eq 1 }">checked</c:if>>油</label>
          <label><input type="radio" class="ui-radio" name="qydl" id="qydl2" value="2" lname="动力类型：" <c:if test="${detail.qydl eq 2 }">checked</c:if>>LNG</label>
          <label><input type="radio" class="ui-radio" name="qydl" id="qydl3" value="3" lname="动力类型：" <c:if test="${detail.qydl eq 3 }">checked</c:if>>CNG</label>
          <label><input type="radio" class="ui-radio" name="qydl" id="qydl4" value="4" lname="动力类型：" <c:if test="${detail.qydl eq 4 }">checked</c:if>>电</label>
          <label><input type="radio" class="ui-radio" name="qydl" id="qydl5" value="5" lname="动力类型：" <c:if test="${detail.qydl eq 5 }">checked</c:if>>甲醇</label>
          <label><input type="radio" class="ui-radio" name="qydl" id="qydl6" value="6" lname="动力类型：" <c:if test="${detail.qydl eq 6 }">checked</c:if>>氢</label>
        </fieldset>
        
        <label style="margin-top:.8em;width:100%;">挂车样式：</label>
        <select id="gcys" name="gcys" lname="挂车样式：">
          <c:if test="${not empty options.f1}">
            <c:forEach items="${options.f1}" var="gcys">
              <option value="${gcys.id}" <c:if test="${detail.gcys eq gcys.id }">selected</c:if>>${gcys.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>套餐类型：</label>
        <select id="pack" name="pack" lname="套餐类型：" disabled>
          <c:if test="${detail.pack eq '凤火轮超级盘刹版'}"><option value="凤火轮超级盘刹版" selected>凤火轮超级盘刹版</option></c:if>
          <c:if test="${detail.pack eq '凤火轮超级盘刹升级版'}"><option value="凤火轮超级盘刹升级版" selected>凤火轮超级盘刹升级版</option></c:if>
          <c:if test="${detail.pack eq '超级轻量化版'}"><option value="超级轻量化版" selected>超级轻量化版</option></c:if>
          <c:if test="${detail.pack eq '富华畅销版'}"><option value="富华畅销版" selected>富华畅销版</option></c:if>
          <c:if test="${detail.pack eq '通用版'}"><option value="通用版" selected>通用版</option></c:if>
        </select>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：</label>
        <input type="text" style="text-align: center;" id="ggxx" name="ggxx" placeholder="必填" lname="规格型号：" value="${detail.ggxx}" AUTOCOMPLETE="off">
        
        <label style="margin-top:.8em;width:100%;">车厢颜色：</label>
        <select id="cxys" name="cxys" lname="车厢颜色：">
          <c:if test="${not empty options.f2}">
            <c:forEach items="${options.f2}" var="cxys">
              <option value="${cxys.id}" <c:if test="${detail.cxys eq cxys.id }">selected</c:if>>${cxys.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">大梁颜色：</label>
        <select id="dlys" name="dlys" lname="大梁颜色：">
          <c:if test="${not empty options.f29}">
            <c:forEach items="${options.f29}" var="dlys">
              <option value="${dlys.id}" <c:if test="${detail.dlys eq dlys.id }">selected</c:if>>${dlys.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">漆面：</label>
        <select id="qm" name="qm" lname="漆面：">
          <c:if test="${not empty options.f48}">
            <c:forEach items="${options.f48}" var="f48">
              <option value="${f48.id}" <c:if test="${detail.qm eq f48.id}">selected</c:if>>${f48.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>数量：</label>
        <input type="number" style="text-align:center;" id="count" name="count" value="1" placeholder="必填" readonly  value="${detail.count}">
        
<!--        <label style="margin-top:.8em;width:100%;">标准单价(元)：</label> -->
<!--        <input type="number" style="text-align:center;" id="price" name="price" placeholder="必填"> -->
        
        <label style="margin-top:.8em;width:100%;">是否活运：</label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="sfhy" id="sfhy1" value="0" lname="活运：" <c:if test="${detail.sfhy eq 0 }">checked</c:if>>是</label>
          <label><input type="radio" name="sfhy" id="sfhy2" value="1" lname="活运：" <c:if test="${detail.sfhy eq 1 }">checked</c:if>>否</label>
        </fieldset>
        
        <label style="margin-top:.8em;width:100%;">销售状态：</label>
<%--        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">--%>
<%--          <label><input type="radio" name="salesStatus" id="salesStatus1" value="1" lname="销售状态：" <c:if test="${detail.salesStatus eq 1 }">checked</c:if>>样车</label>--%>
<%--          <label><input type="radio" name="salesStatus" id="salesStatus0" value="0" lname="销售状态：" <c:if test="${detail.salesStatus eq 0 }">checked</c:if>>已定</label>--%>
<%--        </fieldset>--%>

        <c:if test="${detail.salesStatus eq 1 }"><label><input type="text" value="样车" readonly></label></c:if>
        <c:if test="${detail.salesStatus eq 0 }"><label><input type="text" value="已定" readonly></label></c:if>
<%--        <label><input type="input" value="0" <c:if test="${detail.salesStatus eq 0 }">checked</c:if>>已定</label>--%>

        <%--<label style="margin-top:.8em;width:100%;">牵引座：</label>--%>
        <%--<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">--%>
          <%--<label><input type="radio" name="qyz" id="qyz1" value="0" lname="牵引座：" <c:if test="${detail.qyz eq 0 }">checked</c:if>>自备</label>--%>
          <%--<label><input type="radio" name="qyz" id="qyz2" value="1" lname="牵引座：" <c:if test="${detail.qyz eq 1 }">checked</c:if>>厂配</label>--%>
        <%--</fieldset>--%>
        
        <label style="margin-top:.8em;width:100%;">牵引销：</label>
        <select id="qyx" name="qyx" lname="牵引销：">
          <c:if test="${not empty options.f3}">
            <c:forEach items="${options.f3}" var="qyx">
              <option value="${qyx.id}" <c:if test="${detail.qyx eq qyx.id }">selected</c:if>>${qyx.pname}</option>
            </c:forEach>
          </c:if>
        </select>
                
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>离地高：</label>
        <input type="number" style="text-align:center;" id="ldgd" name="ldgd" lname="离地高：" placeholder="必填" value="${detail.ldgd}">
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>前置距：</label>
        <input type="number" style="text-align:center;" id="qzj" name="qzj" lname="前置距：" placeholder="必填" value="${detail.qzj}">
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>后置距：</label>
        <input type="number" style="text-align:center;" id="hzj" name="hzj" lname="后置距：" placeholder="必填" value="${detail.hzj}">
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>中心距：</label>
        <input type="number" style="text-align:center;" id="zxj" name="zxj" lname="中心距：" placeholder="必填" value="${detail.zxj}">
        
        <!-- 置换车配置信息 -->
        <div id="jcpz1" data-role="content" class="wid" <c:if test="${detail.trans eq 0}">style="display:none;"</c:if>>
          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>空载黄油嘴离地高：</label>
          <input type="number" style="text-align:center;" id="hyz" name="hyz" lname="空载黄油嘴离地高：" placeholder="必填" value="${detail.hyz}">
        </div>
        <div id="jcpz2"  data-role="content" <c:if test="${detail.xsh eq 0 or detail.trans eq 0}">style="display:none;"</c:if>>
          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>前悬：</label>
          <input type="number" style="text-align:center;" id="qx" name="qx" lname="前悬：" placeholder="必填" value="${detail.qx}">
          
          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>轴距：</label>
          <input type="number" style="text-align:center;" id="zj" name="zj" lname="轴距：" placeholder="必填" value="${detail.zj}">
          
          <label style="margin-top:.8em;width:100%;"><span id="s_zj" class="red">*</span>行车证外形尺寸：</label>
          <input type="text" style="text-align:center;" id="xcz" name="xcz" lname="行车证外形尺寸：" value="${detail.xcz}" placeholder="必填" AUTOCOMPLETE="off">
        </div>
        
        <label style="margin-top:.8em;width:100%;">车架：</label>
        <%-- 上翼板 --%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="syb" name="syb" style="" lname="车架：">
              <c:if test="${not empty options.f4}">
                <c:forEach items="${options.f4}" var="syb">
                  <option value="${syb.id}" <c:if test="${detail.syb eq syb.id }">selected</c:if>>${syb.pname}</option>
                </c:forEach>
              </c:if>
            </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="sybbz" name="sybbz" lname="车架：">
              <option value="115" <c:if test="${detail.sybbz eq '115'}">selected</c:if>>上宽115</option>
              <option value="140" <c:if test="${detail.sybbz eq '140'}">selected</c:if>>上宽140</option>
              <option value="146" <c:if test="${detail.sybbz eq '146'}">selected</c:if>>上宽146</option>
            </select>
          </div>
        </div>
        
        <%-- 下翼板 --%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="xyb" name="xyb" lname="车架：">
              <c:if test="${not empty options.f5}">
                <c:forEach items="${options.f5}" var="xyb">
                 <option value="${xyb.id}" <c:if test="${detail.xyb eq xyb.id }">selected</c:if>>${xyb.pname}</option>
                </c:forEach>
              </c:if>
            </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="xybbz" name="xybbz" style="" lname="车架：">
              <option value="140" <c:if test="${detail.xybbz eq '140'}">selected</c:if>>下宽140</option>
              <option value="160" <c:if test="${detail.xybbz eq '160'}">selected</c:if>>下宽160</option>
              <option value="146" <c:if test="${detail.xybbz eq '146'}">selected</c:if>>下宽146</option>
            </select>
          </div>
        </div>
        
        <%-- 立板 --%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="lb" name="lb" lname="车架：">
              <c:if test="${not empty options.f6}">
                <c:forEach items="${options.f6}" var="lb">
                 <option value="${lb.id}" <c:if test="${detail.lb eq lb.id }">selected</c:if>>${lb.pname}</option>
                </c:forEach>
              </c:if>
            </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="lbbz" name="lbbz" style="" lname="车架：">
              <option value="开孔" <c:if test="${detail.lbbz eq '开孔'}">selected</c:if>>开孔</option>
              <option value="不开孔" <c:if test="${detail.lbbz eq '不开孔'}">selected</c:if>>不开孔</option>
            </select>
          </div>
        </div>
         
<!--         <select id="xyb" name="xyb"> -->
<%--           <c:if test="${not empty options.f5}"> --%>
<%--             <c:forEach items="${options.f5}" var="xyb"> --%>
<%--              <option value="${xyb.id}" <c:if test="${detail.xyb eq xyb.id }">selected</c:if>>${xyb.pname}</option> --%>
<%--             </c:forEach> --%>
<%--           </c:if> --%>
<!--           </select> -->
<!--         <select id="lb" name="lb"> -->
<%--           <c:if test="${not empty options.f6}"> --%>
<%--             <c:forEach items="${options.f6}" var="lb"> --%>
<%--              <option value="${lb.id}" <c:if test="${detail.lb eq lb.id }">selected</c:if>>${lb.pname}</option> --%>
<%--             </c:forEach> --%>
<%--           </c:if> --%>
<!--         </select> -->
                
        <label style="margin-top:.8em;width:100%;">横梁：</label>
        <select id="gcl" name="gcl" lname="横梁：">
          <c:if test="${not empty options.f8}">
            <c:forEach items="${options.f8}" var="gcl">
              <option value="${gcl.id}" <c:if test="${detail.gcl eq gcl.id }">selected</c:if>>${gcl.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">横梁备注：</label>
        <input type="text" style="text-align:center;" id="gclbz" name="gclbz" lname="横梁备注：" placeholder="选填" value="${detail.gclbz}" AUTOCOMPLETE="off">
  
        <label style="margin-top:.8em;width:100%;">边梁：</label>
        <select id="bl" name="bl" lname="边梁：">
          <c:if test="${not empty options.f9}">
            <c:forEach items="${options.f9}" var="bl">
              <option value="${bl.id}" <c:if test="${detail.bl eq bl.id }">selected</c:if>>${bl.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">防水槽：</label>
        <select id="fsc" name="fsc" lname="防水槽：">
          <c:if test="${not empty options.f26}">
            <c:forEach items="${options.f26}" var="fsc">
              <option value="${fsc.id}" <c:if test="${detail.fsc eq fsc.id }">selected</c:if>>${fsc.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">车厢尺寸：</label>
        <select id="cxcc" name="cxcc" lname="车厢尺寸：">
          <c:if test="${not empty options.f25}">
            <c:forEach items="${options.f25}" var="cxcc">
              <option value="${cxcc.id}" <c:if test="${detail.cxcc eq cxcc.id }">selected</c:if>>${cxcc.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">方管：</label>
        <select id="fg" name="fg" lname="方管：">
          <c:if test="${not empty options.f10}">
            <c:forEach items="${options.f10}" var="fg">
              <option value="${fg.id}" <c:if test="${detail.fg eq fg.id }">selected</c:if>>${fg.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">车厢底板：</label>
        <select id="cxdb" name="cxdb" lname="车厢底板：">
          <c:if test="${not empty options.f11}">
            <c:forEach items="${options.f11}" var="cxdb">
              <option value="${cxdb.id}" <c:if test="${detail.cxdb eq cxdb.id }">selected</c:if>>${cxdb.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">车厢底板备注：</label>
        <input type="text" style="text-align: center;" name="cxdbbz" id="cxdbbz" maxlength="10" lname="车厢底板备注：" placeholder="备注(不超10个字)" value="${detail.cxdbbz}" AUTOCOMPLETE="off">
        
        <label style="margin-top:.8em;width:100%;">侧栏板样式：</label>
        <select id="clbys" name="clbys" lname="侧栏板样式：">
          <c:if test="${not empty options.f12}">
            <c:forEach items="${options.f12}" var="clbys">
              <option value="${clbys.id}" <c:if test="${detail.clbys eq clbys.id }">selected</c:if>>${clbys.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <%--<label style="margin-top:.8em;width:100%;">侧栏板备注：</label>--%>
        <%--<input type="text" style="text-align: center;" name="clbbz" id="clbbz" placeholder="备注" value="${detail.clbbz}">--%>
        
        <label style="margin-top:.8em;width:100%;">后门样式：</label>
        <select id="hmys" name="hmys" lname="后门样式：">
          <c:if test="${not empty options.f13}">
            <c:forEach items="${options.f13}" var="hmys">
              <option value="${hmys.id}" <c:if test="${detail.hmys eq hmys.id }">selected</c:if>>${hmys.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;"><span style="color: #FF0000">每侧开篷杆孔</span>：</label>
        <input type="text" style="text-align: center;" name="pgksl" id="pgksl" lname="每侧开篷杆孔：" placeholder="可备注" value="${detail.pgksl}" AUTOCOMPLETE="off">
        
        <label style="margin-top:.8em;width:100%;">篷杆数量：</label>
        <input type="number" style="text-align: center;" name="pgsl" id="pgsl" lname="篷杆数量：" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量" AUTOCOMPLETE="off" value="${detail.pgsl}">
        
        <label style="margin-top:.8em;width:100%;">爬梯：</label>
        <select id="pt" name="pt" lname="爬梯：">
          <c:if test="${not empty options.f27}">
            <c:forEach items="${options.f27}" var="pt">
              <option value="${pt.id}" <c:if test="${detail.pt eq pt.id }">selected</c:if>>${pt.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">小框：</label>
        <select id="xk" name="xk" lname="小框：">
          <c:if test="${not empty options.f24}">
            <c:forEach items="${options.f24}" var="xk">
              <option value="${xk.id}" <c:if test="${detail.xk eq xk.id}">selected</c:if>>${xk.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">紧绳器：</label>
        <input type="text" style="text-align: center;" name="jsq" id="jsq" lname="紧绳器：" placeholder="紧绳器" value="${detail.jsq}" AUTOCOMPLETE="off">
        
        <label style="margin-top:.8em;width:100%;">工具箱左：</label>
        <select id="gjxz" name="gjxz" lname="工具箱左：">
          <c:if test="${not empty options.f14}">
            <c:forEach items="${options.f14}" var="gjxz">
              <option value="${gjxz.id}" <c:if test="${detail.gjxz eq gjxz.id }">selected</c:if>>${gjxz.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">工具箱右：</label>
        <select id="gjxy" name="gjxy" lname="工具箱右：">
          <c:if test="${not empty options.f15}">
            <c:forEach items="${options.f15}" var="gjxy">
              <option value="${gjxy.id}" <c:if test="${detail.gjxy eq gjxy.id }">selected</c:if>>${gjxy.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">备胎支架：</label>
        <select id="btzj" name="btzj" lname="备胎支架：">
          <c:if test="${not empty options.f16}">
            <c:forEach items="${options.f16}" var="btzj">
              <option value="${btzj.id}" <c:if test="${detail.btzj eq btzj.id }">selected</c:if>>${btzj.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">升降器：</label>
        <select id="sjq" name="sjq" lname="升降器：">
          <c:if test="${not empty options.f28}">
            <c:forEach items="${options.f28}" var="sjq">
              <option value="${sjq.id}" <c:if test="${detail.sjq eq sjq.id }">selected</c:if>>${sjq.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">ABS：</label>
        <select id="abs" name="abs" lname="ABS：">
          <c:if test="${not empty options.f17}">
            <c:forEach items="${options.f17}" var="abs">
              <option value="${abs.id}" <c:if test="${detail.abs eq abs.id }">selected</c:if>>${abs.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">继动阀：</label>
        <select id="jdf" name="jdf" lname="继动阀：">
          <c:if test="${not empty options.f18}">
            <c:forEach items="${options.f18}" var="jdf">
              <option value="${jdf.id}" <c:if test="${detail.jdf eq jdf.id }">selected</c:if>>${jdf.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">前支腿：</label>
        <select id="qzt" name="qzt" lname="前支腿：">
          <c:if test="${not empty options.f19}">
            <c:forEach items="${options.f19}" var="qzt">
              <option value="${qzt.id}" <c:if test="${detail.qzt eq qzt.id }">selected</c:if>>${qzt.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">水包空：</label>
        <select id="sbk" name="sbk" lname="水包空：">
          <c:if test="${not empty options.f20}">
            <c:forEach items="${options.f20}" var="sbk">
              <option value="${sbk.id}" <c:if test="${detail.sbk eq sbk.id }">selected</c:if>>${sbk.pname}</option>
            </c:forEach>
          </c:if>
        </select>
                
        <label style="margin-top:.8em;width:100%;">板簧：</label>        
        <div id="bhxzDiv" <c:if test="${empty detail.bhxz}">style="display:none;"</c:if>>
          <select id="bhxz" name="bhxz" lname="板簧选配：">
           <option value="0" <c:if test="${detail.bhxz eq 0}">checked</c:if>>自备</option>
           <option value="1" <c:if test="${detail.bhxz eq 1}">checked</c:if>>厂配</option>
          </select>
        </div>
        
        <select id="bh" name="bh" lname="板簧：">
          <c:if test="${not empty options.f7}">
            <c:forEach items="${options.f7}" var="bh">
              <option value="${bh.id}" <c:if test="${detail.bh eq bh.id }">selected</c:if>>${bh.pname}</option>
            </c:forEach>
          </c:if>
        </select>  
        
        <label style="margin-top:.8em;width:100%;">车轴：</label>
        <select id="cz" name="cz" lname="车轴：">
          <c:if test="${not empty options.f23}">
            <c:forEach items="${options.f23}" var="cz">
              <option value="${cz.id}" <c:if test="${detail.cz eq cz.id }">selected</c:if>>${cz.pname}</option>
            </c:forEach>
          </c:if>
        </select>
        
        <label style="margin-top:.8em;width:100%;">轮圈：</label>
         <div class="ui-grid-a">
           <div class="ui-block-a" style="width:70%">
             <select id="gq" name="gq" lname="轮圈：">
                <c:if test="${not empty options.f21}">
                  <c:forEach items="${options.f21}" var="gq">
                    <option value="${gq.id}" <c:if test="${detail.gq eq gq.id }">selected</c:if>>${gq.pname}</option>
                  </c:forEach>
                </c:if>
              </select>
           </div>        
           <div class="ui-block-b" style="width:25%">
            <input type="number" id="gqsl" name="gqsl" lname="轮圈数量：" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量" value="${detail.gqsl}">
           </div>
        </div>
        
        <label style="margin-top:.8em;width:100%;">轮胎：</label>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width: 60%">
            <select id="ltxh" name="ltxh" lname="轮胎：">
              <option value="0">无</option>
              <c:if test="${not empty options.f22}">
                <c:forEach items="${options.f22}" var="ltxh">
                  <option value="${ltxh.id}" <c:if test="${detail.ltxh eq ltxh.id }">selected</c:if>>${ltxh.pname}</option>
                </c:forEach>
              </c:if>
            </select>
          </div>
          <div class="ui-block-b" style="margin-left: 5px;width: 35%">
            <input type="number" name="ltsl" id="ltsl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量" value="${detail.ltsl}" lname="轮胎数量：">
          </div>
        </div>
                
        <%--<label style="margin-top:.8em;width:100%;">后边梁4.0：</label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="scc" id="scc1" value="0" lname="后边梁4.0：" <c:if test="${detail.scc eq 0 }">checked</c:if>>是</label>
          <label><input type="radio" name="scc" id="scc2" value="1" lname="后边梁4.0：" <c:if test="${detail.scc eq 1 }">checked</c:if>>否</label>
        </fieldset>--%>
        
        <label style="margin-top:.8em;width:100%;">青藏线：</label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="qzx" id="qzx1" value="0" lname="青藏线：" <c:if test="${detail.qzx eq 0 }">checked</c:if>>是</label>
          <label><input type="radio" name="qzx" id="qzx2" value="1" lname="青藏线：" <c:if test="${detail.qzx eq 1 }">checked</c:if>>否</label>
        </fieldset>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>拉货类型：</label>
        <input type="text" id="zhlx" name="zhlx" value="${detail.zhlx}">

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>拉货吨位：</label>
        <input type="text" id="zhdw" name="zhdw" value="${detail.zhdw}">
        
        <label style="margin-top:.8em;width:100%;;color:red">区域做车标准：</label>
        <input type="text" id="qybz" name="qybz" value="${detail.qybz}" lname="区域做车标准：" AUTOCOMPLETE="off">
        
        <label style="margin-top:.8em;width:100%;">其它选配：</label>
        <textarea rows="5" cols="50" id="bz" name="bz" readonly>${conBg.qtxz}</textarea>
        
        <c:if test="${not empty conBg.bgjl}">
		      <label style="margin-top:.8em;width:100%;">变更记录：</label>
		      <textarea rows="5" cols="50" id="bgjl" name="bgjl" readonly>${conBg.bgjl}</textarea>
	      </c:if>

        <c:if test="${not empty conBg.bgxz}">
          <label style="margin-top:.8em;width:100%;color:blue">审批不过：</label>
          <textarea id="bgxz" style="margin: 0 auto;color: red" readonly="readonly">${conBg.bgxz}</textarea>
<%--        <div class="ui-grid-a">--%>
          <div class="ui-grid-a" style="color:blue">请重新编辑【审批不过】内容，本次提交时会删除以上变更！以新提交变更为准！</div>
        </c:if>

        <label style="margin-top:.8em;width:100%;">变更选配：<span style="color:red;font-size:.8em">(不用写序号，系统自动生成)</span></label>
<!--         <label style="width:100%">         -->
        <div id="qtxz" data-role="content">
          <c:set var="serNumb" value="1" />
	        <c:if test="${not empty conBg.bgxzList}">
	          <c:forEach items="${conBg.bgxzList}" var="bgxz" varStatus="status">
			        <div class="ui-grid-a">
		            <div class="ui-block-a" style="width: 73%">
                  <c:if test="${status.index lt 9}">
                    <c:set var="remark" value="${fn:substring(bgxz.remark, 2, 1000)}"/>
                  </c:if>
                  <c:if test="${status.index ge 9}">
                    <c:set var="remark" value="${fn:substring(bgxz.remark, 3, 1000)}"/>
                  </c:if>
		              <textarea rows="1" cols="50" id="bz1" name="bzList">${remark}</textarea>
		            </div>
		            <div class="ui-block-b" style="width:25%;float:right">
		              <input type="text" id="cprice1" name="cpriceList" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价" AUTOCOMPLETE="off"
		              value="${bgxz.cprice}">
		            </div>
		          </div>
		          <c:set var="serNumb" value="${serNumb+1}" />
	          </c:forEach>
	        </c:if>
	        <c:if test="${empty conBg.bgxzList}">
	        <div class="ui-grid-a">
            <div class="ui-block-a" style="width: 73%">
              <textarea rows="1" cols="50" id="bz1" name="bzList"></textarea>
            </div>
            <div class="ui-block-b" style="width:25%;float:right">
              <input type="text" id="cprice1" name="cpriceList" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价" AUTOCOMPLETE="off">
            </div>
          </div>
          </c:if>
        </div>

        <a href="#" id="addBz" style="color: red" class="ui-btn">添加选装</a>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>标准单价(元)：</label>
        <input type="number" style="text-align:center;" id="price" name="price" placeholder="必填" onkeyup="zzs(this)" onafterpaste="zzs(this)"
          value='<fmt:formatNumber value="${detail.price}" pattern="##"/>'>
     
        <label style="margin-top:.8em;width:100%;">加配价(元)：</label>
        <input style="text-align:center;color:red" type="number" id="jpj" name="jpj" value='<fmt:formatNumber value="${detail.jpj}" pattern="##"/>' readonly>
        
        <c:if test="${hasYhjRole}">
        <!--优惠价格权限 -->
	        <label style="margin-top:.8em;width:100%;">优惠价(元)：</label>
	        <input style="text-align:center;" type="number" id="yhj" name="yhj" readonly placeholder="仅限第一次提交合同填写"
	          value='<fmt:formatNumber value="${detail.yhj}" pattern="##"/>'>
        </c:if>
        
        <label style="margin-top:.8em;width:100%;">运杂费(元)：</label>
        <input style="text-align:center;" type="number" id="yf" name="yf" placeholder="仅限第一次提交合同填写" readonly
          value='<fmt:formatNumber value="${detail.yf}" pattern="##"/>'>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>成交价(元)：</label>
        <input style="text-align:center;" type="number" id="cjj" name="cjj" placeholder="价格" readonly
         value='<fmt:formatNumber value="${detail.cjj - detail.jpj}" pattern="##"/>'>
         
        <label style="margin-top:.8em;width:100%;"><span class="red">定金(元)：</span></label>
        <%--<input style="text-align:center;" type="number" id="dj" name="dj" onkeyup="zzs(this)" onafterpaste="zzs(this)" value="<fmt:formatNumber value="${detail.dj}" pattern="##"/>">--%>
        <input style="text-align:center;color: red" type="number" id="dj" name="dj"  value="<fmt:formatNumber value="${detail.dj}" pattern="##"/>" readonly>

        <label style="margin-top:.8em;width:100%;"><span class="red">客户返利(元)：</span></label>
        <input style="text-align:center;color: red" type="number" id="khfl" name="khfl" value="<fmt:formatNumber value="${detail.khfl}" pattern="##"/>" readonly>

        <label style="margin-top:.8em;width:100%;"><span class="red">个人返利(元)：</span></label>
        <input style="text-align:center;color: red" type="number" id="grfl" name="grfl" value="<fmt:formatNumber value="${detail.grfl}" pattern="##"/>" readonly>

        <%--上传图片组件--%>
        <c:import url="../common/uploadImg.jsp"/>
        <%--上传图片组件结束--%>

        <a href="#" id="commit" data-role="button" data-ajax="false">提交</a>
        <div style="height:20px;"></div>
      </div>
    
    
    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" onclick="backTop()" data-icon="arrow-u">顶端</a>
          </li>
          <li>
            <a href="#" onclick="htDetail(${detail.id})" data-icon="arrow-l">返回</a>
          </li>
        </ul>
      </div>
    </div>
    
    
    <!-- flag 修改 变更 -->
    <input type="hidden" id="flag" name="flag" value="${param.flag}">
    <!-- 用于添加选装项的序列号 -->    
    <input type="hidden" id="serNumb" value="${serNumb}">
    <!-- 合同明细id -->
    <input type="hidden" id="id" name="id" value="${detail.id}">
    <!-- 合同明细id -->
    <input type="hidden" id="conListId" name="conListId" value="${detail.id}">
    
    
    <%-- ######回传值##### --%>    
    <!-- 类型 -->
    <input type="hidden" id="type" name="type" value="${param.type}">
    <!-- 明细状态 -->
    <input type="hidden" id="status" name="status" value="${param.status}">
    <!-- 合同状态 -->
    <input type="hidden" id="cstatus" name="cstatus" value="${param.cstatus}">
    <!-- 流水号 -->
    <input type="hidden" id="serNum" name="serNum" value="${param.serNum}">
    <!-- 合同号 -->
    <input type="hidden" id="contractNo" name="contractNo" value="${param.contractNo}">
    <!-- 客户名称 -->
    <input type="hidden" id="companyName" name="companyName" value="${param.companyName}">
    <!-- 生产进度 -->
    <input type="hidden" id="scjd" name="scjd" value="${param.scjd}">
    <!-- 合同提交日期b -->
    <input type="hidden" id="htrqBegin" name="htrqBegin" value="${param.htrqBegin}">
    <!-- 合同提交日期e -->
    <input type="hidden" id="htrqEnd" name="htrqEnd" value="${param.htrqEnd}">
    <%-- ######回传值##### --%>
    <input type="hidden" id="flag" name="flag" value="${flag}">
    <input type="hidden" id="bgzc" name="bgzc" value="${param.bgzc}">
    <input type="hidden" id="jpj_last" name="jpj_last" readonly  value='<fmt:formatNumber value="${detail.jpj}" pattern="##"/>'>
  </form>
 </div>
</body>
</html>