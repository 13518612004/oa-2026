<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css"></link>
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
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

/* p标签 */
.selectp {
  cursor: pointer;
  border: 1px solid #95D2FF;
}

/* 查询表头 */
.qhead {
  width: 100%;
  height: 35px;
  margin: 0 auto;
  border: 1px solid #f00;
}
.qhead ul {
  width: 800px;
  height: auto;
  margin:0 auto;
/*   float: left; */
  text-align: center;
}

.qhead ul li {
  width: 100px;
  height: auto;
  float: left;
  background-color: #fff;
  text-align: center;
/*   border: 1px solid #f00; */
}
.selectpd {
  display:none;
  position:absolute;
  margin-left:0px;
  margin-top: -1px;
}

.selectpd ul {
  width: 100px;
  height: auto;
  float: left;
}

.selectpd ul li {
  width: 100px;
  height: 20px;
  float: left;  
  cursor: pointer;
  background-color: #ddd;
}
.selectpd ul li:HOVER {
	background-color: #5dd;
}
</style>
<script type="text/javascript">
  $(function() {
    
    $("tbody tr:odd").addClass("even");
    $("#contractNo").focus();   
    
    // 查询
    $("#query").click(function() {
    	
    	if ($("#teamId").val() == "") {
    		
    		alert("请选择【生产班组】！");
    		 $(".selectp").css("border", "2px solid red");
    		 return;
    	}
    	
    	$("#paramTeamName").val($(".selectp").html());
      commit("taskList", "getPushContract");
    });
    
    // 打开下拉选单
    $(".selectp").click(function() {
    	
    	$(".selectpd").show(200);
    });
    
    // 下拉选单的点击事件
    $(".selectpd ul li").click(function() {
    	$(".selectp").html($(this).html());
    	$(this).parent().parent().prev().val($(this).attr("val"));
    	$(".selectpd").hide(200);
    });
    
    $(".selectpd").mouseleave(function() {
    	
    	$(".selectpd").hide();
    });
    
    // 点击登记给实际工时费记录值
    $("[name='record']").click(function() {
    	if ($(this).attr("checked")) {
    		
	    	$("#"+$(this).attr("nextMoney")).val($(this).attr("money"));
	    	$("#"+$(this).attr("nextMoney")).removeAttr("readonly");
	    	alert($(this).attr("readonly"));
    	}
    	else {
    		$("#"+$(this).attr("nextMoney")).val("");
        $("#"+$(this).attr("nextMoney")).attr("readonly", "readonly");
    	}
    });
    
    // 如果【实际工时费】不等于【预设工时费】需要填写备注信息
    $("[name='moneyList']").blur(function() {
    	var index = $(this).attr("index");
    	if(!$(this).attr("readonly") && ($(this).val() != $("#record"+index).attr("money"))) {
    		$("#remark"+index).css("background", "red");
    		$("#remark"+index).attr("placeholder", "请填写备注信息！");
    	}
    	else {
    		$("#remark"+index).css("background", "#fff");
        $("#remark"+index).removeAttr("placeholder");
    	}
    });
    
    // 提交登记
    $("#commit").click(function() {
    	// /^\d+(?:\.\d{1,2})?$/.test('12.12')
    	
    	// 验证金额是否最大两位小数
    	$("[name='moneyList']").each(function(i) {
    		// 最多两位小数的正整数表达式
    		var exec = /^\d+(?:\.\d{1,2})?$/;
    		// 去空格
    		$(this).val($(this).val().trim());
    		var myMoney = $(this).val();
    		if (myMoney != "") {
    			
	    		if (!exec.test(myMoney)) {
	    			
	    			$(this).css("background", "red");
	    			$(this).focus();
	    			alert("数据格式错误！");
	    			return false;
	    		}
	    		else {
	    			
	    			$(this).css("background", "#fff");
	    		}
    		}
    	});
    	
    	// 验证备注信息是否填全
    	$("[name='remark']").each(function (i){			  
			  var index = $(this).attr("index");
	      if (($("#record"+index).attr("money") != $("#money"+index)) && ($(this).val().trim() == "")) {
	    	  $(this).css("background", "red"); //blueviolet
	    	  $(this).focus();
	        alert("请填写备注信息！");
	        return false;
	      }
	      else {
	    	  
	    	  $(this).css("background", "#fff");
	      }
    	});
    });
  });
  
</script>
</head>
<body>
  <form id="taskList">
  <div class="main" style="overflow:auto">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产管理 > 生产登记</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
          <div class="qhead">
            <ul>
              <li><span>生产班组：</span></li>
              <li>
                <p class="selectp">
                  <c:choose>
                    <c:when test="${!empty param.paramTeamName}">${param.paramTeamName}</c:when>
                    <c:otherwise>请选择</c:otherwise>
                  </c:choose> 
                </p>
                <input type="hidden" id="teamId" name="teamId" value="${param.teamId}">
	              <div class="selectpd">
		              <ul>
                    <c:forEach items="${requestScope.teams}" var="team">
                    <li val="${team.id}">${team.name}</li>
                    <c:if test="${team.id eq param.teamId }"><c:set var="paramTeam" value="${team.name}"/></c:if>
                    </c:forEach>
                  </ul>                  
                </div>
              </li>
              <li><input type="button" id="query" name="query" value="已派工车辆"></li>
              <li><input type="button" id="commit" name="commit" value="提交登记"></li>
              <li style="float: right;width: 200px;">
                <span>登记日期：<input style="width:90px;" type="text" id="recordDateStr" name="recordDateStr" value="${recordDate}"></span>
              </li>
            </ul>
            </div>
          </div>
          <div class="detail">
          <table style="width: 100%;margin:auto;">
            <thead>
              <td class="vert">序号</td>
              <td class="vert">合同号</td>
              <td class="vert">车型</td>
              <td class="vert">派工日期</td>
              <td class="vert">工序</td>
              <td class="vert">预设工时费</td>
              <td class="vert">登记</td>
              <td class="vert">实际工时费</td>
              <td class="vert">备注信息</td>
            </thead>
            <c:if test="${!empty requestScope.contracts}">
              <c:forEach items="${requestScope.contracts}" var="contract" varStatus="status">
                <tbody>
                  <td align="center" width="10%">${status.index+1}</td>
                  <td align="center" width="20%">${contract.contractNo}</td>
                  <td align="center" width="10%">${contract.typeName}</td>
                  <td align="center" width="10%"><fmt:formatDate value="${contract.pushDate}" pattern="yyyy-MM-dd"/></td>
                  <td align="center" width="10%">${contract.processName}</td>
                  <td align="center" width="10%"><fmt:formatNumber value="${contract.unitPay}" pattern="#"/></td>
                  <td align="center" width="5%">
                    <input type="checkbox" id="record${status.index+1}" name="record" value="${contract.id}" 
                      nextMoney="money${status.index+1}" money='<fmt:formatNumber value="${contract.unitPay}" pattern="#"/>'>
                  </td>
                  <td align="center" width="10%">
                    <input style="width: 60px;text-align:center;" readonly="readonly" type="text" 
                      id="money${status.index+1}" name="moneyList" index="${status.index+1}"/>
                  </td>
                  <td align="center" width="20%">
                    <input style="width: 300px;"type="text" id="remark${status.index+1}" name="remark">
                  </td>
                </tbody>
              </c:forEach>
            </c:if>
          </table>
        </div>        
      <c:import url='../main/foot.jsp'/>
    </div>
    
    <input type="text" id="paramTeamName" name="paramTeamName">
  </form>
</body>
</html>