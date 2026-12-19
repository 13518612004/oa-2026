<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">


<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>


	<table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
		<tbody>
		<tr>
			<td style="width: 40%">流水号:</td>
			<td style="width: 60%">${contract.serNum}</td>
		</tr>
		<tr>
			<td>合同号:</td>
			<c:choose>
				<c:when test="${empty contract.contractNo}">
					<c:if test="${contract.status eq -1}">
						<td style="color:red">审批不通过</td>
					</c:if>
					<c:if test="${contract.status eq 0}">
						<td style="color:blue">正在审批中</td>
					</c:if>
				</c:when>
				<c:otherwise>
					<td style="font-weight:bold;">${contract.contractNo}
						<c:if test="${contract.version gt 0}"><span style="color:#FFA500">(v${contract.version})</span></c:if>
					</td>
				</c:otherwise>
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

		<c:if test="${requestScope.hasYhjRole}">
			<!-- 有权限查看价格和客户信息 -->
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
		</c:if>

		<tr>
			<td>合同日期:</td>
			<td><fmt:formatDate value="${contract.htrq}" pattern="yyyy-MM-dd"/></td>
		</tr>

		<tr>
			<td>预提日期:</td>
			<td><fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/></td>
		</tr>

		<tr>
			<td>销售方式:</td>
			<td>
				<c:if test="${contract.salesType eq 0}">零售</c:if>
				<c:if test="${contract.salesType eq 1}"><span style="color:red">团购</span></c:if>
				<c:if test="${contract.salesType eq 2}">转介绍</c:if>
			</td>
		</tr>

		<c:if test="${contract.gcys ne 11}">
			<tr>
				<td>新旧车:</td>
				<td>
					<c:if test="${contract.trans eq 0}">新车</c:if>
					<c:if test="${contract.trans eq 1}">置换</c:if>
				</td>
			</tr>
		</c:if>

		<!-- 如果置换车显示用的手续 -->
		<c:if test="${contract.trans eq 1}">
			<tr>
				<td>车辆手续:</td>
				<td>
					<c:if test="${contract.xsh eq 0}"><span style="color:#1C62A7">新车公告</span></c:if>
					<c:if test="${contract.xsh eq 1}"><span style="color:#ED1BAA">原车手续</span></c:if>
				</td>
			</tr>
		</c:if>

		<tr>
			<td>活式运输:</td>
			<td>
				<c:if test="${contract.sfhy eq 0}"><span class="red">是</span></c:if>
				<c:if test="${contract.sfhy eq 1}">否</c:if>
			</td>
		</tr>
		<tr>
			<td>销售状态:</td>
			<td>
				<c:if test="${contract.salesStatus eq 0}">已定</c:if>
				<c:if test="${contract.salesStatus eq 1}"><span class="red">样车</span></c:if>
				<c:if test="${contract.tcStatus eq 1}"><span style="color: #3686CA">(调车)</span></c:if>
			</td>
		</tr>

		<tr>
			<td>牵引车:</td>
			<td>${contract.qyc}
				<c:if test="${contract.qydl eq 1}">(油)</c:if>
				<c:if test="${contract.qydl eq 2}">(LNG)</c:if>
				<c:if test="${contract.qydl eq 3}">(CNG)</c:if>
				<c:if test="${contract.qydl eq 4}">(电)</c:if>
				<c:if test="${contract.qydl eq 5}">(甲醇)</c:if>
				<c:if test="${contract.qydl eq 6}">(氢)</c:if>
			</td>
		</tr>

    <c:choose>
      <c:when test="${contract.gcys eq 11}">
        <tr>
          <td>挂车样式:</td>
          <td>${contract.n1}</td>
        </tr>
        <tr>
          <td>规格型号:</td>
          <td>${contract.ggxx}</td>
        </tr>

        <tr>
          <td>颜色(车厢/底盘):</td>
          <td>${contract.n2}/${contract.n29}</td>
        </tr>

        <tr>
          <td>22数量:</td>
          <td>${contract.count}台</td>
        </tr>
        <tr>
          <td>车架号:</td>
          <td>${contract.vin}</td>
        </tr>
        <tr>
          <td>公告型号:</td>
          <td>${contract.ggxh}</td>
        </tr>
        <tr>
          <td>副梁:</td>
          <td>${contract.n31}</td>
        </tr>
        <tr>
          <td>横梁:</td>
          <td>${contract.n8}</td>
        </tr>
        <tr>
          <td>横梁备注:</td>
          <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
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
          <td>车厢内尺寸:</td>
          <td>${contract.clbbz}&nbsp;&nbsp;(${contract.n10})</td>
        </tr>
        <%--<tr>--%>
        <%--<td>车厢尺寸:</td>--%>
        <%--<td>${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>--%>
        <%--</tr>--%>
        <tr>
          <td>紧绳器:</td>
          <td>${contract.jsq}
            <c:if test="${empty contract.jsq}">无</c:if>
          </td>
        </tr>
        <tr>
          <td>车厢底板:</td>
          <td>${contract.n11}
            <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
          </td>
        </tr>
        <tr>
          <td>栏板高度:</td>
          <td>${contract.lbgd}</td>
        </tr>
        <tr>
          <td>花栏样式:</td>
          <td>${contract.n12}</td>
        </tr>
        <tr>
          <td>后门样式:</td>
          <td>${contract.n13}</td>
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
          <td>篷杆数量:</td>
          <td><c:out value="${contract.pgsl}" default="无"/></td>
        </tr>
        <tr>
          <td><span style="color: #FF0000">开篷杆孔数/侧:</span></td>
          <td>${contract.pgksl}<c:if test="${empty contract.pgksl}">无</c:if></td>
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
          <td>是否起拱:</td>
          <td>
            <c:if test="${contract.sfqg eq 1}">是</c:if>
            <c:if test="${contract.sfqg eq 2}">否</c:if>
          </td>
        </tr>
        <tr>
          <td>帽罩样式:</td>
          <td>${contract.n30}</td>
        </tr>
        <tr>
          <td>立柱高度:</td>
          <td>${contract.lzgd}</td>
        </tr>
      </c:when>
      <c:when test="${contract.gcys eq 4 or contract.gcys eq 9}">
        <tr>
          <td>挂车样式:</td>
          <td>${contract.n1}</td>
        </tr>
        <tr>
          <td>规格型号:</td>
          <td>${contract.ggxx}</td>
        </tr>
        <tr>
          <td>轴数:</td>
          <td>${contract.n32}</td>
        </tr>
        <tr>
          <td>底盘颜色:</td>
          <td>${contract.n29}</td>
        </tr>
        <tr>
          <td>数量:</td>
          <td>${contract.count}台</td>
        </tr>
        <tr>
          <td>牵引座:</td>
          <td>
            <c:if test="${contract.qyz eq 0}">自备</c:if>
            <c:if test="${contract.qyz eq 1}">厂配</c:if>
          </td>
        </tr>
        <tr>
          <td>牵引销:</td>
          <td>${contract.n3}</td>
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
          <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
        </tr>
        <tr>
          <td>板簧:</td>
          <td>${contract.n7}
            <c:if test="${contract.trans eq 1}">
              <c:choose>
                <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                <c:when test="${contract.bhxz eq 1}">(厂配)</c:when>
              </c:choose>
            </c:if>
          </td>
        </tr>
        <tr>
          <td>挡泥板:</td>
          <td>${contract.n33}</td>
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
          <td>工具箱左:</td>
          <td>${contract.n14}</td>
        </tr>
        <tr>
          <td>工具箱右:</td>
          <td>${contract.n15}</td>
        </tr>
        <tr>
          <td>青藏线:</td>
          <td>
            <c:if test="${contract.qzx eq 0}">是</c:if>
            <c:if test="${contract.qzx eq 1}">否</c:if>
          </td>
        </tr>
        <tr>
          <td>锁具数量:</td>
          <td>${contract.n34}</td>
        </tr>
        <tr>
          <td>后卸货平台:</td>
          <td>${contract.n35}</td>
        </tr>
        <tr>
          <td>悬挂:</td>
          <td>${contract.n36}</td>
        </tr>轮圈

        <tr>
          <td>备胎支架:</td>
          <td>${contract.n16}</td>
        </tr>
        <tr>
          <td>升降器:</td>
          <td>${contract.n28}</td>
        </tr>
        <tr>
          <td>轮圈:</td>
          <td>${contract.n21}
            <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
          </td>
        </tr>
        <tr>
          <td>轮胎:</td>
          <td>${contract.n22}
            <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
          </td>
        </tr>
        <tr>
          <td>ABS:</td>
          <td>${contract.n17}</td>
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
          <td>货箱类型:</td>
          <td>${contract.n37}</td>
        </tr>
      </c:when>
      <c:otherwise>
        <c:choose>
          <%--新车--%>
         <c:when test="${contract.trans eq 0}">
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
              <td>牵引销:</td>
              <td>${contract.n3}</td>
            </tr>
            <tr>
              <td>牵引座:</td>
              <td>
                <c:if test="${contract.qyz eq 0}">自备</c:if>
                <c:if test="${contract.qyz eq 1}">购买</c:if>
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
              <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
            </tr>
            <tr>
              <td>横梁:</td>
              <td>${contract.n8}</td>
            </tr>
            <tr>
              <td>横梁备注:</td>
              <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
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
              <td>${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>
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
              <td>后门样式:</td>
              <td>${contract.n13}</td>
            </tr>
            <tr>
              <td><span style="color: #FF0000">每侧开篷杆孔:</span></td>
              <td>${contract.pgksl}<c:if test="${empty contract.pgksl}">无</c:if></td>
            </tr>
            <tr>
              <td>篷杆数量:</td>
              <td><c:out value="${contract.pgsl}" default="无"/></td>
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
              <td>${contract.jsq}
                <c:if test="${empty contract.jsq}">无</c:if>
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
              <td>板簧:</td>
              <td>${contract.n7}
                <c:if test="${contract.trans eq 1}">
                  <c:choose>
                    <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                    <c:when test="${contract.bhxz eq 1}">(厂配)</c:when>
                  </c:choose>
                </c:if>
              </td>
            </tr>
            <tr>
              <td>轮圈:</td>
              <td>${contract.n21}
                <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
              </td>
            </tr>
            <tr>
              <td>轮胎:</td>
              <td>${contract.n22}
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
              <td>后边梁4.0:</td>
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
          </c:when>

          <%--旧车--%>
          <c:when test="${contract.trans eq 1}">
            <tr>
              <td>挂车样式:</td>
              <td>${contract.n1}</td>
            </tr>
            <tr>
              <td>规格型号:</td>
              <td>${contract.ggxx}</td>
            </tr>

            <tr>
              <c:choose>
                <c:when test="${contract.gcys eq 11}"><td>颜色(车厢/底盘):</td></c:when>
                <c:otherwise><td>颜色(车厢/大梁):</td></c:otherwise>
              </c:choose>
              <td>${contract.n2}/${contract.n29}</td>
            </tr>

            <tr>
              <td>数量:</td>
              <td>${contract.count}台</td>
            </tr>
            <tr>
              <td>牵引销:</td>
              <td>${contract.n3}</td>
            </tr>
            <tr>
              <td>牵引座:</td>
              <td>
                <c:if test="${contract.qyz eq 0}">自备</c:if>
                <c:if test="${contract.qyz eq 1}">购买</c:if>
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

            <!-- 置换车特有配置 -->
            <tr>
              <td>空载黄油<br>嘴离地高:</td>
              <td>${contract.hyz}</td>
            </tr>
            <%--原车手续 --%>
            <tr>
              <td>前悬:</td>
              <td>${contract.qx}</td>
            </tr>
            <tr>
              <td>大本轴距:</td>
              <td>${contract.zj}</td>
            </tr>
            <tr>
              <td>行车证外形尺寸:</td>
              <td>${contract.xcz}</td>
            </tr>

            <tr>
              <td>车架:</td>
              <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
            </tr>
            <tr>
              <td>立柱类型:</td>
              <td>${contract.n41}</td>
            </tr>
            <tr>
              <td>立柱厚度:</td>
              <td>${contract.n39}</td>
            </tr>
            <tr>
              <td>立柱在台阶:</td>
              <td>${contract.n38}</td>
            </tr>
            <tr>
              <td>立柱插库:</td>
              <td>${contract.n40}</td>
            </tr>
            <tr>
              <td>台阶高度:</td>
              <td>${contract.tjgd}</td>
            </tr>
            <tr>
              <td>横梁:</td>
              <td>${contract.n8}</td>
            </tr>
            <tr>
              <td>横梁备注:</td>
              <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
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
              <td>${contract.n25}</td>
            </tr>
            <tr>
              <td>车厢底板:</td>
              <td>${contract.n11}
                <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
              </td>
            </tr>
            <tr>
              <td>紧绳器:</td>
              <td>${contract.jsq}
                <c:if test="${empty contract.jsq}">无</c:if>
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
              <td>前支腿:</td>
              <td>${contract.n19}</td>
            </tr>
            <tr>
              <td>水包空:</td>
              <td>${contract.n20}</td>
            </tr>
            <tr>
              <td>侧栏板样式:</td>
              <td>${contract.n12}</td>
            </tr>
            <tr>
              <td>节数:</td>
              <td><c:out value="${contract.xbjs}" default="无"/></td>
            </tr>
            <tr>
              <td>每层高度:</td>
              <td><c:out value="${contract.mcgd}" default="无"/></td>
            </tr>
            <tr>
              <td>花栏竖称样式:</td>
              <td><c:out value="${contract.hlscys}" default="无"/></td>
            </tr>
            <tr>
              <td>花栏竖称数量:</td>
              <td><c:out value="${contract.hlscsl}" default="无"/></td>
            </tr>
            <tr>
              <td>厢板边框:</td>
              <td>${contract.n10}</td>
            </tr>
            <tr>
              <td>花栏边框:</td>
              <td>${contract.n46}</td>
            </tr>
            <tr>
              <td>篷布丝:</td>
              <td>${contract.n42}</td>
            </tr>
            <tr>
              <td>门芯板样式:</td>
              <td>${contract.n43}</td>
            </tr>
            <tr>
              <td>侧栏板合页样式:</td>
              <td><c:out value="${contract.clbhy}" default="无"/></td>
            </tr>
            <tr>
              <td>后门样式:</td>
              <td>${contract.n13}</td>
            </tr>
            <tr>
              <td>后门竖称数量:</td>
              <td><c:out value="${contract.hmscsl}" default="无"/></td>
            </tr>
            <tr>
              <td>尾灯样式:</td>
              <td><c:out value="${contract.wdys}" default="无"/></td>
            </tr>
            <tr>
              <td>后门合页样式:</td>
              <td><c:out value="${contract.hyys}" default="无"/></td>
            </tr>
            <tr>
              <td>牌照板样式:</td>
              <td><c:out value="${contract.pzbys}" default="无"/></td>
            </tr>
            <tr>
              <td>推车器样式:</td>
              <td><c:out value="${contract.tcqys}" default="无"/></td>
            </tr>
            <tr>
              <td>后门合页数量:</td>
              <td><c:out value="${contract.hysl}" default="无"/></td>
            </tr>

            <tr>
              <td>篷杆数量:</td>
              <td><c:out value="${contract.pgsl}" default="无"/></td>
            </tr>
            <tr>
              <td>篷杆开孔:</td>
              <td>${contract.pgksl}<c:if test="${empty contract.pgksl}">无</c:if></td>
            </tr>
            <tr>
              <td>篷杆顺编:</td>
              <td>${contract.n44}</td>
            </tr>
            <tr>
              <td>爬梯:</td>
              <td>${contract.n27}</td>
            </tr>
            <tr>
              <td>篷布框:</td>
              <td>${contract.n24}</td>
            </tr>
            <tr>
              <td>帽罩样式:</td>
              <td>${contract.n30}</td>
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
              <td>平衡梁:</td>
              <td>${contract.n47}</td>
            </tr>

            <tr>
              <td>板簧:</td>
              <td>${contract.n7}
                <c:choose>
                  <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                  <c:when test="${contract.bhxz eq 1}">(购买)</c:when>
                </c:choose>
              </td>
            </tr>
            <tr>
              <td>轮圈:</td>
              <td>${contract.n21}
                <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
              </td>
            </tr>
            <tr>
              <td>轮胎:</td>
              <td>${contract.n22}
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
              <td>后边梁4.0:</td>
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
            <tr>
              <td>装货吨位:</td>
              <td><c:out value="${contract.zhdw}" default="无"/></td>
            </tr>
            <tr>
              <td>主跑路线:</td>
              <td><c:out value="${contract.zplx}" default="无"/></td>
            </tr>
            <tr>
              <td>装货类型:</td>
              <td><c:out value="${contract.zhlx}" default="无"/></td>
            </tr>
            <tr>
              <td>路况等级:</td>
              <td>${contract.n45}</td>
            </tr>
          </c:when>
        </c:choose>
      </c:otherwise>
    </c:choose>

		<tr>
			<td>区域做车标准:</td>
			<td class="red">
				<c:choose>
					<c:when test="${not empty contract.qybz}">${contract.qybz}</c:when>
					<c:otherwise>无</c:otherwise>
				</c:choose>
			</td>
		</tr>
		</tbody>
	</table>