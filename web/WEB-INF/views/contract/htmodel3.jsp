<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <!-- <meta name="viewport" content="width=device-width, initial-scale=1.0"> -->
  <!-- <meta http-equiv="X-UA-Compatible" content="ie=edge"> -->
  <title>首达汽车企业管理</title>

  <%-- <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css"></link> --%>
  <%-- <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css"></link> --%>
  <%-- <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css"></link> --%>

  <script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
  <%-- <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script> --%>
  <%-- <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script> --%>
  <%-- <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script> --%>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <%-- <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script> --%>
  <script type="text/javascript" src="<c:url value='/js/ckeditor/ckeditor.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>
  <%-- <script type="text/javascript" src="<c:url value='/js/jquery.jqprint-0.3.js'/>"></script> --%>


  <script type="text/javascript">
      $(function () {


          $("#printHt").click(function () {
              $(".ht").printArea();
          });

          // 去掉前面的空格
          // var info = $.trim($("#bz").val());
          // if ($.trim($("#bgjl").val()) != "") {
          //     info += '\n\n====以下是变更记录====\n' + $.trim($("#bgjl").val());
          // }
          // $("#bz").val(info);

          // 成交价
          $("#cjj").text(daxie($("#cjj").text()));

          $.fn.autoHeight = function () {
              function autoHeight(elem) {
                  elem.style.height = 'auto';
                  elem.scrollTop = 0; //防抖动
                  elem.style.height = elem.scrollHeight + 'px';
              }

              this.each(function () {
                  autoHeight(this);
                  $(this).on('keyup', function () {
                      autoHeight(this);
                  });
              });
          }
          $('textarea[autoHeight]').autoHeight();
      });
  </script>
</head>
<!--    <textarea name="editor1" id="editor1" class="ckeditor" rows="10" cols="80"></textarea> -->
<body>
<c:choose>
  <c:when test="${not empty contract}">
    <div class="ht" id="mainHt" style="width:21cm;margin:0 auto;overflow:auto;padding-left: 1px; padding-right: 10px;">

      <style type="text/css">
        table {
          margin: .3125rem; /* 外边距50px */
          border-collapse: collapse; /* 合并为单一的边框线 */
        }

        table tr {
          height: .94rem;
        }

        table tr td {
          /*    border: 1px solid #C0CCDD; */
          vertical-align: middle;
          padding: 1px;
          border: .0625rem solid #000;
          background: #FFF;
          font-family: '宋体';
          font-size: .9rem
        }

        .fb {
          font-family: "宋体";
          font-weight: bold;
          font-size: 1rem;
        }

        .bt {
          font-family: "宋体";
          font-weight: bold;
          font-size: 2rem
        }

        .fs {
          font-family: "宋体";
          font-weight: normal;
          font-size: 1rem
        }
      </style>

      <div style="width:100%;" class="fs">
        <div style="width:100%;text-align:center;" class="bt">首达汽车定车合同</div>
        <div style="float:left;margin-left:5px;">序列号:${contract.serNum}</div>
        <div style="float:right;margin-right:5px">生产号:${contract.prodNo}</div>
      </div>
      <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
        <tr>
          <td width="22%" style="padding:5px">合同号:${contract.contractNo}<span
                  style="color:#ED1BAA;font-weight:bold;">(v${contract.version})</span></td>
          <td style="padding:5px" width="23%">区域:${contract.areaName}</td>
          <td style="padding:5px" width="25%">销售人员:${contract.salesUser}</td>
          <td style="padding:5px" width="30%">新旧车:
            <c:if test="${contract.trans eq 0}">新车</c:if>
            <c:if test="${contract.trans eq 1}">置换
              <c:if test="${contract.xsh eq 0}"><span style="color:#ED1BAA;font-weight:bold">(新车公告)</span></c:if>
              <c:if test="${contract.xsh eq 1}"><span style="color:#ED1BAA;font-weight:bold">(原车手续)</span></c:if>
            </c:if>
          </td>
        </tr>
        <tr>
          <td style="padding:5px">销售方式:
            <c:if test="${contract.salesType eq 0}">零售</c:if>
            <c:if test="${contract.salesType eq 1}"><span style="color:red;font-weight:bold;">团购</span></c:if>
            <c:if test="${contract.salesType eq 2}">转介绍</c:if>

            <span style="margin-left:20px;color:#ED1BAA"><c:if test="${contract.salesStatus eq 1}">样车</c:if></span>
          </td>
          <td style="padding:5px">合同日期:<fmt:formatDate value="${contract.htrq}" pattern="yyyy-MM-dd"/></td>
          <td style="padding:5px">出车日期: <fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/></td>
          <td style="padding:5px">区域标准：<c:out value="${contract.qybz}" default="查无数据"/></td>
        </tr>

        <!-- 有价价格查看 -->
        <c:choose>
          <c:when test="${hasRole}">
            <tr>
              <td style="padding:5px" colspan="2">客户(汽贸):${contract.companyName}</td>
              <td style="padding:5px">联系人:${contract.khmc}-${contract.khdh}</td>
              <td style="padding:5px">个人:${contract.lxrxx}</td>
            </tr>
          </c:when>
          <c:otherwise>
            <tr>
              <td style="padding:5px" colspan="4">客户(汽贸):${fn:substring(contract.companyName, 0, 5)}</td>
            </tr>
          </c:otherwise>
        </c:choose>
      </table>
      <div style="width:100%;margin-top:5px" class="fb">一、订购标的数量及价格：</div>
      <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
        <tr>
          <td style="padding:5px" align="center" class="fb">牵引车</td>
          <td style="padding:5px" align="center" class="fb">挂车样式</td>
          <td style="padding:5px" align="center" class="fb">规格型号</td>
          <td style="padding:5px" colspan="2" align="center" class="fb">颜色(车厢/大梁)</td>
          <td style="padding:5px" align="center" class="fb">数量</td>
          <c:if test="${hasRole}">
            <td style="padding:5px" align="center" class="fb">单 价(元)</td>
          </c:if>
          <td style="padding:5px" align="center" class="fb">活式运输</td>
        </tr>
        <tr>
          <td style="padding:5px" align="center">
              ${contract.qyc}
            <c:if test="${contract.qydl eq 1}">(油)</c:if>
            <c:if test="${contract.qydl eq 2}">(LNG)</c:if>
            <c:if test="${contract.qydl eq 3}">(CNG)</c:if>
          </td>
          <td style="padding:5px" align="center">${contract.n1}</td>
          <td style="padding:5px" align="center">${contract.ggxx}</td>
          <td style="padding:5px" align="center">${contract.n2}</td>
          <td style="padding:5px" align="center">${contract.n29}</td>
          <td style="padding:5px" align="center">1</td>
          <c:if test="${hasRole}">
            <td style="padding:5px" align="center"><fmt:formatNumber value="${contract.price}" type="currency"/></td>
          </c:if>
          <td style="padding:5px" align="center">
            <c:if test="${contract.sfhy eq 0}">是</c:if>
            <c:if test="${contract.sfhy eq 1}">否</c:if>
          </td>
        </tr>
      </table>
      <div class="fb" style="margin-top:5px">二、上述车辆买受人选装以下配置（单位为mm）：</div>
      <table cellpadding="0" cellspacing="0" border="1" style="width:100%;border-collapse:collapse;">
        <!-- L1 -->
        <tr>
          <td style="padding:5px" rowspan="2" width="3%" align="center" class="fb">1</td>
          <!-- 原车手续 -->
          <c:choose>
            <c:when test="${contract.xsh eq 1}">
              <td style="padding:5px" rowspan="2" width="10%" align="center" class="fb">行车证<br>外形尺寸</td>
              <td style="padding:5px" rowspan="2" colspan="3" width="37%">${contract.xcz}</td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" rowspan="2" width="10%" align="center" class="fb">合格证<br>型号</td>
              <td style="padding:5px" rowspan="2" colspan="3" width="37%">
                <span>公告型号: ${ggxx.ggxh}</span>
                <span>轴距: ${ggxx.zj}</span><br>
                <span>后悬: ${ggxx.hx}</span>
                <span>外形尺寸: ${ggxx.wxcc}</span>
                <span>整备质量: ${ggxx.zbzl}</span>
                <c:if test="${not empty ggxx.ggbz}">
                  <br><span>公告备注:${ggxx.ggbz}</span>
                </c:if>
              </td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" rowspan="2" width="3%" align="center" class="fb">10</td>
          <td style="padding:5px" rowspan="2" width="10%" align="center" class="fb">栏板样式</td>
          <td style="padding:5px" colspan="3" width="37%" align="center"><c:out value="${contract.n12}" default="无"/></td>
        </tr>
        <tr>
          <td style="padding:5px" colspan="3" align="center">${contract.clbbz}<c:if test="${empty contract.clbbz}">无</c:if> </td>
        </tr>

        <!-- L2 -->
        <tr>
          <td style="padding:5px" rowspan="3" width="3%" align="center" class="fb">2</td>
          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" width="10%" align="center" class="fb">牵引销</td>
              <td style="padding:5px" width="13%" align="center">${contract.n3}</td>
              <td style="padding:5px" width="10%" align="center" class="fb">牵引座</td>
              <td style="padding:5px" width="14%" align="center">
                <c:if test="${contract.qyz eq 0}">自备</c:if>
                <c:if test="${contract.qyz eq 1}">厂配</c:if>
              </td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">牵引销</td>
              <td style="padding:5px" align="center">${contract.n3}</td>
              <td style="padding:5px" align="center" class="fb">离地高</td>
              <td style="padding:5px" align="center">${contract.ldgd}</td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" align="center" class="fb">11</td>
          <td style="padding:5px" align="center" class="fb">后门样式</td>
          <td style="padding:5px" colspan="3" align="center"><c:out value="${contract.n13}" default="无"/></td>
        </tr>
        <tr>
          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" align="center" class="fb">离地高</td>
              <td style="padding:5px" align="center">${contract.ldgd}</td>
              <td style="padding:5px" align="center" class="fb">前直距</td>
              <td style="padding:5px" align="center">${contract.qzj}</td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">前置距</td>
              <td style="padding:5px" align="center">${contract.qzj}</td>
              <td style="padding:5px" align="center" class="fb">后直距</td>
              <td style="padding:5px" align="center">${contract.hzj}</td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" align="center" class="fb">12</td>
          <td style="padding:5px" align="center" class="fb">紧绳器</td>
          <td style="padding:5px" colspan="3" align="center">
            <c:out value="${contract.jsq}" default="无"/>
          </td>
        </tr>
        <tr>
          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" align="center" class="fb">中心距</td>
              <td style="padding:5px" align="center">${contract.zxj}</td>
              <td style="padding:5px" align="center" class="fb">后直距</td>
              <td style="padding:5px" align="center">${contract.hzj}</td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">中心距</td>
              <td style="padding:5px" align="center">${contract.zxj}</td>
              <td style="padding:5px" align="center" class="fb">空载黄油<br>嘴离地高</td>
              <td style="padding:5px" align="center">${contract.hyz}</td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" align="center" class="fb">13</td>
          <td style="padding:5px" align="center" class="fb">附件</td>
          <td style="padding:5px" colspan="3" align="center">
            <div style="text-align: left;margin: 0 auto;">
              <span style="font-weight: bold">爬梯:</span>${contract.n27}</span>
              <span style="font-weight: bold">小框:</span>${contract.n24}</span>
              <br>
              <span style="font-weight: bold">蓬杆数:</span><c:out value="${contract.pgsl}" default="无"/>
              <span style="font-weight: bold">蓬杆开孔:</span>${contract.pgksl}<c:if test="${empty contract.pgksl}">无</c:if></span>
            </div>
          </td>
        </tr>

        <!-- L3 -->
        <tr>
          <td style="padding:5px" align="center" class="fb">3</td>
          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" align="center" class="fb">车架</td>
              <td style="padding:5px" colspan="3"
                  align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">前悬</td>
              <td style="padding:5px" align="center">${contract.qx}</td>
              <td style="padding:5px" align="center" class="fb">轴距</td>
              <td style="padding:5px" align="center">${contract.zj}</td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" align="center" class="fb">14</td>
          <td style="padding:5px" align="center" class="fb">工具箱</td>
          <td style="padding:5px" colspan="3" align="center">
            <div style="text-align: left;float:right;width: 85%">
              左:${contract.n14}<br>
              右:${contract.n15}
            </div>
          </td>
        </tr>

        <!-- L4 -->
        <tr>
          <td style="padding:5px" align="center" class="fb">4</td>

          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" align="center" class="fb">板簧</td>
              <td style="padding:5px" colspan="3" align="center">
                  ${contract.n7}
                <c:if test="${contract.trans eq 1}">
                  <c:choose>
                    <c:when test="${contract.bhxz eq 0}">（自备）</c:when>
                    <c:when test="${contract.bhxz eq 1}">（厂配）</c:when>
                  </c:choose>
                </c:if>
              </td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">车架</td>
              <td style="padding:5px" colspan="3"
                  align="center">${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" width="3%" align="center" class="fb">15</td>
          <td style="padding:5px" width="10%" align="center" class="fb">备胎支架</td>
          <td style="padding:5px" width="14%" align="center"><c:out value="${contract.n16}" default="无"/></td>
          <td style="padding:5px" width="10%" align="center" class="fb">升降器</td>
          <td style="padding:5px" width="13%" align="center"><c:out value="${contract.n28}" default="无"/></td>
        </tr>

        <!-- L5 -->
        <tr>
          <td style="padding:5px" align="center" class="fb">5</td>
          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" align="center" class="fb">贯穿梁</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n8}（${contract.gclbz}）</td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">板簧</td>
              <td style="padding:5px" colspan="3" align="center">
                <c:choose>
                  <c:when test="${contract.bhxz eq 0}">（自备）</c:when>
                  <c:when test="${contract.bhxz eq 1}">（厂配）</c:when>
                </c:choose>
                  ${contract.n7}
              </td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" align="center" class="fb">16</td>
          <td style="padding:5px" align="center" class="fb">ABS</td>
          <td style="padding:5px" align="center">
            <c:choose>
              <c:when test="${not empty contract.n17}">${contract.n17}</c:when>
              <c:otherwise>无</c:otherwise>
            </c:choose>
          </td>
          <td style="padding:5px" align="center" class="fb">继动阀</td>
          <td style="padding:5px" align="center">
            <c:out value="${contract.n18}" default="无"/>
          </td>
        </tr>

        <!-- L6 -->
        <tr>
          <td style="padding:5px" align="center" class="fb">6</td>
          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" align="center" class="fb">边梁</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n9}</td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">贯穿梁</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n8}（${contract.gclbz}）</td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" align="center" class="fb">17</td>
          <td style="padding:5px" align="center" class="fb">前支腿</td>
          <td style="padding:5px" align="center">
            <c:choose>
              <c:when test="${not empty contract.n19}">${contract.n19}</c:when>
              <c:otherwise>无</c:otherwise>
            </c:choose>
          </td>
          <td style="padding:5px" align="center" class="fb">水包空</td>
          <td style="padding:5px" align="center">${contract.n20}</td>
        </tr>

        <!-- L7 -->
        <tr>
          <td style="padding:5px" align="center" class="fb">7</td>
          <!-- 新车手续 -->
          <c:choose>
            <c:when test="${contract.trans eq 0}">
              <td style="padding:5px" align="center" class="fb">防水槽</td>
              <td style="padding:5px" colspan="3" align="center">${contract.n26}</td>
            </c:when>
            <c:otherwise>
              <td style="padding:5px" align="center" class="fb">边梁</td>
              <td style="padding:5px" align="center">${contract.n9}</td>
              <td style="padding:5px" align="center" class="fb">防水槽</td>
              <td style="padding:5px" align="center">${contract.n26}</td>
            </c:otherwise>
          </c:choose>

          <td style="padding:5px" align="center" class="fb">18</td>
          <td style="padding:5px" align="center" class="fb">轮圈</td>
          <td style="padding:5px" align="center">${contract.n21}
            <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
          </td>
          <td style="padding:5px" align="center" class="fb">轮胎</td>
          <td style="padding:5px" align="center">${contract.n22}
            <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
          </td>
        </tr>

        <!-- L8 -->
        <tr>
          <td style="padding:5px" align="center" class="fb">8</td>
          <td style="padding:5px" align="center" class="fb">车厢尺寸</td>
          <td style="padding:5px" colspan="3" align="center">${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>

          <td style="padding:5px" align="center" class="fb">19</td>
          <td style="padding:5px" align="center" class="fb">车轴</td>
          <td style="padding:5px" colspan="3" align="center">${contract.n23}</td>
        </tr>

        <!-- L9 -->
        <tr>
          <td style="padding:5px" align="center" class="fb">9</td>
          <td style="padding:5px" align="center" class="fb">车厢底板</td>
          <td style="padding:5px" colspan="3" align="center">${contract.n11}
            <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
          </td>

          <td style="padding:5px" align="center" class="fb">20</td>
          <td style="padding:5px" align="center" class="fb">上叉车</td>
          <td style="padding:5px" align="center">
            <c:if test="${contract.scc eq 0}">是</c:if>
            <c:if test="${contract.scc eq 1}">否</c:if>
          </td>
          <td style="padding:5px" align="center" class="fb">青藏线</td>
          <td style="padding:5px" align="center">
            <c:if test="${contract.qzx eq 0}">是</c:if>
            <c:if test="${contract.qzx eq 1}">否</c:if>
          </td>
        </tr>
      </table>

      <table style="width:100%;border-collapse:collapse;; margin-top:3px" cellpadding="0" cellspacing="0" border="1">
        <tr>
          <td style="padding:5px;width:6%;" align="center" class="fb">其它<br>选装<br>项目</td>
          <td>
            <textarea id="bz" autoHeight="true" style="font-size:1rem;padding:10px;min-height:50px;border: 0px;width:100%;margin: 0 auto;overflow:hidden;" readonly="readonly">${fn:trim(conBg.qtxz)}<c:if test="${not empty conBg.bgjl}">&#10;&#10;====以下是变更记录====&#10;&#10;${fn:trim(conBg.bgjl)}</c:if>
          </textarea>
            <%--<textarea id="bgjl" utoHeight="true" style="display: none;border:1;width:100%;margin: 0 auto;height:100%;overflow:hidden;" readonly="readonly">--%>
                <%--${conBg.bgjl}--%>
            <%--</textarea>--%>
          </td>
        </tr>
        <!--      <tr> -->
        <!--        <td width="6%" align="center" class="fb">备注</td> -->
        <!--        <td>为保证客户订购车辆生产的准确性及交货日期，在车辆订购完毕后24小时内如有配置变更请及时通知，超期不予变更或由客户承担相应费用。</td> -->
        <!--      </tr> -->
      </table>

      <!-- 有价价格查看 -->
      <c:if test="${hasRole}">
        <table style="width:100%;top:0">
          <tr>
            <td class="fs" style="padding:2px;border:0;"><span>&nbsp;&nbsp;本合同范围内车款总价值为人民币<span class="fb"><fmt:formatNumber value="${contract.cjj}" type="currency"/>元</span>，大写：
         <span id="cjj" class="fb"><fmt:formatNumber value="${contract.cjj}" pattern="##"/></span>。客户返利：${contract.khfl}</span></td>
          </tr>
          <tr>
            <td class="fb" style="padding:10px;border:0">三、付款方式：<span class="fs">买受人在签订本订单后预付</span><span class="fb">定金:
          <c:choose>
            <c:when test="${empty contract.dj}">&nbsp;&nbsp;&nbsp;&nbsp;</c:when>
            <c:otherwise><fmt:formatNumber value="${contract.dj}" type="currency"/></c:otherwise>
          </c:choose>
                  元，余款:
         <c:choose>
           <c:when test="${empty contract.dj}">&nbsp;&nbsp;&nbsp;&nbsp;</c:when>
           <c:otherwise><fmt:formatNumber value="${contract.cjj-contract.dj}" type="currency"/></c:otherwise>
         </c:choose>元，</span><span class="fs">在提车前全部结清。</span></td>
          </tr>
          <!--       <tr><td class="fs" style="padding:2px;border:0">四、交付日期：          ，以定金财务到账核实日为准。如因天气等不可抗拒的原因，交货日期顺延。</td></tr> -->
          <!--       <tr><td class="fs" style="padding:2px;border:0">五、交货方式：          。车辆生产完成后我公司负责通知买受人，如果买受人15日内不付款提车，我公司有权作调剂处理，交车日期另行协商。超过三个月不提车视为违约我公司有权对标的物作出任何处理，不再退还定金。</td></tr> -->
          <!--       <tr><td class="fs" style="padding:2px;border:0">六、如更新、维修的车辆，我公司生产的大梁等部件可能与您的原车件有所不同，恕不另行通知。</td></tr> -->
          <!--       <tr><td class="fs" style="padding:2px;border:0">七、请认真确认后签字，一切以合同为准。</td></tr> -->
          <!--       <tr><td class="fs" style="padding:2px;border:0">八、违约责任：以《合同法》协商解决。</td></tr> -->
        </table>
        <textarea id="bgjl" rows="15" style="display:none;border:0;width:100%;margin: 0 auto;height:100%;overflow:hidden;" readonly="readonly">
            ${conBg.bgjl}
        </textarea>
        <!-- <table style="width:100%"> -->
        <!-- <tr> -->
        <!-- <td class="fb" width="50%" height="80px" style="border:0"><span style="margin-left:30px">委托代理人（签字）：</span></td> -->
        <!-- <td class="fb" width="50%" style="border:0"> 买受人名称：</td> -->
        <!-- </tr> -->
        <!-- <tr> -->
        <!-- <td class="fb" height="80px" style="border:0"></td> -->
        <!-- <td class="fb" style="border:0">委托代理人（签字/盖章）：</td> -->
        <!-- </tr> -->
        <!-- <tr> -->
        <!-- <td class="fb" height="80px" style="border:0"><span style="margin-left: 30px">日 期：2019年 月 日</span> </td> -->
        <!-- <td class="fb" style="border:0">日 期：20 年 月 日</td> -->
        <!-- </tr> -->
        <!-- </table> -->
      </c:if>
    </div>

  </c:when>
  <c:otherwise>
    <div style="text-align:center;color:red">系统中没有合同信息！</div>
  </c:otherwise>
</c:choose>

<!-- <div id="toPrint"> -->
<!-- style="display:inline;width:80px;height:20px;font-size:14px;border-radius:10px;border:1px solid blue" -->
<!-- <div style="width:850px;border:1px solid red;margin: 0 auto;"> -->
<!--   <div style="width:50%;border-bottom: 1px solid blue;display:inline;">合同号：20191109002</div> -->
<!--   <div style="width:40%;border-bottom: 1px solid green;display:inline;">变更日期：2019-11-10</div>  -->
<!-- </div> -->
<!-- <div style="width:850px;margin:0 auto;border: 1px solid yellow">变更内容：1、SDK水电费乐山大佛是打飞机乐山大佛<br>2、胜利大街乐山大佛</div> -->
<!-- </div> -->
<div id="dg" style="z-index: 9999; position: fixed ! important; right: 25px; top: 15px;">
  <input type="button" id="printHt" value="打印合同" style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px">
  <!--   <a id="printHt" style="cursor:pointer;">打印合同</a> -->
</div>
<div>
  <c:forEach items="${conBg.bgmxForP}" var="bg">
    明细：${bg.bgjlmx}<br>
    差价：${bg.bgmxcj}<br>
    销售内勤：${bg.contractBg.xsnq}<br>

  </c:forEach>

</div>
<script type="text/javascript">
    //   $(document).ready(function(){
    //     $("#printHt").click(function(){
    // //       $(".ht").printArea();
    //        $("#toPrint").printArea();
    //     });
    //   });
</script>
</body>
</html>