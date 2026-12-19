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
<script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/echarts.min.js'/>"></script>
<style type="text/css">

	table {
 		margin:20px;  /* 外边距50px */
    border-collapse:collapse; /* 合并为单一的边框线 */
	}

  table tr {
		height: 35px;
	}

	table tr td  {
		vertical-align: middle;
		padding:10px;border:1px solid #95D2FF;
	}
	
	table tr:HOVER {
	  background: #FFFFEE;
	}
	
	#sortName:HOVER {
		cursor: pointer;
  }

  input:HOVER {
    cursor: pointer;
  }

	.carType {
		list-style-type: demical;
	}
	
	select  {
		border-radius: 3px;
 		text-align: center;
 		text-align-last:center;
	}
	input {
		border-radius: 3px;
	}
	
	#kcDetail {
/*     background: #E8E8E7;FA2 AAABAD*/
    background: #E8E8E7;
    width: 1200px;
    height: 640px;
    overflow:auto;
    position: fixed;
    left: 50%;
    top: 50%;
    z-index: 1000;
/*     margin: -300px 0 0 -200px; */
    margin-top: -320px;
    margin-left: -600px;
    filter:alpha(Opacity=95);-moz-opacity:0.95;opacity: 0.95;
    display: none;
	}
</style>
<script type="text/javascript">
	$(function() {
		$("tbody tr:even").addClass("even");
		
		// 销售状态
		$("#salesStatus").change(function() {
		  commit("areaStock", "getAreaStock");
		});
		
		// 销售状态
    $("[id^='xszt']").click(function() {
    	
    	$("#salesStatus").val($(this).attr("val"));    	
      commit("areaStock", "getAreaStock");
    });		
		
		
		// 设置销售状态选项样式
    var xszt = $("#salesStatus").val();
    if (xszt == 1) {
      $('#xszt1').css("background", "#A9DAFF");
      $('#xszt1').css("font-weigh", "#bold");
    }
    else {
      $('#xszt0').css("background", "#A9DAFF");
      $('#xszt0').css("font-weigh", "bold");
    }
    
		// 关闭按钮
		$("#close").click(function() {
			$("#kcDetail").hide(400);
		});
		
	  var dom = document.getElementById("container");
	  var myChart = echarts.init(dom);
	  var app = {};
	  var xdata = '${model.areaList}';
	  var ydata = '${model.sumList}';
	  option = null;
	  option = {
			  title: {
				  text: '区域库存明细',
				  subtext: '${currentDate}',
				  left: 'center',
				  top: 5,
				  textStyle: {
					  color: '#000'
				  }
			  },
	      xAxis: {
	          type: 'category',
	          name: '',
	          data: $.parseJSON(xdata),//["蒙阴大区","临沂大区","费县大区","鲁东大区","鲁西大区","鲁北大区","四川大区","沧州大区","其它大区","首达公司"],
	          splitLine: {
	        	  show: false, // X轴的刻度参考线
	        	  lineStyle: {
	        		  color: '#e0e0e0'
	        	  }
	          },
	          axisLine: {
	        	  lineStyle: {
	        		  color: '#e0e0e0', // 设置X轴线的颜色
	        		  width:0 // 这里是为了突出显示加上的
	        	  }
	          },
	          axisLabel: {
	        	  'interval': 0,
	        	  rotate: 40, // X轴上的文字多的时候，会有重叠，所以用倾斜
	        	  color: '#333333'
	          }
	        
	      },
	      yAxis: {
	          type: 'value',
	          splitLine: { // 控制背景长横线
	        	  show: true,
	        	  color: '#e0e0e0'
	          },
	          axisLine:{ // 控制Y轴刻度线
	        	  show:false,
	        	  lineStyle: {
	        		  color: '#333333'
	        	  }
	          },
	          axisTick: { // 控制Y轴显示
	        	  show:false
	          }
	      },
	      series: [{
	          data: $.parseJSON(ydata),
	          type: 'line',
	          // 显示数值
	          itemStyle: {
	        	  normal: {
	        		  label: {
	        			  show: true
	        		  }
	        		}
	          }
	      }]
	  };
	  
	  if (option && typeof option === "object") {
	      myChart.setOption(option, true);
	  }
		  
	  var dom2 = document.getElementById("container2");
    var myChart2 = echarts.init(dom2);
	  option2 = {
			    title : {
			        text: '库存车分布',
			        subtext: '${currentDate}',
			        top: 5,
			        x:'center'
			    },
			    tooltip : {
			        trigger: 'item',
			        formatter: "{a} <br/>{b} : {c} ({d}%)"
			    },
			    legend: {
			        orient : 'vertical',
			        x : 'left',
			        data:$.parseJSON(xdata)
			    },
			    toolbox: {
			        show : true,
			        feature : {
			            mark : {show: true},
			            dataView : {show: true, readOnly: false},
			            magicType : {
			                show: true, 
			                type: ['pie', 'funnel'],
			                option: {
			                    funnel: {
			                        x: '25%',
			                        width: '50%',
			                        funnelAlign: 'left',
			                        max: 42
			                    }
			                }
			            },
			            restore : {show: true},
			            saveAsImage : {show: true}
			        }
			    },
			    calculable : true,
			    series : [
			        {
		        	  name:'',
		            type:'pie',
		            radius : '55%',
		            center: ['50%', '60%'],
		            data:$.parseJSON('${model.pieList}')
			        }
			    ]
			};
	  if (option2 && typeof option2 === "object") {
	        myChart2.setOption(option2, true);
	    }
	  
	  
	  
// 	  $('[id^="area_"]').each(function() {
// 		  alert($(this).attr("area"));
// 	  });
	  
	  $('[id^="area_"]').click(function() {
		  $("#kcDetail").hide(400);
 		  $("#kutable tbody").remove(); // 清空数据
 		  
		  var params = {area:$(this).attr("area"), yc:$("#salesStatus").val(), klBegin:$(this).attr("klBegin"), klEnd:$(this).attr("klEnd")};
		  
		  $.ajax({
			  url:"getAreaKc",//请求路径
			  type: 'post',
			  data : JSON.stringify(params),
			  dataType: 'json',
			  contentType : "application/json;charset=utf-8",
			  success:function(data){
			   writeData(data);
			  },
			  dataType:"json"
			});		  
	  });
	}); // end
	
	function writeData(data) {
		$("#kcDetail").show(200);
		$("#kutable").append("<tbody>");
		
		var one = 0;
		var two = 0;
		var three = 0;
		var four = 0;
		var five = 0;
		var index;
    for(index in data){
      console.log(index + "-"+data[index].ku);
      
      // 判断新旧
      var xj = data[index].trans == 0 ? "全新车" : "置换车";
      var company = data[index].company == null ? "无数据" : data[index].company;
      var salesStatus;
      
      if (data[index].salesStatus == 1) {
    	  salesStatus = "样车";
      }
      else if (data[index].salesStatus == 0) {
    	  salesStatus = "已定";
      }
      
      var kuling;
      if (data[index].kuling != null) {
    	  kuling = Number(data[index].kuling);
    	  
    	  if (kuling <= 7) {
    		  tstyle = 'style="background:green"';
    		  one++;
    	  }
    	  else if (kuling >= 8 && kuling <= 20) {
    		  tstyle = 'style="background:#ABDBFF"';
    		  two++;
    	  }
    	  else if (kuling >= 21 && kuling <= 30) {
          tstyle = 'style="background:orange"';
          three++;
        }
    	  else if (kuling >= 31 && kuling <= 60) {
          tstyle = 'style="background:yellow"';
          four++;
        }
    	  else if (kuling > 60) {
	        tstyle = 'style="background:red"';
	        five++;
	      }
      }
                  
      //data[index].ID获得省级id，data[index].REGION_NAME(具体的省份)  
      $("#kutable tbody").append("<tr style='text-align: center;font-size:14px'><td " + tstyle + ">"
				+ (Number(index)+1) + "</td><td>"
				+ data[index].areaName + "</td><td>"
//     		  + "<a style='cursor:pointer' onclick='showModel("+data[index].listId+")'>"+data[index].contractNo+"</a></td><td>"
				+ data[index].contractNo+"</a></td><td>"
				+ data[index].typeName+ "</td><td>"
				+ xj + "</td><td>"
				+ salesStatus + "</td><td>"
				+ (data[index].kuling == 0 ? "今" : data[index].kuling) + "天</td><td>"
				+ data[index].ku + "</td><td>"
				+ (data[index].companyName == null ? "无数据" : data[index].companyName) + "</td><td>"
				+ (data[index].khqy == null ? "无数据" : data[index].khqy) + "</td></tr>");
    	}
    
    // 显示区间库存信息
    $("#one").html(one);
    $("#two").html(two);
    $("#three").html(three);
    $("#four").html(four);
    $("#five").html(five);
    $("#total").html("总计："+data.length+" 台");
	}
</script>
</head>
<body style="text-align:center">
	<form id="areaStock">
    <div class="main" >
      <c:import url='../main/top.jsp'/>
			<div style="width:100%;text-align: center;margin: auto;">
				<p style="text-align: left;" class="grad">销售管理 > 区域库存 </p>
			</div>
			<div id="message" class="msg">${message}</div>
			<div style="margin-top: 10px">
				<c:import url='../main/left.jsp'/>
				<div style="text-align:center;margin:0 auto;">
				  <div style="">
				    <label>销售状态：</label>
<!-- 				    <select id="salesStatus" name="salesStatus" style="width:90px"> -->
<%-- 				      <option value="0" <c:if test="${param.salesStatus eq 0}">selected</c:if>>已定</option> --%>
<%-- 				      <option value="1" <c:if test="${param.salesStatus eq 1}">selected</c:if>>样车</option> --%>
<!-- 				    </select> -->
				    <input type="hidden" id="salesStatus" name="salesStatus" value="${param.salesStatus}">
				    <span style="cursor: pointer;border: 1px solid #A9DAFF;padding-top: 4px;padding-bottom:4px;border-radius: 3px">
					    <span id="xszt0" val="0" style="margin-left:0;border-radius: 3px;padding: 4px">已定</span>
					    <span id="xszt1" val="1" style="border-radius: 3px;padding: 4px">样车</span>
				    </span>
				  </div>
				  <div class="detail">
				  <%--<div style="width:90%;min-width:800px;border: 1px solid #999888;margin-top:5px;left:2.7%;position:fixed !important;background: #fff">--%>
						<div style="width:90%;min-width:800px;border: 1px solid #999888;margin-top:5px;margin:auto;background: #fff;margin-top:10px">
				    <div id="container" style="display:table-cell;height:300px;width:800px;"></div>
				    <div id="container2" style="display:table-cell;height:300px;width:800px;"></div>
				  </div>
					<div style="margin-top:10px;margin-bottom:10px">
						<table style="width:90%;min-width:800px;margin:auto;">
							<tr>
								<td class="vert">序号</td>
								<td class="vert">销售区域</td>
								<td class="vert">≤7天</td>
								<td class="vert">8-20天</td>
								<td class="vert">21-30天</td>
								<td class="vert">31-60天</td>
								<td class="vert">60天以上</td>
								<td class="vert" style="font-weight: bold;">汇总</td>
							</tr>
							<c:if test="${not empty requestScope.model}">
                <c:set var="sumStock1"/>
                <c:set var="sumStock2"/>
                <c:set var="sumStock3"/>
                <c:set var="sumStock4"/>
                <c:set var="sumStock5"/>
							<c:forEach items="${requestScope.model.listMap}" var="stock" varStatus="status">
							 <tr id="area_${status.index+1}" area="${stock.area}" style="cursor: pointer;">
							   <td align="center">${status.index+1}</td>
							   <td align="center">${stock.areaName}</td>
							   <td align="center">
							     <c:if test="${stock.stock1 gt 0}">
											${stock.stock1}
											<c:set var="sumStock1" value="${sumStock1 + stock.stock1}"/>
							      </c:if>
							   </td>
							   <td align="center">
							     <c:if test="${stock.stock2 gt 0}">
							       ${stock.stock2}
							       <c:set var="sumStock2" value="${sumStock2 + stock.stock2}"/>
							     </c:if>
							   </td>
							   <td align="center">
                   <c:if test="${stock.stock3 gt 0}">
                     ${stock.stock3}
                     <c:set var="sumStock3" value="${sumStock3 + stock.stock3}"/>
                   </c:if>
                 </td>
                 <td align="center">
                   <c:if test="${stock.stock4 gt 0}">
                     ${stock.stock4}
                     <c:set var="sumStock4" value="${sumStock4 + stock.stock4}"/>
                   </c:if>
                 </td>
                 <td align="center">
                   <c:if test="${stock.stock5 gt 0}">
                     ${stock.stock5}
                     <c:set var="sumStock5" value="${sumStock5 + stock.stock5}"/>
                   </c:if>
                 </td>
							   <td align="center"style="font-weight:bold;color:blue;">
							     <c:if test="${stock.sumStock gt 0}">${stock.sumStock}</c:if>
							   </td>
							 </tr>
							</c:forEach>
							<tr>
							 <td align="center" colspan="2" style="font-weight:bold;color:red">合计</td>
							 <td align="center" id="area_b7" style="font-weight:bold;color:red;cursor: pointer;" klEnd="7">
							   <c:if test="${sumStock1 gt 0}">${sumStock1}</c:if>
							 </td>
							 <td align="center" id="area_b8" style="font-weight:bold;color:red;cursor: pointer;" klBegin="8" klEnd="20">
                 <c:if test="${sumStock2 gt 0}">${sumStock2}</c:if>
               </td>
               <td align="center" id="area_b21" style="font-weight:bold;color:red;cursor: pointer;" klBegin="21" klEnd="30">
                 <c:if test="${sumStock3 gt 0}">${sumStock3}</c:if>
               </td>
               <td align="center" id="area_b31" style="font-weight:bold;color:red;cursor: pointer;" klBegin="31" klEnd="60">
                 <c:if test="${sumStock4 gt 0}">${sumStock4}</c:if>
               </td>
               <td align="center" id="area_b61" style="font-weight:bold;color:red;cursor: pointer;" klBegin="61">
                 <c:if test="${sumStock5 gt 0}">${sumStock5}</c:if>
               </td>
							 <td align="center" id="area_ball" salesStatus='' style="font-weight:bold;cursor: pointer;color:red"><c:if test="${model.sumTotal gt 0}">${model.sumTotal}</c:if></td>
							</tr>
							</c:if>
							<c:if test="${empty requestScope.model}">
								<tr><td colspan="10">查无资料！</td></tr>
							</c:if>
						</table>
					</div>
				</div>
			</div>
		</div>
	</div>
	
	<div id="kcDetail">
		<div style="width: 100%;text-align: center;height:50px;background-color: #E9E9E8">
		   <img id="close" title="关闭" style="float:right;margin-top: -10px;background-color: #E9E9E8;width: 25px;height: 25px;cursor: pointer;"  src="/oa/img/close.png">
		   <div style="font-size: 16px;font-weight: bold;width: 100%;margin-top: 10px">区域库存车明细</div>
			 
			 <div style="font-size: 12px;margin-top:10px">
				 <span style="background-color:green;border-radius: 3px;padding: 3px;color: #fff">0-7天</span>
				 <span id="one"></span>
				 
				 <span style="margin-left:10px;background-color:#ABDBFF;border-radius: 3px;padding: 3px;color: #fff">8-20天</span>
	       <span id="two"></span>
	       
	       <span style="margin-left:10px;background-color:orange;border-radius: 3px;padding: 3px;color: #fff">21-30天</span>
	       <span id="three">3</span>
	       
	       <span style="margin-left:10px;background-color:yellow;border-radius: 3px;padding: 3px;color: #000">31-60天</span>
	       <span id="four"></span>
	       
	       <span style="margin-left:10px;background-color:red;border-radius: 3px;padding: 3px;color: #fff">60天以上</span>
	       <span id="five"></span>
	       <span id="total" style="margin-left: 10px"></span>
       </div> 
		 </div> 
	   <div style="width: 100%;height:540px;overflow: auto;margin-top: 10px">	 
		   <table id="kutable" style="width:90%;min-width:780px;margin:auto;">
		     <thead>
		     <tr>
		       <td class="vert">序号</td>
		       <td class="vert">销售区域</td>
		       <td class="vert">合同号</td>
		       <td class="vert">车辆类型</td>
		       <td class="vert">新旧</td>
		       <td class="vert">销售状态</td>
		       <td class="vert">库龄</td>
		       <td class="vert">仓库</td>
		       <td class="vert">客户(汽贸)</td>
		       <td class="vert">客户区域</td>
		     </tr>
		     </thead>
		   </table>
	   </div>
	 </div>
	</form>
</body>
</html>