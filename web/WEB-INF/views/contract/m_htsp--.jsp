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

.even{background:#D5EBF9;}
 
.odd{background:#FFFFEE;}

/*文本居中*/
.tc {text-align:center;}
</style>
<script type="text/javascript">
 window.addEventListener('popstate', function () {
         alert("stop！");
 });
 
if (window.history && window.history.pushState) {
    $(window).on('popstate', function () {
      window.history.pushState('forward', null, '#');
      window.history.forward(1);
      alert("可以了");
    });
  }

	$(function() {
		$("tbody tr:even").addClass("even");

		$("#home").click(function() {

			window.location = "init";
		});

		
		$("#toTop").click(function() {
			backTop();
		});
		
		// 给备注字段赋值
		$("#bz").val($.trim($("#bz").val()));
		$("#bgxz").val($.trim($("#bgxz").val()));
		$("#bgqtjl").val($.trim($("#bgqtjl").val()));
		
		// 转到修改页面
		$("#update").click(function() {
			commit2("bzxcck", "initUpdateBzxc");
		});
	});
	
  // 回到页面最顶端
	backTop = function() {
		$('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
	}
	
	// 合同详情
  htDetail = function(id) {
    $("#conListId").val(id);
    commit2("bzxcck", "getContractDetail");
  }  
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="bzxcck" data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" id="home" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>合同明细</h1>
			<a href="#overlayPanel" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
<!-- 			<a href="#overlayPanel" data-role="button" onclick="backTop()" data-icon="search" data-iconpos="notext"></a> -->
		</div>
		${contract.version}-${contract.contractId}
		<div data-role="content">
		  <c:if test="${not empty verInfo and verInfo.size() gt 1}">
		    <table data-role="table" data-mode="" class="ui-responsive" id="myTable">
		      <tr>
		        <td style="width: 25%">版本号：</td>
	          <td style="width: 75%">
								<fieldset data-role="controlgroup" data-type="horizontal" style="margin:0;text-align:center;">
								<c:forEach items="${verInfo}" var="ver">
								  <label style="margin-left:5px;padding: 0px 8px;">
								    <input type="radio" style="font-size: 12px;" name="version" id="${ver.id}" onclick="htDetail(${ver.id})" value="${ver.id}" 
								      <c:if test="${contract.version eq ver.version}">checked</c:if>
								    >${ver.version}
								  </label>
								</c:forEach>
							  </fieldset>
	          </td>
		      </tr>
		    </table>
		  </c:if>
		
		  <c:if test="${not empty contract}">
			 <table data-role="table" data-mode="" class="ui-responsive" id="myTable">
		      <tbody>		      
		        <tr>
		          <td style="width: 40%">流水号:</td>
		          <td style="width: 60%">${contract.serNum}</td>
		        </tr>
		        <tr>
		          <td>合同号:${contract.status}-${contract.contractNo}</td>		            
              <c:choose>
                <c:when test="${empty contract.contractNo}">
                  <c:if test="${contract.status eq -1}"><td style="color:red">审批不通过</td></c:if>
                  <c:if test="${contract.status eq 0}"><td style="color:blue">正在审批中</td></c:if>
                </c:when>
                <c:otherwise><td style="font-weight:bold;">${contract.contractNo}</td></c:otherwise>
              </c:choose>
		        </tr>
		        <tr>
              <td>销售人员:</td>
              <td>${contract.salesUser}</td>
            </tr>
            <tr>
              <td>销售区域:</td>              
              <td>${contract.areaName}</td>
            </tr>
		        <tr>
		          <td>汽贸(客户):</td>
		          <td>${contract.companyName}</td>
		        </tr>
		        <tr>
              <td>联系人:</td>
              <td>${contract.lxrxx}</td>
            </tr>
            <tr>
              <td>个人客户:</td>
              <td>${contract.khmc}-${contract.khdh}</td>
            </tr>
            
            <tr>
              <td>合同日期:</td>
              <td><fmt:formatDate value="${contract.htrq}" pattern="yyyy-MM-dd"/></td>
            </tr>
            
            <tr>
              <td>出车日期:</td>
              <td><fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/></td>
            </tr>
                        
            <tr>
              <td>牵引车:</td>
              <td>${contract.qyc}
                <c:if test="${contract.qydl eq 1}">(油)</c:if>
                <c:if test="${contract.qydl eq 2}">(LNG)</c:if>
                <c:if test="${contract.qydl eq 3}">(CNG)</c:if>
              </td>
            </tr>
            
            <tr>
              <td>挂车样式:</td>
              <td>${contract.n1}</td>
            </tr>
            <tr>
              <td>规格型号:</td>
              <td>${contract.ggxx}</td>
            </tr>
            <tr>
              <td>颜色(车厢/大梁):</td>
              <td>${contract.n2}/${contract.n29}</td>
            </tr>
            <tr>
              <td>数量:</td>
              <td>${contract.count}台</td>
            </tr>
            <tr>
              <td>活式运输:</td>
              <td>
                <c:if test="${contract.sfhy eq 0}">是</c:if>
                <c:if test="${contract.sfhy eq 1}">否</c:if>
              </td>
            </tr>
            <tr>
              <td>合格证型号:</td>
              <td>请稍后。。</td>
            </tr>
            <tr>
              <td>牵引销:</td>
              <td>${contract.n3}</td>
            </tr>
            <tr>
              <td>牵引座:</td>
              <td>
                <c:if test="${contract.sfhy eq 0}">自备</c:if>
                <c:if test="${contract.sfhy eq 1}">厂配</c:if>
              </td>
            </tr>
            <tr>
              <td>离地高:</td>
              <td>${contract.ldgd}</td>
            </tr>
            <tr>
              <td>前置距:</td>
              <td>${contract.qzj}</td>
            </tr>
            <tr>
              <td>后置距:</td>
              <td>${contract.hzj}</td>
            </tr>
            <tr>
              <td>中心距:</td>
              <td>${contract.zxj}</td>
            </tr>
            <tr>
              <td>车架:</td>
              <td>${contract.n4}&nbsp;${contract.n5}&nbsp;${contract.n6}</td>
            </tr>
            <tr>
              <td>板簧:</td>
              <td>${contract.n7}</td>
            </tr>
            <tr>
              <td>贯穿梁:</td>
              <td>${contract.n8}</td>
            </tr>
            <tr>
              <td>穿梁备注:</td>
              <td>${contract.gclbz}</td>
            </tr>
            <tr>
              <td>边梁:</td>
              <td>${contract.n9}</td>
            </tr>
            <tr>
              <td>防水槽:</td>
              <td>${contract.n26}</td>
            </tr>
            <tr>
              <td>车厢尺寸:</td>
              <td>${contract.n25}&nbsp;&nbsp;${contract.n10}</td>
            </tr>
            <tr>
              <td>车厢底板:</td>
              <td>${contract.n11}
                <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
              </td>
            </tr>
            <tr>
              <td>侧栏板样式:</td>
              <td>${contract.n12}</td>
            </tr>
            <tr>
              <td>侧栏板备注:</td>
              <td>${contract.clbbz}</td>
            </tr>
            <tr>
              <td>后门样式:</td>
              <td>${contract.n13}</td>
            </tr>
            <tr>
              <td>蓬杆:</td>
              <td>
                <c:if test="${not empty contract.pgsl}">
                  ${contract.pgsl}根
                </c:if> 
              </td>
            </tr>
            <tr>
              <td>爬梯:</td>
              <td>${contract.n27}</td>
            </tr>
            <tr>
              <td>小框:</td>
              <td>${contract.n24}</td>
            </tr>
            <tr>
              <td>紧绳器:</td>
              <td>
                <c:if test="${not empty contract.jsq}">
                  ${contract.jsq}个
                </c:if>
              </td>
            </tr>
            <tr>
              <td>工具箱左:</td>
              <td>${contract.n14}</td>
            </tr>
            <tr>
              <td>工具箱右:</td>
              <td>${contract.n15}</td>
            </tr>
            <tr>
              <td>备胎支架:</td>
              <td>${contract.n16}</td>
            </tr>
            <tr>
              <td>升降器:</td>
              <td>${contract.n28}</td>
            </tr>
            <tr>
              <td>ABS:</td>
              <td>${contract.n17}</td>
            </tr>
            <tr>
              <td>继动阀:</td>
              <td>${contract.n18}</td>
            </tr>
            <tr>
              <td>前支腿:</td>
              <td>${contract.n19}</td>
            </tr>
            <tr>
              <td>水包空:</td>
              <td>${contract.n20}</td>
            </tr>
            <tr>
              <td>轮圈:</td>
              <td>
                ${contract.n21}
                <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
              </td>
            </tr>
            <tr>
              <td>轮胎:</td>
              <td>
                ${contract.n22}
                <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
              </td>
            </tr>
            <tr>
              <td>车轴:</td>
              <td>
                <c:choose>
                  <c:when test="${fn:length(contract.n23) gt 20}">
	                  ${fn:substring(contract.n23, 0, 16)}<br>
	                  ${fn:substring(contract.n23, 16, fn:length(contract.n23))}
	                </c:when>
	                <c:otherwise>${contract.n23}</c:otherwise>
                </c:choose>
              </td>
            </tr>
            <tr>
              <td>上叉车:</td>
              <td>
                <c:if test="${contract.scc eq 0}">是</c:if>
                <c:if test="${contract.scc eq 1}">否</c:if>
              </td>
            </tr>
            <tr>
              <td>青藏线:</td>
              <td>
                <c:if test="${contract.qzx eq 0}">是</c:if>
                <c:if test="${contract.qzx eq 1}">否</c:if>
              </td>
            </tr>
		      </tbody>		      
	      </table>
	      	      
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable2">
	        <tr>
	          <td width="18%">其它<br>选装：</td>
	          <td width="82%">
	            <textarea id="bz" style="width: 100%;margin: 0 auto" readonly="readonly">
	              ${conBg.qtxz}
	            </textarea>
	          </td>
	        </tr>
	        <c:if test="${not empty conBg.bgjl}">
		        <tr>
	            <td>变更<br>记录：</td>
	            <td>
	              <textarea id="bgqtjl" style="width: 100%;margin: 0 auto" readonly="readonly">
	                ${conBg.bgjl}
	              </textarea>
	            </td>
	          </tr>
          </c:if>
          <c:if test="${not empty conBg.bgxz}">
	          <tr>
	            <td>变更<br>选装:</td>
	            <td>
	              <textarea id="bgxz" style="width: 100%;margin: 0 auto" readonly="readonly">
	                ${conBg.bgxz}
	              </textarea>
	            </td>
	          </tr>
          </c:if>    
	       </table>
	       
	       <!-- 价格、人员信息 -->
	       <table data-role="table" data-mode="" class="ui-responsive" id="myTable3">
	        <tr>
						<td width="40%">标准单价(元):</td>
						<td width="60%">
						  <fmt:formatNumber value="${contract.price}" type="currency" />
						</td>
	        </tr>
					<tr>
					  <td>加配价(元):</td>
					  <td><fmt:formatNumber value="${contract.jpj}" type="currency" /></td>
					</tr>
					<tr>
					  <td>优惠价(元):</td>
					  <td><fmt:formatNumber value="${contract.yhj}" type="currency" /></td>
					</tr>
					<tr>
            <td>运费价(元):</td>
            <td><fmt:formatNumber value="${contract.yf}" type="currency" /></td>
          </tr>
					<tr>
					  <td>成交价(元):</td>
					  <td><fmt:formatNumber value="${contract.cjj}" type="currency" /></td>
					</tr>
					<tr>
					  <td>提交人员:</td>
					  <td>${contract.createUser}</td>
					</tr>
					<tr>
					  <td>提交日期:</td>
					  <td><fmt:formatDate value="${contract.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
          </tr>
	       </table>
      </c:if>
      
      <c:if test="${empty contract}">
        <div>查无资料！</div>
      </c:if>
		</div>
		${contract.listId}
		<input type="text" id="conListId" name="conListId" value="${contract.id}">
		-${contract.id}--  
		
		
		<!-- 客户列表开始 -->
    <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
      <h2>我的客户</h2>
      <div class="ui-filterable">
        <input id="myFilter" data-type="search" placeholder="根据名称搜索..">
      </div>
      
      <ul data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">        
          <li>
            <a href="#">张三</a>
          </li>
          <li>
            <a href="#">李思</a>
          </li>
      </ul>
      <c:if test="${empty requestScope.customers}">
       <div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
      </c:if>
    </div>
    <!-- 客户列表结束-->
	</form>
 </div>
</body>
</html>