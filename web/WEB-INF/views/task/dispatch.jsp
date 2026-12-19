<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">

  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/oa_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>--%>

  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<%--  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>--%>
<%--  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/ckeditor/ckeditor.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>

  <style>
    tr :hover {
      background-color: red;
    }
  </style>

  <script type="text/javascript">
    $(function () {
      var msg = "${msg}";
      if (msg != '') {
        $('form').empty();
        $('form').append(
            '<div style="color:red;font-weight:bold;">'+msg+'</div>'
        );
        // alert(msg);
      }

      // 若为单车，则不显示下盘件，调整备注框大小
      if (${fn:contains(dispatchData.gcys, '单车')}) {
        $('#xpj').remove();
        $('#remark').css("height", '850px');
        $('#remark').parent().css("margin-top", '0px');
        // 非单车项目显示点
        $('.fdc').val('无');
      }
      if ('${dispatchData.trans}' == '1') {
        $('#ggxh').val('以旧换新');
      }

      // 计算底盘工序车长和车宽
      var ggxxStr = ($("#hidGgxx").val()).split('*');
      if (ggxxStr.length > 1) {
        $("#jzc").val(Number(ggxxStr[0])-20);
        $("#jzk").val(Number(ggxxStr[1])-10);
      }
      // 计算厢板装配车长
      $("#clc").val(Number($("#jzc").val()) + 10);
      // 计算厢板装配车宽
      $("#clk").val($("#jzk").val());
      // 计算厢板装配车高
      $("#clg").val(ggxxStr[2]);

      // 计算前悬长
      // if ($("#zjc").val() != '无' && $("#hxc").val() != '无') {
      //   $("#qxc").val(Number(ggxxStr[0]) - Number($("#zjc").val()) - Number($("#hxc").val()) - 2640);
      // }
      // else {
      //   $("#qxc").val('(*◎ｖ◎*)');
      // }

      if ($('#isDpb').val() != '1') {
        var xbs = ($("#xb").val()).split('  ');
        if (xbs.length > 1) {
          // 厢板
          $("#xb").val(xbs[0].split('，')[0] + xbs[1]);
        }
        else {
          // 厢板
          $("#xb").val(xbs[0].split('，')[0]);
        }
      }

      // 保存派工单
      $('#commit').click(function() {

        var count = 0;
        $('input[type=text]').each(function (index) {
          $(this).css('background-color', '#fff');
          if ($.trim($(this).val()) == '') {
            // $(this).css('border-bottom-color', 'red');
            $(this).css('background-color', 'red');
            count++;
          }
          console.log(index+"-"+$(this).attr('id')+':'+$(this).val());
        });
        if (count > 0) {
          alert('请完善一下配置数据！')
        } else {
          if (window.opener != null && !window.opener.closed) {
            window.opener.BBBB();//调用主页面的函数
          }
          commit2("dispatchForm", "/oa/contract/createDispatch");
        }
      });
    });

    // // 打印变更
    // function printBg(id) {
    //   $("#" + id).printArea();
    // }
  </script>
</head>
<body>
  <form id="dispatchForm">
  <div style="width: 800px;z-index: 1000;background-color: #fff;border-radius: 5px;opacity:0.98;">
  <div id="dispatch" style="width: 100%;">
    <div style="font-size: 24px;text-align: center;font-weight: bold;padding: 8px;">生产派工单</div>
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
      .w40 {
        width: 45px;
      }
      .w50 {
        width: 70px;
      }
      .w100 {
        width: 100px;
      }
      .w130 {
        width: 130px;
      }
      .w160 {
        width: 160px;
      }
      .w200 {
        width: 200px;
      }
      .w240 {
        width: 240px;
      }
      .w360 {
        width: 360px;
      }
      .w400 {
        width: 400px;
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

    </style>
    <div style="width: 98%;height: 90%;border: 0px solid red;margin: auto">
      <div style="width: 100%;height:auto">
        <%--<p style="text-align: left;">
          合同号：<input type="text" id="conVer" name="conVer" readonly value='${dispatchData.contract_no}<c:if test="${dispatchData.version gt 0}">(v${dispatchData.version})</c:if>'>&nbsp;&nbsp;
          <input type="hidden" id="conId" name="conId" value="${dispatchData.cId}">
&lt;%&ndash;          生产号：<input class="w100" id="sch">&ndash;%&gt;
          区域标准：<input type="text" class="w100" id="qybz" name="qybz" value="${dispatchData.qybz}">
          活式运输：<input type="text" class="w50" id="hsys" name="hsys" value="<c:choose><c:when test="${dispatchData.sfhy eq 0}">是</c:when><c:when test="${dispatchData.sfhy eq 1}">否</c:when></c:choose>">
          <br>
          &lt;%&ndash;离地高：<input type="text" class="w100" id="ldg" name="ldg" value="${dispatchData.ldgd}">&nbsp;&nbsp;&ndash;%&gt;
          <c:choose>
            <c:when test="${dispatchData.qydl eq 1}"><c:set var="dl" value="油"/> </c:when>
            <c:when test="${dispatchData.qydl eq 2}"><c:set var="dl" value="LNG"/></c:when>
            <c:when test="${dispatchData.qydl eq 3}"><c:set var="dl" value="CNG"/></c:when>
            <c:when test="${dispatchData.qydl eq 4}"><c:set var="dl" value="电动"/></c:when>
            <c:when test="${dispatchData.qydl eq 5}"><c:set var="dl" value="甲醇"/></c:when>
            <c:when test="${dispatchData.qydl eq 6}"><c:set var="dl" value="氢"/></c:when>
          </c:choose>
          牵引车：<input type="text" style="width: 100px" id="qyc" name="qyc" value="${dispatchData.qyc}<c:if test="${not empty dl}">（${dl}）</c:if>">
          <br>
          型号：<input type="text" style="width: 300px" id="cx" name="cx" value="${dispatchData.gcys}${dispatchData.ggxx}">
          公告型号：<input type="text" style="width: 300px" id="ggxh" name="ggxh" value="${dispatchData.ggxh}">
        </p>--%>


          <input type="hidden" id="conId" name="conId" value="${dispatchData.cId}">

        <table>
          <tr>
            <td>合同号：<input type="text" id="conVer" name="conVer" readonly value='${dispatchData.contract_no}<c:if test="${dispatchData.version gt 0}">(v${dispatchData.version})</c:if>'></td>
            <td>区域标准：<input type="text" class="w100" id="qybz" name="qybz" value="${dispatchData.qybz}"></td>
          </tr>
          <tr>
            <c:choose>
              <c:when test="${dispatchData.qydl eq 1}"><c:set var="dl" value="油"/> </c:when>
              <c:when test="${dispatchData.qydl eq 2}"><c:set var="dl" value="LNG"/></c:when>
              <c:when test="${dispatchData.qydl eq 3}"><c:set var="dl" value="CNG"/></c:when>
              <c:when test="${dispatchData.qydl eq 4}"><c:set var="dl" value="电动"/></c:when>
              <c:when test="${dispatchData.qydl eq 5}"><c:set var="dl" value="甲醇"/></c:when>
              <c:when test="${dispatchData.qydl eq 6}"><c:set var="dl" value="氢"/></c:when>
            </c:choose>
            <td>牵引车：<input type="text" style="width: 400px" id="qyc" name="qyc" value="${dispatchData.qyc}<c:if test="${not empty dl}">（${dl}）</c:if>"></td>
            <td>活式运输：<input type="text" class="w50" id="hsys" name="hsys" value="<c:choose><c:when test="${dispatchData.sfhy eq 0}">是</c:when><c:when test="${dispatchData.sfhy eq 1}">否</c:when></c:choose>"></td>
          </tr>
          <tr>
            <td>车类型：<input type="text" style="width: 300px" id="cx" name="cx" value="${dispatchData.gcys}${dispatchData.ggxx}"></td>
            <td>公告型号：<input type="text" style="width: 200px" id="ggxh" name="ggxh" value="${dispatchData.ggxh}"></td>
          </tr>
        </table>
      </div>
      <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
        <tbody>
          <tr style="font-weight: bold">
            <td style="width: 40px;text-align: center">班组</td>
            <td style="width: 90px;text-align: center">名称</td>
            <td style="width: 400px;text-align: center">技术标准</td>
            <td style="width: 240px;text-align: center">备注</td>
          </tr>
          <tr>
            <td rowspan="2" style="text-align:center;border-top: medium double black">纵<br>梁</td>
            <td style="text-align:center;border-top: medium double black">立板</td>
            <td style="border-top: medium double black">
              前 高：<input type="text" class="w50 sdsr fdc" id="lbqg" name="lbqg">
              后 高：<input type="text" class="w50 sdsr fdc" id="lbhg" name="lbhg">
              厚度：<input type="text" class="w50 fdc" id="lbhd" name="lbhd" value="${fn:substring(dispatchData.lb, 1, 10)}${dispatchData.lbbz}">
            </td>
            <td rowspan="30" style="border-top: medium double black">
              <div style="width: 100%;max-width: 240px;height: 950px;margin-top: -35px">
                <textarea id="remark" name="remark" rows="30" cols="20" style="margin-top:1px;width: 100%;height:950px;border: 0px;padding-top: 0"><c:forEach items="${dispatchData.xpbzList}" var="xpbz">${xpbz.remark}&#13;</c:forEach></textarea>
              </div>
            </td>
          </tr>
          <tr>
            <td style="text-align: center">翼板</td>
            <td>
              上/宽：<input type="text" class="w50 fdc" id="ybsk" name="ybsk" value="${fn:substring(dispatchData.syb, 1, 10)}*${dispatchData.sybbz}">
              下/宽：<input type="text" class="w50 fdc" id="ybxk" name="ybxk" value="${fn:substring(dispatchData.xyb, 1, 10)}*${dispatchData.xybbz}">
              台阶：<input type="text" class="w50 sdsr fdc" id="tjg" name="tjg" value="${dispatchData.tjgd}">
            </td>
          </tr>
          <tr>
            <td rowspan="8" class="center" style="border-top: medium double black">底<br>盘</td>
            <td class="center" style="border-top: medium double black">架 子</td>
            <td style="border-top: medium double black">
              <input type="hidden" id="hidGgxx" value="${dispatchData.ggxx}">
              长：<input type="text" class="w50 sdsr" id="jzc" name="jzc">
              前/后宽：<input type="text" class="w200" id="jzk" name="jzk">
            </td>
          </tr>
          <tr>
            <td class="center">边 梁</td>
            <td>
              <input type="text" class="w200" id="bl" name="bl" value="${dispatchData.bl}">&nbsp;&nbsp;&nbsp;
              防水槽：<input type="text" class="w50" id="fsc" name="fsc" value="${dispatchData.fsc}">
            </td>
          </tr>
          <tr>
            <td class="center">穿 梁</td>
            <td>
              <input type="text" style="width: 350px;" id="cl" name="cl" value="${dispatchData.gcl} [${dispatchData.gclbz}]"><br>
              前边梁：<input type="text" class="w50 sdsr" id="qbl" name="qbl" value="40*60">
            </td>
          </tr>
          <tr>
            <td class="center">厢 底</td>
            <td>
              底板规格：<input type="text" class="w100" id="xd" name="xd" value="${dispatchData.cxdb}${dispatchData.cxdbbz}">&nbsp;&nbsp;
              水包空：<input type="text" class="w50 fdc" id="sbk" name="sbk" value="${dispatchData.sbk}">
              <c:if test="${fn:contains(dispatchData.gcys, '侧翻')}">
                <br>上挖机
                翻转方向：<input type="text" class="w50" id="fzfx" name="fzfx" value="${dispatchData.fzfxName}">
                油顶规格：<input type="text" class="w160" id="yggg" name="yggg" value="${dispatchData.yggg}">
              </c:if>
            </td>
          </tr>
          <tr>
            <td class="center">牵引销/板</td>
            <td>
              Φ：<input type="text" style="width: 176px" id="qyx" name="qyx" class="fdc" value="${dispatchData.qyx}">&nbsp;&nbsp;&nbsp;
              牵引板：<input type="text" class="w50 sdsr fdc" id="qyb" name="qyb" value="高强6.0">
            </td>
          </tr>
          <tr>
            <td class="center">轴 距</td>
            <td>
              前悬：<input type="text" class="w50 sdsr fdc" id="qx" name="qx" value="${dispatchData.qx}">
              轴距：<input type="text" class="w50 fdc" id="zj" name="zj" value="${dispatchData.zj}">
              后悬：<input type="text" class="w50 fdc" id="hx" name="hx" value="${dispatchData.hx}">
            </td>
          </tr>
          <tr>
            <td class="center">悬 挂</td>
            <td>
              高度：<input type="text" class="w40 sdsr fdc" id="xggd" name="xggd">
              宽度：<input type="text" class="w40 sdsr fdc" id="xgkd" name="xgkd">
              <%--new--%>
              <c:if test="${not empty dispatchData.hyz}">
                黄油嘴：<input type="text" class="w40 fdc" id="hyz" name="hyz" value="${dispatchData.hyz}<c:if test='${empty dispatchData.hyz}'>无</c:if>">
              </c:if>
              中心距：<input type="text" class="w40 fdc" id="zxj" name="zxj" value="${dispatchData.zxj}">

            </td>
          </tr>
          <tr>
            <td class="d-line center" style="border-top: medium double black">主机参数</td>
            <td class="d-line" style="border-top: medium double black">
              前置距：<input type="text" class="w50 fdc" id="qzj" name="qzj" value="${dispatchData.qzj}">
              后直距：<input type="text" class="w50 fdc" id="hzj" name="hzj" value="${dispatchData.hzj}">
              离地高：<input type="text" class="w50 fdc" id="ldg" name="ldg" value="${dispatchData.ldgd}">
            </td>
          </tr>

          <c:choose>
            <c:when test="${fn:contains(dispatchData.gcys, '低平板')}">
              <c:set var="isDpb" value="1"/>
              <tr>
                <td class="d-line center" style="border-top: medium double black" rowspan="5">低<br>平<br>板<br>配<br>置</td>
                <td class="d-line center" style="border-top: medium double black">前平台宽</td>
                <td class="d-line" style="border-top: medium double black"><input type="text" name="qptk" class="w360" id="fsc2" value="${dispatchData.pb_qptk}"></td>
              </tr>

              <tr>
                <td class=" center">前挡样式</td>
                <td><input type="text" class="w360" id="qdys" name="qdys" value="${dispatchData.pb_qdys}"></td>
              </tr>
              <tr>
                <td class=" center">双销设计</td>
                <td><input type="text" class="w360" id="sxsj" name="sxsj" value="${dispatchData.pb_sxsj}"></td>
              </tr>
              <tr>
                <td class=" center">上挖机</td>
                <td><input type="text" class="w360" id="swj" name="swj" value="${dispatchData.pb_swj}"></td>
              </tr>
              <tr>
                <td class=" center">板簧安装</td>
                <td><input type="text" class="w360" id="bhaz" name="bhaz" value="${dispatchData.bhaz}"></td>
              </tr>
            </c:when>
            <c:otherwise>
              <tr>
                <td class="d-line center" style="border-top: medium double black" rowspan="9">厢<br>板<br>制<br>作</td>
                <td class="d-line center" style="border-top: medium double black">防水槽</td>
                <td class="d-line" style="border-top: medium double black"><input type="text" class="w360" id="fsc2" value="${dispatchData.fsc}"></td>
              </tr>
              <tr>
                <td class=" center">开门形式</td>
                <td><input type="text" class="w360" id="kmxs" name="kmxs" value="${dispatchData.clbys}"></td>
              </tr>
              <tr>
                <td class=" center">厢  板</td>
                  <%--门芯板样式--%>
                <c:if test="${not empty dispatchData.mxb}"><c:set var="mxb" value="门芯板：${dispatchData.mxb}"></c:set></c:if>
                <td><input type="text" class="w360" id="xb" name="xb" value="${dispatchData.clbys}   ${mxb}"></td>
              </tr>
              <tr>
                <td class=" center">厢板边框</td>
                <td><input type="text" class="w400" id="xbbk" name="xbbk" value="${dispatchData.fg}"></td>
              </tr>
              <tr>
                <td class=" center">厢板尺寸</td>
                <td><input type="text" class="w400 sdsr" id="xbcc" name="xbcc" placeholder="文字不要超出右边框"></td>
              </tr>
              <tr>
                <td class=" center">花&nbsp;&nbsp;栏</td>
                <td>
                    <%--花栏边框：<input type="text" class="w360 sdsr" id="hl" name="hl" value="40*40方">--%>
                  <c:set var="bk" value="40*40方"/>
                  <c:if test="${not empty dispatchData.hlbk}"><c:set var="bk" value="边框：${dispatchData.hlbk}；"/></c:if>
                  <c:if test="${not empty dispatchData.mcgd}"><c:set var="mcgd" value="高度：${dispatchData.mcgd}；"/></c:if>
                  <c:if test="${not empty dispatchData.hlscys}"><c:set var="scys" value="竖称：${dispatchData.hlscys}；"/></c:if>
                  <c:if test="${not empty dispatchData.hlscsl}"><c:set var="scs" value="竖称数：${dispatchData.hlscsl}；"/></c:if>
                  <c:if test="${fn:trim(dispatchData.xgj) eq '是'}"><c:set var="xgj" value="篷布丝；"/></c:if>
                    <%--<input type="text" class="w400 sdsr" id="hl" name="hl" value="${bk} ${mcgd} ${scys} ${scs} ${xgj}">--%>
                  <textarea id="hl" name="hl" class="w400" >${bk}  ${mcgd}  ${scys}  ${scs}  ${xgj}</textarea>
                </td>
              </tr>
              <tr>
                <td class=" center">合&nbsp;&nbsp;页</td>
                <td>
                  厢板：<input type="text" class="w160" id="xbhy" name="xbhy" value="${dispatchData.clbhy}">
                  花栏：<input type="text" class="sdsr" style="width: 140px" id="hlhy" name="hlhy">
                </td>
              </tr>
              <tr>
                <td class="center">篷杆孔</td>
                <td>
                    <%--棚杆顺编--%>
                  <c:if test="${dispatchData.pgsb eq '是'}"><c:set var="pgsb" value=" 顺编"/></c:if>
                  篷杆数：<input type="text" class="w50" id="pgs" name="pgs" value="${dispatchData.pgsl}${pgsb}">
                  每侧开孔：
                  <input type="text" class="w160" id="pgk" name="pgk" value="${dispatchData.pgksl}">
                    <%--<textarea class="w160" id="pgk" name="pgk">${dispatchData.pgksl}  ${pgsb}</textarea>--%>
                    <%--<c:if test="${dispatchData.pgsb eq '是'}">顺编</c:if>--%>
                </td>
              </tr>
              <tr>
                <td class=" center">后&nbsp;&nbsp;门</td>
                <td>
                  <c:if test="${not empty dispatchData.hmys}"><c:set var="hmys" value="样式：${dispatchData.hmys}；"/></c:if>
                  <c:if test="${not empty dispatchData.hmscsl}"><c:set var="scs" value="竖称数：${dispatchData.hmscsl}；"/></c:if>
                  <c:if test="${not empty dispatchData.hyys}"><c:set var="hyys" value="合页：${dispatchData.hyys}；"/></c:if>
                  <c:if test="${not empty dispatchData.hysl}"><c:set var="hysl" value="合页数：${dispatchData.hysl}；"/></c:if>
                  <textarea type="text" class="w400" id="hm" name="hm">${hmys}  ${scs}  ${hyys}  ${hysl}</textarea>
                </td>
              </tr>
            </c:otherwise>
          </c:choose>






          <tr>
            <td class="d-line center" style="border-top: medium double black" rowspan="6">厢<br>板<br>装<br>配</td>
            <td class="d-line center" style="border-top: medium double black">车辆尺寸</td>
            <td class="d-line" style="border-top: medium double black">
              长：<input type="text" class="w50" id="clc" name="clc">
              宽：<input type="text" style="width: 170px" id="clk" name="clk">
              高：<input type="text" style="width: 40px" id="clg" name="clg">
            </td>
          </tr>
          <tr>
            <td class="center">立柱/拉撑</td>
            <td>
              宽：<input type="text" class="w160 sdsr" id="lzk" name="lzk" value="180">
              <c:set var="lhd" value="2.5"/>
              <c:if test="${not empty dispatchData.lhd}"><c:set var="lhd" value="${dispatchData.lhd}"/></c:if>
              厚：<input type="text" class="w160 sdsr" id="lzh" name="lzh" value="${lhd}">

              <c:if test="${not empty dispatchData.lwz}"><c:set var="lwz" value="台阶：${dispatchData.lwz}； "/></c:if>
              <c:if test="${not empty dispatchData.llx}"><c:set var="llx" value="类型：${dispatchData.llx}； "/></c:if>
              <c:if test="${not empty dispatchData.lck}"><c:set var="lck" value="插库：${dispatchData.lck}；"/></c:if>
              <input type="text" class="w360"  id="lzbz" name="lzbz" value="${lwz}${llx}${lck}" placeholder="立柱备注">
            </td>
          </tr>
          <tr>
            <td class="center">紧绳器</td>
            <td>
              <input type="text" class="w360" id="jsq" name="jsq" value="${dispatchData.jsq}">
            </td>
          </tr>
          <tr>
            <td class="center">帽&nbsp;&nbsp;罩</td>
            <td>
              <input type="text" class="w360" id="mz" name="mz" value="${dispatchData.mz}">
            </td>
          </tr>
          <tr>
            <td class="center">篷布筐/爬梯</td>
            <td>
              爬梯：<input type="text" class="w50" id="pt" name="pt" value="${dispatchData.pt}">
              小筐：<input type="text" class="w100" id="xk" name="xk" value="${dispatchData.xk}">
            </td>
          </tr>
          <tr>
            <td class="center">龙门架</td>
            <td>
              <%--<input type="text" class="w360 sdsr" id="lmj" name="lmj" value="两层40*60">--%>
              <input type="text" class="w360 sdsr" id="lmj" name="lmj" value="${dispatchData.lmjName}">
            </td>
          </tr>

          <tr>
            <td class="d-line center" style="border-top: medium double black" rowspan="3">附件<br>安装</td>
            <td class="d-line center" style="border-top: medium double black">工具箱</td>
            <td class="d-line" style="border-top: medium double black">
              左：<input type="text" class="w360" id="gjxz" name="gjxz" value="${dispatchData.gjxz}"><br>
              右：<input type="text" class="w360" id="gjxy" name="gjxy" value="${dispatchData.gjxy}">
            </td>
          </tr>
          <tr>
            <td class="center">后尾</td>
            <td>
              <%--判断推车器规格--%>
              <c:set var="tcqys" value="${dispatchData.tcqys}" />
              <c:if test="${empty dispatchData.tcqys}"><c:set var="tcqys" value="厂标" /></c:if>
              推车器：<input type="text" class="w50 fdc" id="tcq" name="tcq" value="${tcqys}">
              <c:if test="${not empty dispatchData.wdys}"><c:set var="wdys" value="尾灯：${dispatchData.wdys}；"/></c:if>
              <c:if test="${not empty dispatchData.pzbys}"><c:set var="pzb" value="牌照板：${dispatchData.pzbys}；"/></c:if>
              <c:if test="${empty wdys and empty pzb}"><c:set var="hwbz" value="。" /></c:if>
              <input type="text" class="w360" id="hw" name="hw" value="${wdys}${pzb}${hwbz}">
            </td>
          </tr>
          <tr>
            <td class="center">其它</td>
            <td>
            备胎架：<input type="text" class="w50 fdc" id="btj" name="btj" value="${dispatchData.btzj}">
            防护网：<input type="text" class="w50 sdsr" id="fhw" name="fhw" value="标准">
            </td>
          </tr>

          <tr>
            <td class="d-line center" style="border-top: medium double black">喷漆</td>
            <td class="d-line center" style="border-top: medium double black">颜&nbsp;&nbsp;色</td>
            <td class="d-line" style="border-top: medium double black">
              车厢：<input type="text" class="w50" id="cxys" name="cxys" value="${dispatchData.cxys}">
              车架：<input type="text" class="w50" id="cjys" name="cjys" value="${dispatchData.dlys}">
            </td>
          </tr>

          <tr id="xpj">
            <td class="center">装配</td>
            <td colspan="2" style="padding-top: 5px;padding-bottom: 5px">
              <%--车轴：<input type="text" class="w360" id="cz" name="cz" value="${dispatchData.cz}">
              <br>
              ABS：<input type="text" class="w50" id="abs" name="abs" value="${dispatchData.abs}">
&lt;%&ndash;              <c:set var="bhxz"/>&ndash;%&gt;
              <c:if test="${dispatchData.bhxz eq 0}"><c:set var="bhxz" value="(自备)"/></c:if>
              板簧：<input type="text" style="width: 280px" id="bh" name="bh" value="${dispatchData.bh}${bhxz}">
              气室：<input type="text" class="w50 sdsr" id="qs" name="qs" value="4双2单">
              <br>
              轮圈：<input type="text" class="w250" id="lq" name="lq" value="${dispatchData.gq}<c:if test="${not empty dispatchData.gqsl}">（${dispatchData.gqsl}个）</c:if>">
              轮胎：<input type="text" class="w360" id="ltxh" name="ltxh" value="${dispatchData.ltxh}<c:if test="${not empty dispatchData.ltsl}">（${dispatchData.ltsl}个）</c:if>">--%>

              <div style="display: inline-block;width:68%">车轴：<input type="text" style="width: 280px" id="cz" name="cz" value="${dispatchData.cz}"></div>
              <div style="display: inline-block;width:30%">气室：<input type="text" class="w50 sdsr" id="qs" name="qs" value="4双2单"></div>
              <c:if test="${dispatchData.bhxz eq 0}"><c:set var="bhxz" value="(自备)"/></c:if>
              <div style="display: inline-block;width:45%">板簧：<input type="text" class="w160"  id="bh" name="bh" value="${dispatchData.bh}${bhxz}"></div>
              <div style="display: inline-block;width:53%">
                ABS：<input type="text" class="w50" id="abs" name="abs" value="${dispatchData.abs}">
                <%--new--%>
                支腿：<input type="text" class="w100" id="qzt" name="qzt" value="${dispatchData.qzt}">
              </div>
              <div style="display: inline-block;width:45%">轮圈：<input type="text" class="w160" id="lq" name="lq" value="${dispatchData.gq}<c:if test="${not empty dispatchData.gqsl}">（${dispatchData.gqsl}个）</c:if>"></div>
              <div style="display: inline-block;width:53%">轮胎：<input type="text" style="width: 200px" id="ltxh" name="ltxh" value="${dispatchData.ltxh}<c:if test="${not empty dispatchData.ltsl}">（${dispatchData.ltsl}个）</c:if>"></div>
            </td>
          </tr>
        </tbody>
      </table>

      <%--<table style="width: 100%;border: 1px black;border-collapse: collapse">
        <tr>
          <td style="width: 25%;padding-left: 3px">制单：<input type="text" id="zdr" name="zdr" value="${gate.name}" readonly></td>
          <td style="width: 25%">审核：</td>
          <td style="width: 25%">复核：</td>
          <td style="width: 25%">单据日期：<input type="text" id="createDate" name="createDate" value="${currentDate}" readonly></td>
        </tr>
      </table>--%>

      <div style="width: 100%;padding: 10px 0;text-align:center">
        <input type="button" class="oa-button " style="text-align: center" id="commit" name="commit" value="生成派工单">
      </div>
    </div>
  </div>
  </div>

    <%--低平板标识--%>
    <input type="hidden" id="isDpb" value="${isDpb}">

  </form>
</body>
</html>