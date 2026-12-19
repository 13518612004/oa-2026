<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">

  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>--%>

  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/ckeditor/ckeditor.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>

  <style>
    tr :hover {
      background-color: red;
    }
  </style>

  <script type="text/javascript">
    $(function () {
      // 最大长度40
      $('input').attr('maxlength', 40);
      $('input[type=text]').css('width', '350px');
      $('input[type=text]').css('cursor', 'pointer');

      $('#commit').click(function () {

        // alert(JSON.stringify($('form').parseForm()));

        var parentWindow = window.opener;// 获取父级window
        if(parentWindow){
          // parentWindow.document.getElementById("id").value= "xxxx";// 给父级画面的元素赋值
          // commit2("form", "/oa/task/createZppgd");
          $.ajax({
            type: 'POST',
            url: '/oa/task/createZppgd',
            contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional: true, //传统的方式来序列化数据
            data: JSON.stringify($('form').parseForm()),
            success: function (result) {
              if (result.status) {
                parentWindow.document.getElementById("query").click(); //= "xxxx";// 给父级画面的元素赋值
                window.open("", parentWindow.name).focus();// 返回父级画面
                window.close(); // 关闭当前画面
              }
              else {
                alert(result.msg);
              }
            }
          });

/*          parentWindow.document.getElementById("query").click(); //= "xxxx";// 给父级画面的元素赋值
          window.open("", parentWindow.name).focus();// 返回父级画面
         window.close(); // 关闭当前画面*/
        }


      });
    });
  </script>
</head>
<body>
<form id="form">
  <div style="width: 800px;z-index: 1000;background-color: #fff;border-radius: 5px;opacity:0.98;">
  <div id="dispatch" style="width: 100%;">
    <div style="font-size: 24px;text-align: center;font-weight: bold;padding: 8px;">
      <c:choose>
        <c:when test="${dispatchData.gcys eq '单车'}">单车装配派工单</c:when>
        <c:when test="${dispatchData.trans eq 0}">新车装配派工单</c:when>
        <c:when test="${dispatchData.trans eq 1}">置换车装配派工单</c:when>
      </c:choose>
      </div>
    <c:if test="${dispatchData.status eq 0}">
      <div style="color: red;text-align: center">合同审核中，请稍后(^_−)☆</div>
    </c:if>
    <style>

      /* FFF38F D5EBF9 */
      .table tr:nth-child(odd){
        background: #fff;
      }

      .table tr:nth-child(even){
        background: #fff;
      }

      /*居中*/
      .center {
        text-align: center
      }
      .w50 {
        width: 70px;
      }
      .w100 {
        width: 100px;
      }
      .w160 {
        width: 160px;
      }
      .w200 {
        width: 200px;
      }
      .w250 {
        width: 250px;
      }
      .w360 {
        width: 360px;
      }

      /*手动输入项标识*/
      .sdsr {
        background-color: #fbdd52;
      }
      input {
        border: 0;
      }
      .table thead tr td {
        font-size: 1.25rem;
        font-family: '微软雅黑';
        /*background-color: #C9E8FF;*/
        text-align: center;
        font-weight: bold;
      }
      .table tbody tr td {
        font-size: 0.9rem;
        padding: 4px;
        border: 1px solid black;
      }

      ul {
          height: 25px;
          list-style-type: none;
          padding: 0
      }
      li {
          /*height: 30px;*/
          display: inline-block;
          /*width: 32%;*/
          /*margin: 0 10px;*/
          /*border: #0f74a8 1px solid;*/
      }
    </style>
    <div style="width: 98%;height: 90%;border: 0 solid red;margin: auto">
      <div style="width: 100%;height:25px;">
        <ul>
          <li style="width: 33%;">合同号：${dispatchData.contract_no}<c:if test="${dispatchData.version gt 0}">(v${dispatchData.version})</c:if></li>
          <li style="width: 32%;">销售区域：${dispatchData.areaName}</li>
<%--          <li style="width: 33%;">派工编号：</li>--%>
        </ul>
        <input type="hidden" name="contractNo" value="${dispatchData.contract_no}<c:if test="${dispatchData.version gt 0}">(v${dispatchData.version})</c:if>">
        <input type="hidden" name="contractId" value="${dispatchData.cId}">
        <input type="hidden" name="areaName" value="${dispatchData.areaName}">
      </div>
<%--      新车派工单--%>
      <c:if test="${dispatchData.trans eq 0 && dispatchData.gcys ne '单车'}">
        <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
          <tbody>
            <tr style="font-weight: bold">
              <td style="width: 40px;text-align: center">类型</td>
              <td style="width: 90px;text-align: center">名称</td>
              <td style="width: 400px;text-align: center">配置</td>
              <td style="width: 240px;text-align: center">备注</td>
            </tr>
            <%--第1行--%>
            <tr>
              <td rowspan="14" style="text-align:center;">上装</td>
              <td style="text-align:center;">牵引车</td>
              <td>${dispatchData.qyc}
                <c:if test="${dispatchData.qydl eq 1}">（油）<c:set var="qycX" value="${dispatchData.qyc}（油）" /></c:if>
                <c:if test="${dispatchData.qydl eq 2}">（LNG）<c:set var="qycX" value="${dispatchData.qyc}（LNG）" /></c:if>
                <c:if test="${dispatchData.qydl eq 3}">（CNG）<c:set var="qycX" value="${dispatchData.qyc}（CNG）" /></c:if>
                <c:if test="${dispatchData.qydl eq 4}">（电动）<c:set var="qycX" value="${dispatchData.qyc}（电动）" /></c:if>
                <c:if test="${dispatchData.qydl eq 5}">（其它）<c:set var="qycX" value="${dispatchData.qyc}（其它）" /></c:if>
              <input type="hidden" name="qyc" value="${qycX}">
              </td>
              <%-- 备注--%>
              <td rowspan="14">
                <div style="width: 100%;max-width: 240px;height:auto;">
                  <textarea id="remark" name="remark" rows="20" cols="20" style="width: 100%;height:420px;border: 0;padding-top: 0"></textarea>
                </div>
              </td>
            </tr>
            <%-- 第2行--%>
            <tr>
              <td style="text-align: center">新旧</td>
              <td>
                <c:choose>
                  <c:when test="${dispatchData.trans eq 0}">新车</c:when>
<%--                  <c:when test="${dispatchData.trans eq 1}">旧车</c:when>--%>
                </c:choose>
                <input type="hidden" name="trans" value="新车">
              </td>
            </tr>
            <%-- 第3行--%>
            <tr>
              <td style="text-align: center">车型</td>
              <td>${dispatchData.gcys}（${dispatchData.pack}<c:if test="${empty dispatchData.pack}">定制版</c:if>）</td>
              <input type="hidden" name="gcys" value="${dispatchData.gcys}（${dispatchData.pack}<c:if test="${empty dispatchData.pack}">定制版</c:if>）">
            </tr>
            <tr>
              <td style="text-align: center">规格</td>
              <td>${dispatchData.ggxx}</td>
              <input type="hidden" name="ggxx" value="${dispatchData.ggxx}">
            </tr>
            <%-- 第4行--%>
            <tr>
              <td style="text-align: center">颜色</td>
              <td>${dispatchData.cxys}/${dispatchData.dlys}</td>
              <input type="hidden" name="cxys" value="${dispatchData.cxys}/${dispatchData.dlys}">
            </tr>
            <%-- 第5行--%>
            <tr>
              <td style="text-align: center">中心距</td>
              <td>${dispatchData.zxj}</td>
              <input type="hidden" name="zxj" value="${dispatchData.zxj}">
            </tr>
            <%-- 第6行--%>
            <tr>
              <td style="text-align: center">离地高度</td>
              <td>${dispatchData.ldgd}</td>
              <input type="hidden" name="ldgd" value="${dispatchData.ldgd}">
            </tr>
            <%-- 第7行--%>
            <tr>
              <td class="center">后门样式</td>
              <td>${dispatchData.hmys}
                <input type="hidden" id="hmys" name="hmys" value="${dispatchData.hmys}">
              </td>
            </tr>
            <%-- 第8行--%>
            <tr>
              <td class="center">栏板样式</td>
              <td>${dispatchData.clbys}
                <input type="hidden" style="width:260px" id="clbys" name="clbys" value="${dispatchData.clbys}">
              </td>
            </tr>
            <%-- 第9行--%>
            <tr>
              <td class="center">棚杆</td>
              <td>
                <input type="text" id="pg" name="pg" value='${dispatchData.pgsl}<c:if test="${empty dispatchData.pgsl}">无</c:if>'>
              </td>
            </tr>
            <%-- 第10行--%>
            <tr>
              <td class="center">爬梯</td>
              <td>
                <input type="text" id="pt" name="pt" value="${dispatchData.pt}">
              </td>
            </tr>
            <%-- 第11行--%>
            <tr>
              <td class="center">小框</td>
              <td>
                <input type="text" id="xk" name="xk" value="${dispatchData.xk}">
              </td>
            </tr>
            <%-- 第12行--%>
            <tr>
              <td class="center">工具箱左</td>
              <td>
                <input type="text" id="gjxz" name="gjxz" value="${dispatchData.gjxz}">
              </td>
            </tr>
            <%-- 第13行--%>
            <tr>
              <td class="center">工具箱右</td>
              <td>
                <input type="text" id="gjxy" name="gjxy" value="${dispatchData.gjxy}">
              </td>
            </tr>
            <%-- 第14行--%>
            <tr>
              <td rowspan="10" class="center">下盘</td>
              <td class="center">打车架号</td>
              <td>
                <select id="dvin" name="dvin" style="width: 50px">
                  <option value="是">是</option>
                  <option value="否">否</option>
                </select>
              </td>
              <td rowspan="10">
                <div style="width: 100%;max-width: 240px;height:auto;">
<%--                  <textarea id="remark" name="remark" rows="20" cols="20" style="width: 100%;height:250px;border: 0;padding-top: 0"></textarea>--%>
                </div>
              </td>
            </tr>
            <%-- 第15行--%>
            <tr>
              <td class="center">棚杆吊架</td>
              <td>
                <select id="pgdj" name="pgdj" style="width: 50px">
                  <option value="否">否</option>
                  <option value="是">是</option>
                </select>
              </td>
            </tr>
            <tr>
              <td style="text-align: center">升降器</td>
              <td>
                <input type="text" id="sjq" name="sjq" value="${dispatchData.sjq}">
              </td>
            </tr>
            <tr>
              <td style="text-align: center">前支腿</td>
              <td>
                <input type="text" id="qzt" name="qzt" value="${dispatchData.qzt}">
              </td>
            </tr>
            <tr>
              <td class="center">继动阀</td>
              <td>
                <input type="text" id="jdf" name="jdf" value="${dispatchData.jdf}">
              </td>
            </tr>
            <tr>
              <td class="center">ABS</td>
              <td>
                <input type="text" id="abs" name="abs" value="${dispatchData.abs}">
              </td>
            </tr>
            <tr>
              <td class="center">板簧</td>
              <td>
                <c:set var="bhzx"/>
                <c:choose>
                  <c:when test="${dispatchData.bhxz eq 0}"><c:set var="bhzx" value="（自备）"/></c:when>
                  <c:when test="${dispatchData.bhxz eq 1}"><c:set var="bhzx" value="（厂配）"/></c:when>
                </c:choose>
                <input type="text" id="bh" name="bh" value="${dispatchData.bh}${bhzx}${dispatchData.bhaz}">
              </td>
            </tr>
            <tr>
              <td class="center">车桥</td>
              <td>
                <input type="text" style="width:300px" id="cz" name="cz" value="${dispatchData.cz}">
              </td>
            </tr>
            <tr>
              <td class="center">轮胎</td>
              <td>
                <input type="text" id="ltxh" name="ltxh" value="${dispatchData.ltxh}<c:if test="${dispatchData.ltsl gt 0}">（${dispatchData.ltsl}条）</c:if>">
              </td>
            </tr>
            <tr>
              <td class="center">钢圈</td>
              <td>
                <input type="text" id="gq" name="gq" value="${dispatchData.gq}<c:if test="${dispatchData.gqsl gt 0}">（${dispatchData.gqsl}个）</c:if>">
              </td>
            </tr>
          </tbody>
        </table>
      </c:if>

<%--      维修置换车装配选项--%>
      <c:if test="${dispatchData.trans eq 1 && dispatchData.gcys ne '单车'}">
        <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
          <tbody>
          <tr style="font-weight: bold">
            <td style="width: 40px;text-align: center">类型</td>
            <td style="width: 90px;text-align: center">名称</td>
            <td style="width: 400px;text-align: center">配置</td>
            <td style="width: 240px;text-align: center">备注</td>
          </tr>
            <%--第1行--%>
          <tr>
            <td rowspan="14" style="text-align:center;">上装</td>
            <td style="text-align:center;">牵引车</td>
            <td>${dispatchData.qyc}
              <c:if test="${dispatchData.qydl eq 1}">（油）<c:set var="qycX" value="${dispatchData.qyc}（油）" /></c:if>
              <c:if test="${dispatchData.qydl eq 2}">（LNG）<c:set var="qycX" value="${dispatchData.qyc}（LNG）" /></c:if>
              <c:if test="${dispatchData.qydl eq 3}">（CNG）<c:set var="qycX" value="${dispatchData.qyc}（CNG）" /></c:if>
              <input type="hidden" name="qyc" value="${qycX}">
            </td>
              <%-- 备注--%>
            <td rowspan="14">
              <div style="width: 100%;max-width: 240px;height:auto;">
                <textarea id="remark" name="remark" rows="23" cols="20" style="width: 100%;height:450px;border: 0px;padding-top: 0"></textarea>
              </div>
            </td>
          </tr>
            <%-- 第2行--%>
          <tr>
            <td style="text-align: center">新旧</td>
            <td>
              <c:choose>
                <c:when test="${dispatchData.trans eq 1}">置换</c:when>
                <%--                  <c:when test="${dispatchData.trans eq 1}">旧车</c:when>--%>
              </c:choose>
              <input type="hidden" name="trans" value="置换">
            </td>
          </tr>
            <%-- 第3行--%>
          <tr>
            <td style="text-align: center">车型</td>
            <td>${dispatchData.gcys}（${dispatchData.pack}<c:if test="${empty dispatchData.pack}">定制版</c:if>）</td>
            <input type="hidden" name="gcys" value="${dispatchData.gcys}（${dispatchData.pack}<c:if test="${empty dispatchData.pack}">定制版</c:if>）">
          </tr>
          <tr>
              <td style="text-align: center">规格</td>
            <td>${dispatchData.ggxx}</td>
            <input type="hidden" name="ggxx" value="${dispatchData.ggxx}">
          </tr>
            <%-- 第4行--%>
          <tr>
            <td style="text-align: center">颜色</td>
            <td>${dispatchData.cxys}/${dispatchData.dlys}</td>
            <input type="hidden" name="cxys" value="${dispatchData.cxys}/${dispatchData.dlys}">
          </tr>
            <%-- 第5行--%>
          <tr>
            <td style="text-align: center">中心距</td>
            <td>${dispatchData.zxj}</td>
            <input type="hidden" name="zxj" value="${dispatchData.zxj}">
          </tr>
            <%-- 第6行--%>
          <tr>
            <td style="text-align: center">离地高度</td>
            <td>${dispatchData.ldgd}</td>
            <input type="hidden" name="ldgd" value="${dispatchData.ldgd}">
          </tr>
            <%-- 第7行--%>
          <tr>
            <td class="center">后门样式</td>
            <td>${dispatchData.hmys}
              <input type="hidden" id="hmys" name="hmys" value="${dispatchData.hmys}">
            </td>
          </tr>
            <%-- 第8行--%>
          <tr>
            <td class="center">栏板样式</td>
            <td>${dispatchData.clbys}
              <input type="hidden" style="width:260px" id="clbys" name="clbys" value="${dispatchData.clbys}">
            </td>
          </tr>
            <%-- 第9行--%>
          <tr>
            <td class="center">棚杆</td>
            <td>
              <input type="text" id="pg" name="pg" value='${dispatchData.pgsl}<c:if test="${empty dispatchData.pgsl}">无</c:if>'>
            </td>
          </tr>
            <%-- 第10行--%>
          <tr>
            <td class="center">爬梯</td>
            <td>
              <input type="text" id="pt" name="pt" value="${dispatchData.pt}">
            </td>
          </tr>
            <%-- 第11行--%>
          <tr>
            <td class="center">小框</td>
            <td>
              <input type="text" id="xk" name="xk" value="${dispatchData.xk}">
            </td>
          </tr>
            <%-- 第12行--%>
          <tr>
            <td class="center">工具箱左</td>
            <td>
              <input type="text" id="gjxz" name="gjxz" value="${dispatchData.gjxz}">
            </td>
          </tr>
            <%-- 第13行--%>
          <tr>
            <td class="center">工具箱右</td>
            <td>
              <input type="text" id="gjxy" name="gjxy" value="${dispatchData.gjxy}">
            </td>
          </tr>
            <%-- 第14行--%>
          <tr>
            <td rowspan="13" class="center">下盘</td>
            <td class="center">打车架号</td>
            <td>
              <select id="dvin" name="dvin" style="width: 50px">
                <option value="否">否</option>
                <option value="是">是</option>
              </select>
            </td>
            <td rowspan="13">
              <div style="width: 100%;max-width: 240px;height:auto;">
<%--                <textarea id="remark" name="remark" rows="23" cols="20" style="width: 100%;height:250px;border: 0px;padding-top: 0"></textarea>--%>
              </div>
            </td>
          </tr>
            <%-- 第15行--%>
          <tr>
            <td class="center">棚杆吊架</td>
            <td>
              <select id="pgdj" name="pgdj" style="width: 50px">
                <option value="否">否</option>
                <option value="是">是</option>
              </select>
            </td>
          </tr>
          <tr>
            <td style="text-align: center">升降器</td>
            <td>
              <input type="text" id="sjq" name="sjq" value="${dispatchData.sjq}">
            </td>
          </tr>
          <tr>
            <td style="text-align: center">储气筒</td>
            <td>
              <input type="text" id="cqt" name="cqt">
            </td>
          </tr>
          <tr>
            <td style="text-align: center">前支腿</td>
            <td>
              <input type="text" id="qzt" name="qzt" value="${dispatchData.qzt}">
            </td>
          </tr>
          <tr>
            <td style="text-align: center">平衡梁</td>
            <td>
              <input type="text" id="phl" name="phl" value="${dispatchData.phl}">
            </td>
          </tr>
          <tr>
            <td class="center">继动阀</td>
            <td>
              <input type="text" id="jdf" name="jdf" value="${dispatchData.jdf}">
            </td>
          </tr>
          <tr>
            <td class="center">尾灯</td>
            <td>
              <input type="text" id="wdys" name="wdys" value="${dispatchData.wdys}">
            </td>
          </tr>
          <tr>
            <td class="center">ABS</td>
            <td>
              <input type="text" id="abs" name="abs" value="${dispatchData.abs}">
            </td>
          </tr>
          <tr>
            <td class="center">板簧</td>
            <td>
              <c:set var="bhzx"/>
              <c:choose>
                <c:when test="${dispatchData.bhxz eq 0}"><c:set var="bhzx" value="（自备）"/></c:when>
                <c:when test="${dispatchData.bhxz eq 1}"><c:set var="bhzx" value="（厂配）"/></c:when>
              </c:choose>
              <input type="text" id="bh" name="bh" value="${dispatchData.bh}${bhzx}${dispatchData.bhaz}">
            </td>
          </tr>
          <tr>
            <td class="center">车桥</td>
            <td>
              <input type="text" style="width:300px" id="cz" name="cz" value="${dispatchData.cz}">
            </td>
          </tr>
          <tr>
            <td class="center">轮胎</td>
            <td>
              <input type="text" id="ltxh" name="ltxh" value="${dispatchData.ltxh}<c:if test="${dispatchData.ltsl gt 0}">（${dispatchData.ltsl}条）</c:if>">
            </td>
          </tr>
          <tr>
            <td class="center">钢圈</td>
            <td>
              <input type="text" id="gq" name="gq" value="${dispatchData.gq}<c:if test="${dispatchData.gqsl gt 0}">（${dispatchData.gqsl}个）</c:if>">
            </td>
          </tr>
          </tbody>
        </table>
      </c:if>

      <%--      单车装配选项--%>
      <c:if test="${dispatchData.gcys eq '单车'}">
        <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
          <tbody>
          <tr style="font-weight: bold">
            <td style="width: 40px;text-align: center">类型</td>
            <td style="width: 90px;text-align: center">名称</td>
            <td style="width: 400px;text-align: center">配置</td>
            <td style="width: 240px;text-align: center">备注</td>
          </tr>
            <%--第1行--%>
          <input type="hidden" name="trans" value="${dispatchData.gcys}">
          <tr>
            <td rowspan="13" style="text-align:center;">单车</td>
            <td style="text-align:center;">牵引车</td>
            <td>${dispatchData.qyc}
              <input type="hidden" name="qyc" value="${dispatchData.qyc}">
            </td>
              <%-- 备注--%>
            <td rowspan="9">
              <div style="width: 100%;max-width: 240px;height:auto;">
                <textarea id="remark" name="remark" rows="23" cols="20" style="width: 100%;height:450px;border: 0px;padding-top: 0"></textarea>
              </div>
            </td>
          </tr>
            <%-- 第2行--%>
          <tr>
            <td style="text-align: center">车架号</td>
            <td>${dispatchData.vin}
              <input type="hidden" name="vin" value="${dispatchData.vin}">
            </td>
          </tr>
            <%-- 第3行--%>
          <tr>
            <td style="text-align: center">规格</td>
            <td>${dispatchData.ggxx}</td>
            <input type="hidden" name="ggxx" value="${dispatchData.ggxx}">
          </tr>
            <%-- 第4行--%>
          <tr>
            <td style="text-align: center">颜色</td>
            <td>${dispatchData.cxys}</td>
            <input type="hidden" name="cxys" value="${dispatchData.cxys}">
          </tr>
            <%-- 第7行--%>
          <tr>
            <td class="center">后门样式</td>
            <td>${dispatchData.hmys}
              <input type="hidden" id="hmys" name="hmys" value="${dispatchData.hmys}">
            </td>
          </tr>
            <%-- 第8行--%>
          <tr>
            <td class="center">栏板样式</td>
            <td>${dispatchData.clbys}
              <input type="hidden" style="width:260px" id="clbys" name="clbys" value="${dispatchData.clbys}">
            </td>
          </tr>
            <%-- 第9行--%>
          <tr>
            <td class="center">棚杆</td>
            <td>
              <input type="text" id="pg" name="pg" value='${dispatchData.pgsl}<c:if test="${empty dispatchData.pgsl}">无</c:if>'>
            </td>
          </tr>
            <%-- 第10行--%>
          <tr>
            <td class="center">爬梯</td>
            <td>
              <input type="text" id="pt" name="pt" value="${dispatchData.pt}">
            </td>
          </tr>
            <%-- 第11行--%>
          <tr>
            <td class="center">小框</td>
            <td>
              <input type="text" id="xk" name="xk" value="${dispatchData.xk}">
            </td>
          </tr>
            <%-- 第12行--%>
          <tr>
            <td class="center">工具箱左</td>
            <td>
              <input type="text" id="gjxz" name="gjxz" value="${dispatchData.gjxz}">
            </td>
            <td rowspan="4">
              <div style="width: 100%;max-width: 240px;height:auto;">
<%--                <textarea id="remark" name="remark" rows="23" cols="20" style="width: 100%;height:200px;border: 0px;padding-top: 0"></textarea>--%>
              </div>
            </td>
          </tr>
            <%-- 第13行--%>
          <tr>
            <td class="center">工具箱右</td>
            <td>
              <input type="text" id="gjxy" name="gjxy" value="${dispatchData.gjxy}">
            </td>
          </tr>
            <%-- 第14行--%>
          <tr>
            <td class="center">打车架号</td>
            <td>
              <select id="dvin" name="dvin" style="width: 50px">
                <option value="是">是</option>
                <option value="否">否</option>
              </select>
            </td>
          </tr>
            <%-- 第15行--%>
          <tr>
            <td class="center">棚杆吊架</td>
            <td>
              <select id="pgdj" name="pgdj" style="width: 50px">
                <option value="否">否</option>
                <option value="是">是</option>
              </select>
            </td>
          </tr>
      </table>
      </c:if>

      <table style="width: 100%;border: 1px black;border-collapse: collapse">
        <tr>
          <td style="width: 35%;padding-left: 3px">制单：${gate.name}</td>
          <td style="width: 33%">审核：</td>
<%--          <td style="width: 25%">复核：</td>--%>
          <td style="width: 32%">单据日期：${currentDate}</td>
        </tr>
      </table>
      <div style="width: 100%;text-align: center">
        <input style="margin:auto;cursor: pointer" type="button" id="commit" value="提交"/>
      </div>
    </div>
  </div>
  </div>
  <input type="hidden" id="yyId" name="yyId" value="${yyId}">
</form>
</body>
</html>