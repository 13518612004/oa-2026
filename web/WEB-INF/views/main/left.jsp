<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--<link rel="stylesheet" href="<c:url value='/css/style.css'/>">--%>
<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>">
<%--<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<style type="text/css">
  #menu li {
    height: 20px;
    font-size: 13px;
    padding: 2px;
    /*font-weight: unset;*/
    border-radius: 5px;
    vertical-align: center;
    list-style-type: none;
    font-family: '微软雅黑';
  }

  #menu li:hover {
    color: #fff;
    cursor: pointer;
    background: #3085CB;
  }

  .leftMenu {
    float: left;
    background: #ABDBFF;
    height: 90%;
    /*min-height: 500px;*/
    width: 100px;
    border-radius: 5px;
    box-shadow: 5px 5px 5px #888888;
    margin-left: 5px;

    overflow: auto
  }

  .fun {
    border-radius: 0px;
    background: #E9E9E9;
    pointer-events: none;
    font-weight: bold
  }

  .test {
    width: 100px;
    height: 300px;
    overflow: auto;
    float: left;
    margin: 5px;
    border: none;
  }

  .scrollbar {
    width: 10px;
    height: 300px;
    margin: 0 auto;
  }

  .test-1::-webkit-scrollbar { /*滚动条整体样式*/
    width: 10px; /*高宽分别对应横竖滚动条的尺寸*/
    height: 1px;
  }

  .test-1::-webkit-scrollbar-thumb { /*滚动条里面小方块*/
    border-radius: 10px;
    -webkit-box-shadow: inset 0 0 5px rgba(0, 0, 0, 0.2);
    background: #535353;

  }

  .test-1::-webkit-scrollbar-track { /*滚动条里面轨道*/
    -webkit-box-shadow: inset 0 0 5px rgba(0, 0, 0, 0.2);
    border-radius: 10px;
    background: #EDEDED;
  }
</style>
<script type="text/javascript">

  $(function () {
    // 计算左导航栏的高度
    var height = document.body.clientHeight;
    $('.leftMenu').css('height', (height - 120) + 'px');
    console.log('页面高度' + height);
  });

  var count = 0;
  var t;

  // 转向新页面
  toNewPage = function (src) {
    $("body").mLoading();
    window.location = '${pageContext.request.contextPath}/' + src;
  };

  toNewPagePost = function (src) {
    //  $("body").mLoading();
    src = '${pageContext.request.contextPath}/' + src;
    commit($("form").attr("id"), src);
  };
</script>
<%-- <span id="timeText"></span>--%>
<div class="leftMenu">
  <ul id="menu">
    <%-- 高层、韩晓娟83 张西珍665 王明山748
        王岩78、龚波476 、邱丽569
        赵庆698 张龙105 乔金晴743
    --%>
    <c:if
        test="${gate.sorce eq 0 or (gate.ord eq 83) or (gate.ord eq 665) or (gate.ord eq 748) or (gate.ord eq 78) or (gate.ord eq 476) or (gate.ord eq 569)
         or (gate.ord eq 698) or (gate.ord eq 105) or (gate.ord eq 743) }">
      <li class="fun">数据看板</li>
      <li onclick="toNewPage('salesBi/monthly')">销售数据</li>

    </c:if>
    <%--高层、韩晓娟83、王岩78 张龙105、公晴765 乔金晴743--%>
    <c:if test="${gate.sorce eq 0 or (gate.ord eq 83) or (gate.ord eq 78) or (gate.ord eq 105) or (gate.ord eq 765)  or (gate.ord eq 743)}">
      <li onclick="toNewPage('salesBi/tcMonthly')">提车数据</li>
    </c:if>

    <%--高层、王冉494 张龙105 --%>
    <c:if test="${gate.sorce eq 0 or (gate.ord eq 494) or (gate.ord eq 105)}">
      <li onclick="toNewPage('salesBi/zjMonthly')">质检数据</li>
    </c:if>

    <%-- 高层、李玲490 刘晓琳760 王春荣349 张龙105 类蕾689 张馨雨732 刘长烨774 能源管理员776 类成霞786--%>
    <c:if test="${gate.sorce eq 0 or (gate.ord eq 490) or (gate.ord eq 760) or (gate.ord eq 349) or (gate.ord eq 105)  or (gate.ord eq 689) or (gate.ord eq 732) or (gate.ord eq 774) or (gate.ord eq 776) or (gate.ord eq 786)}">
      <li id="addProduct" onclick="toNewPage('product/init')">新增产品</li>
    </c:if>

    <%-- 高层、财务--%>
    <c:if test="${(gate.sorce eq 7)}">
      <li class="fun">财务管理</li>
      <%--<li id="listSalary" onclick="toNewPage('salary/init')">工资列表</li>--%>
    </c:if>
    <c:if test="${(gate.sorce eq 0) }">
      <li class="fun">财务管理</li>
      <li id="listSalary" onclick="toNewPage('salary/init')">工资列表</li>
    </c:if>




    <%-- 高层  83韩晓娟  84马廷伟 张西珍665 王明山748 --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 83) or (gate.ord eq 84) or (gate.ord eq 665) or (gate.ord eq 748)}">
      <li id="getTest" onclick="toNewPage('cost/init')">成本导入</li>
    </c:if>

    <%-- 高层  83韩晓娟  84马廷伟  禹晓慧568 张西珍665 王明山748 石佳759--%>
    <c:if
        test="${(gate.sorce eq 0) or (gate.ord eq 83) or (gate.ord eq 84) or (gate.ord eq 568) or (gate.ord eq 665)
        or (gate.ord eq 748) or (gate.ord eq 759)}">
      <li onclick="toNewPage('income/getYsList?status=1')">预收审核</li>
      <%--<li id="getYsForAudit" onclick="toNewPage('income/getYsForAudit?status=1&stop=1&isuse=1')">预收确认</li>--%>
      <%--<li id="getYsForAudit" onclick="toNewPage('income/getYsForAudit?status=2&stop=1&isuse=1')">预收记账</li>--%>
      <li id="getYsForAudit" onclick="toNewPage('income/queryForJz')">预收记账</li>
      <%--<li id="createYs" onclick="toNewPage('contract/getSwitchForBackDj')">预收退回</li>--%>
      <li id="initYsDetail" onclick="toNewPage('income/initYsList')">预收统计</li>
      <li id="ysDetail" onclick="toNewPage('income/initYsDetail')">预收明细</li>
      <li onclick="toNewPage('income/initJsKp')">结算开票</li>
    </c:if>
    <%-- 高层  韩晓娟83 张西珍665 王明山748--%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 83) or (gate.ord eq 665) or (gate.ord eq 748)}">
      <li onclick="toNewPage('depot/initQueryKuout')">出库成本</li>
      <li onclick="toNewPage('cost/initXpj')">下盘完成</li>
      <li onclick="toNewPage('cost/initTcWc')">提车完成</li>
    </c:if>

    <%--高层  韩晓娟83 --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 83)}">
      <li onclick="toNewPage('task/initQueryMcost')">单台成本</li>
    </c:if>

    <c:if test="${not empty role.dzwlkl}">
      <li class="fun">库存管理</li>
      <li onclick="toNewPage('ku/initDullKu')">呆滞库存</li>
      <%--高层、韩晓娟83、杨雪77、 杨峰355、马正熠312--%>
      <%--					<c:if test="${gate.sorce eq 0 or (gate.ord eq 83) or (gate.ord eq 77) or (gate.ord eq 355) or (gate.ord eq 312)}">--%>
      <c:if test="${not empty role.dzwlcb}">
        <li onclick="toNewPage('ku/initKuCost')">库存成本</li>
      </c:if>
    </c:if>

    <%-- 高层、张龙105、王岩78
    龚波476、邱丽569 乔金晴743
    韩晓娟83 张西珍665 王明山748 赵庆698--%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 78)
				 or (gate.ord eq 476) or (gate.ord eq 569) or (gate.ord eq 743)
				 or (gate.ord eq 83) or (gate.ord eq 665) or (gate.ord eq 748) or (gate.ord eq 698)}">
      <li class="fun">销售管理</li>
    </c:if>

    <%-- 高层、张龙、龚波476、邱丽569  乔金晴743 王岩78 赵庆698 --%>
    <c:if
        test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 476) or (gate.ord eq 569) or (gate.ord eq 743) or (gate.ord eq 78) or (gate.ord eq 698)}">
      <li id="newPlan" onclick="toNewPage('task/initNewPlan')">下计划</li>
    </c:if>

    <%-- 系统管理员， 张龙105--%>
    <c:if test="${gate.ord eq 63 or gate.ord eq 105}">
      <li id="plan" onclick="toNewPage('task/initPlan')">原下计划</li>
    </c:if>

    <%-- 高层、张龙105、王岩78、龚波476 、邱丽569 乔金晴743
      韩晓娟83 张西珍665 王明山748 赵庆698     --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 78) or (gate.ord eq 476) or (gate.ord eq 569) or (gate.ord eq 743)
				             or (gate.ord eq 83) or (gate.ord eq 665) or (gate.ord eq 748) or (gate.ord eq 698)}">
      <li id="initSalesTask" onclick="toNewPage('sales/initSalesTask')">销售任务</li>
    </c:if>

    <%-- 系统管理员 --%>
    <c:if test="${(gate.ord eq 63)}">
      <li id="initTiaoche" onclick="toNewPage('sales/initTiaoche')">销售调卖</li>
    </c:if>

    <%-- 高层 王岩78、张龙105、龚波476、邱丽569 乔金晴743--%>
    <c:if
        test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 78)  or (gate.ord eq 476) or (gate.ord eq 569) or (gate.ord eq 743)}">
      <li id="initCalc" onclick="toNewPage('sales/initCalc')">销售提成</li>
    </c:if>

    <%-- 高层、韩晓娟83 、王岩78、张龙105、龚波476、邱丽569-、 赵庆698  王明山748 公晴765 乔金晴743 --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 83) or (gate.ord eq 78) or (gate.ord eq 105)
				 or (gate.ord eq 476) or (gate.ord eq 569) or (gate.ord eq 698) or (gate.ord eq 748) or (gate.ord eq 765) or (gate.ord eq 743)}">
      <li id="getAreaStock" onclick="toNewPage('contract/initQueryCon')">合同查询</li>
      <li id="getAreaStock" onclick="toNewPage('sales/getAreaStock?salesStatus=0')">区域库存</li>
      <li onclick="toNewPage('sales/allStock')">库存统计</li>
      <li id="initQueryStock" onclick="toNewPage('sales/initQueryStock')">库存查询</li>
    </c:if>

    <c:if test="${not empty role.yytcR}">
      <li class="fun">客服管理</li>
      <li onclick="toNewPage('task/initTcyy')">预约提车</li>
    </c:if>

    <c:if test="${not empty role.ckcb}">
      <li onclick="toNewPage('depot/initQueryKuout')">下盘查询</li>
    </c:if>

    <%--高层、薛龙92、 李兆远89、张龙105
        王岩78、公维萍483  韩晓娟83、
        王立彬749、王子豪694 ，袁宏利630 王军卫719 王鑫萍747
        龚波476、邱丽569 乔金晴743 马正熠312 王明山748，王冉494 赵庆698 马文博741 罗怀帅750 	孙启明754 苗邦旭	761 --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 89) or (gate.ord eq 105)
					 or (gate.ord eq 78) or (gate.ord eq 483) or (gate.ord eq 83)
					 or (gate.ord eq 749) or (gate.ord eq 694) or (gate.ord eq 630)  or (gate.ord eq 719)  or (gate.ord eq 747)
					 or (gate.ord eq 476) or (gate.ord eq 569) or (gate.ord eq 312) or (gate.ord eq 748) or (gate.ord eq 494) or (gate.ord eq 698)
					  or (gate.ord eq 741) or (gate.ord eq 750) or (gate.ord eq 754) or (gate.ord eq 761)}">
      <li class="fun">生产管理</li>
    </c:if>


    <%-- 高层、石钰656、王立彬749 马文博741 罗怀帅750
      孙启明754 孙铭梓	778
    ,--%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 656) or (gate.ord eq 749) or (gate.ord eq 105) or (gate.ord eq 741) or (gate.ord eq 750) or (gate.ord eq 754)
    or (gate.ord eq 754) or (gate.ord eq 778)}">
      <li id="push" onclick="toNewPage('task/initPush')">下派工</li>
    </c:if>

    <%-- 高层、石钰656、王立彬749 --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 656) or (gate.ord eq 749)}">
      <li id="task" onclick="toNewPage('task/initTask')">生产登记</li>
    </c:if>
    <%-- 高层、石钰656、王立彬749 公维萍483--%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 656) or (gate.ord eq 749) or (gate.ord eq 483) }">
      <li id="task" onclick="toNewPage('task/initTaskLggs')">零工登记</li>
      <li id="initTaskDetail" onclick="toNewPage('task/initTaskGsDetail')">工时明细</li>
    </c:if>

    <%-- 高层、石钰656、王立彬749
    --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 656) or (gate.ord eq 749)}">
      <li id="initTaskDetail" onclick="toNewPage('task/initTaskDetail')">班组明细</li>
    </c:if>

    <%--高层 张龙105 李兆远89
        王岩78 邱丽569 乔金晴743
        王立彬749 石钰656 公维萍483
         王鑫萍747 马文博741 罗怀帅750 孙启明	754 苗邦旭	761 孙铭梓778
        马正熠312 陈宏利762 王冉494 王兆鹏755
        韩晓娟83  马廷伟84 张西珍665 王明山748 禹晓慧568 赵庆698 李文玉710 胡家亮796
        --%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 89)
					or (gate.ord eq 78) or (gate.ord eq 569) or (gate.ord eq 743)
					or (gate.ord eq 749) or (gate.ord eq 656) or (gate.ord eq 483)
				  or (gate.ord eq 747) or (gate.ord eq 741) or (gate.ord eq 750) or (gate.ord eq 754) or (gate.ord eq 761) or (gate.ord eq 778)
					or (gate.ord eq 312) or (gate.ord eq 762) or (gate.ord eq 494) or (gate.ord eq 755)
					or (gate.ord eq 83) or (gate.ord eq 84) or (gate.ord eq 665) or (gate.ord eq 748) or (gate.ord eq 568) or (gate.ord eq 698) or (gate.ord eq 710) or (gate.ord eq 796)}">
      <li id="initPushList" onclick="toNewPage('task/initPushList')">生产进度</li>
    </c:if>

    <%-- 高层、韩晓娟83、石钰656、公维萍483 王立彬749 王明山748--%>
    <c:if
        test="${(gate.sorce eq 0) or (gate.ord eq 83) or (gate.ord eq 656) or (gate.ord eq 483) or (gate.ord eq 749) or (gate.ord eq 748)}">
      <li id="initTeamMoney" onclick="toNewPage('task/initTeamMoney')">班组工资</li>
      <li onclick="toNewPage('task/initMcost')">工序月报</li>
    </c:if>

    <%-- 高层、石钰656、李兆远89， 王立彬749--%>
    <%--<c:if test="${(gate.sorce eq 0) or (gate.ord eq 656) or (gate.ord eq 749) or (gate.ord eq 89)}">--%>

    <%-- 高层、 王冉494 陈宏利762 王兆鹏755--%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 494) or (gate.ord eq 762) or (gate.ord eq 755)}">
      <li id="initKuin" onclick="toNewPage('task/initKuin')">成品入库</li>
    </c:if>

    <%-- 高层、韩晓娟83、公维萍483 王立彬749 王明山748--%>
    <c:if test="${(gate.sorce eq 0) or (gate.ord eq 83) or (gate.ord eq 483) or (gate.ord eq 749) or (gate.ord eq 748)}">
      <li id="initCarTypes" onclick="toNewPage('task/initCarTypes')">车型工时</li>
    </c:if>

    <c:if test="${not empty role.xlR}">
      <li class="fun">售后管理</li>
    </c:if>

    <c:if test="${not empty role.xlC}">
      <li onclick="toNewPage('postSale/initPostSale')">新增维修</li>
    </c:if>
    <c:if test="${not empty role.xlR}">
      <li onclick="toNewPage('postSale/initXL')">修理列表</li>
    </c:if>

    <li class="fun">其它</li>

    <%--<c:if test="${not empty role.cmz}"></c:if>--%>
    <c:if test="${not empty role.cmz}">
      <li id="push" onclick="toNewPage('contract/initCmz')">出门证</li>
    </c:if>

    <%-- 高层 、杨峰355 马正熠312 李玲490 王春荣349--%>
    <c:if
        test="${(gate.sorce eq 0) or (gate.ord eq 77)  or (gate.ord eq 164) or (gate.ord eq 355) or (gate.ord eq 312) or (gate.ord eq 490) or (gate.ord eq 349)}">
      <li id="getPzxx" onclick="toNewPage('contract/initPzxx')">挂车配件</li>
    </c:if>

    <c:if test="${gate.sorce eq 0}">
      <li id="getUsers" onclick="toNewPage('getUsers')">在线用户</li>
      <%--<li id="getTicheInfo" onclick="toNewPage('contract/ticheInfo')">提车信息</li>--%>
      <%--<li id="getTicheInfo" onclick="toNewPage('contract/ticheInfo')">提车信息</li>--%>
    </c:if>

    <%--1、财务部
        2、客服部：张龙105 赵庆698 公晴765
    --%>
    <c:if
        test="${(gate.sorce eq 7) or (gate.ord eq 105) or (gate.ord eq 698) or (gate.ord eq 765)}">
      <li onclick="toNewPage('rrecord/queryList?state=1&spr=0#')">备案信息</li>
    </c:if>

    <%-- 见权限表 --%>
    <c:if test="${not empty role.ggS}">
      <script>
        $.ajax({
          type: 'post',
          url: '/oa/contract/queryGGSpListJson',
          success: function (num) {
            if (num > 0) {
              $('#notice').html(num);
              $('#notice').show(100);
            }
          }
        });
      </script>
      <li onclick="toNewPage('contract/queryGGSpList?status=0')">公告审核<span id="notice" style="margin-left:2px;padding:0px 3px;background: red;color:#fff;border-radius: 50%;display:none"></span>
      </li>
    </c:if>
  </ul>
</div>
