<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>生产登记-装轴</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">--%>
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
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

table {
	margin: 20px; /* 外边距50px */
	border-collapse: collapse; /* 合并为单一的边框线 */
}

table tr { 
  height: 20px;
}

table tr td {
	/* 		border: 1px solid #C0CCDD; */
	vertical-align: middle;
	padding: 5px;
	border: 1px solid #F0F0F0;
	border-collapse: collapse; /* 95D2FF 合并为单一的边框线 */
}

talbl thead {
	background-color: blue;
}
</style>
<script type="text/javascript">
  $(function() {
        
    // 下拉选单事件
    $("select[name='count']").change(function() {
    	var index =$(this).attr('index');
    	var unitPay = $(this).parent().parent().find("td").eq(2).html();
    	$("#xtotal"+index).html(unitPay*$(this).val());
    	$("#shu"+index).html($(this).val());
    	
    });
        
    // 提交事件
    $("#commit").click(function() {
	   	var sum = 0;
	   	var zhouDetails = "";
	   	var remarks = "选装：";
	   	var trans = ${param.trans};
    	$("[name='check']").each(function(i){
    		if($(this).is(':checked')) {
	    		var index = $(this).attr("index");
	    		sum+= parseInt($("#xtotal"+index).html());
	    		var name = $(this).parent().parent().find("td").eq(3).find("span").eq(0).html();
	        var sumt = $(this).parent().parent().find("td").eq(3).find("span").eq(1).html();
	        var num = $(this).parent().parent().find("td").eq(0).html();
	        var remark = $(this).parent().parent().find("td").eq(1).html();
	        
	        // 新车，超过标配记录
	        if ((trans == 0) &&(num > 9)) {
	        	remarks += remark + "*" + sumt + ",";
	        }
	        // 置换车，超标配记录
	        else if ((trans == 1) &&(num > 5)) {
	        	remarks += remark + "*" + sumt + ",";
	        }
	        zhouDetails += name+"-"+sumt+",";
    		}
    	});
    	
    	var money = '${param.money}';
    	var index = '${param.index}';
    	window.opener.document.getElementById("money"+index).value =sum; //document.getElementById('xxx').value;
			window.opener.document.getElementById("zhou").style.display = 'none';
			window.opener.document.getElementById("zhouDetails"+index).value = zhouDetails;
			// 备注信息赋值
			if (remarks.length > 3) {
				window.opener.document.getElementById("remark"+index).value = remarks.substring(0,remarks.length-1);
			}
    	window.close();
    })
  });
  window.onunload  =  function() {
	  $("#commit").click();
  }
</script>
</head>
<body>
  <form id="listZhou">
  	<div>
<%--       <div id="message" class="msg" style="border: 1px solid blue">${message}</div> --%>
        <div style="height:700px;text-align:center;margin:0 auto;">
        <div>
        	<h1>
	        	<c:choose>
	        		<c:when test="${param.trans eq 0}">新车装轴选项</c:when>
	        		<c:otherwise>以旧换新车装轴选项</c:otherwise>
	        	</c:choose>
          </h1>
        </div>
        <div>
        <table style="width:700px;margin: 0 auto;">
        	<thead style="font-weight: bold;">
        	 <tr>
             <td width="10%" align="center" class="vert">序号</td>
             <td width="30%" align="center" class="vert">项目</td>
             <td width="15%" align="center" class="vert">单价</td>
             <td width="15%" align="center" class="vert">数量</td>
             <td width="15%" align="center" class="vert">小计</td>
             <td width="15%" align="center" class="vert">勾选</td>
            </tr>
           </thead>
           <c:choose>
           	<c:when test="${!empty requestScope.listZhou}">
           		<c:forEach items="${requestScope.listZhou}" var="zhou" varStatus="status">
           				
           				<tr <c:choose>
                    <c:when test="${param.trans eq 0}">
                      <c:if test="${zhou.xc eq 1}">style="background-color: #8FAF04"</c:if>
                      <c:if test="${zhou.xc eq 2}">style="background-color: #ff9900"</c:if>
                    </c:when>
                    <c:otherwise>
                      <c:if test="${zhou.jc eq 1}">style="background-color: #8FAF04"</c:if>
                      <c:if test="${zhou.jc eq 2}">style="background-color: #ff9900"</c:if>
                    </c:otherwise>
                  </c:choose>>
		              <td align="center">${status.index+1}</td>
		              <td>${zhou.name}</td>
		              <td align="center"><fmt:formatNumber value="${zhou.unitPay}" pattern="##"/></td>
		              <td align="center"><span id="id${status.index+1}" style="display:none">${zhou.ord}</span>
		              	<c:choose>
 		              		<c:when test="${zhou.ord eq 11 or zhou.ord eq 12}"><%-- 拆拉杆和挪钢板下拉 --%>
 		              			<span id="shu${status.index+1}" style="display:none">1</span>
			              		<select id="count${status.index+1}" name="count" index='${status.index+1}' style="width: 40px;">
				              		<option value="1">1</option>
				              		<option value="2">2</option>
				              		<option value="3">3</option>
				              		<option value="4">4</option>
				              		<option value="5">5</option>
				              		<option value="6">6</option>
				              	</select>
		              		</c:when>
		              		<c:when test="${(param.trans eq 1) and (zhou.ord eq 4 or zhou.ord eq 10)}"><%-- 拆拉杆和挪钢板下拉 --%>
 		              			<span id="shu${status.index+1}" style="display:none">1</span>
			              		<select id="count${status.index+1}" name="count" index='${status.index+1}' style="width: 40px;">
				              		<option value="1">1</option>
				              		<option value="2">2</option>
				              	</select>
		              		</c:when>
		              		<c:otherwise><span id="shu${status.index+1}">1</span></c:otherwise>
		              	</c:choose>		              	
		              </td>
		              <td align="center">
		              	<span id="xtotal${status.index+1}" name="xtotal" style="width: 40px;text-align: center;border: 0"><fmt:formatNumber value="${zhou.unitPay}" pattern="##"/></span>
		              </td>
		              <td align="center">
		              	<input id="check${status.index+1}" name="check" type="checkbox" index='${status.index+1}'
			              	<c:choose>
		           				<c:when test="${param.trans eq 0}">
		           					<c:if test="${zhou.xc eq 1}">checked="checked"</c:if>
		           				</c:when>
		           				<c:otherwise>
		           					<c:if test="${zhou.jc eq 1}">checked="checked"</c:if>
		           				</c:otherwise>
	           				</c:choose>>		              	
		              </td>
		             </tr>
           		</c:forEach>
           	</c:when>
           	<c:otherwise>
           		<tfoot>
           			<tr><td colspan="10">查无资料！</td></tr>           			
           		</tfoot>            		
           	</c:otherwise>
           </c:choose>
        </table>
        </div>
        <div>
        	<input type="button" id="commit" value="提交" style="margin-top: 5px">
        </div>
      </div>
    </div>
  </form>
</body>
</html>