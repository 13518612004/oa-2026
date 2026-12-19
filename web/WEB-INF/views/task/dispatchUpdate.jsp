<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/contains" %>--%>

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
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>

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
      if (${fn:contains(dispatchData.cx, '单车')}) {
        $('#xpj').remove();
        $('#remark').css("height", '850px');
        $('#remark').parent().css("margin-top", '0px');
        // 非单车项目显示点
        $('.fdc').val('无');
      }
      <%--if ('${dispatchData.trans}' == '1') {--%>
        <%--$('#ggxh').val('以旧换新');--%>
      <%--}--%>



      // 变更派工单
      $('input[name=commit]').click(function() {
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

        <%-- 修改派工单状态2:审批暂存 3：通过 --%>
        $('#status').val($(this).attr('status'));
        // alert("审批状态："+$(this).attr('status'));

        if (count > 0) {
          alert('请完善一下配置数据！')
        } else {
         if (window.opener != null && !window.opener.closed) {
            window.opener.BBBB();//调用主页面的函数
          }

          $.ajax({
            type: 'POST',
            url: 'createDispatchSp',
            contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            // dataType: 'json',
            traditional: true, //传统的方式来序列化数据
            data: JSON.stringify($('#dispatchForm').parseForm()),
            success: function (result) {
              if (result.status) {
                // parentWindow.document.getElementById("query").click(); //= "xxxx";// 给父级画面的元素赋值
                // window.open("", parentWindow.name).focus();// 返回父级画面

                if ($('#status').val() == 2) {
                  alert('暂存成功！');
                }
                else {
                  window.close(); // 关闭当前画面
                }
              }
              else {
                alert(result.msg);
              }
            }
          });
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
    <div style="font-size: 24px;text-align: center;font-weight: bold;padding: 8px;">生产派工单
    </div>
    <c:if test="${dispatchData.status eq 1}">
      <div style="color: red;text-align: center">派工单审核(^_−)☆</div>
    </c:if>
    <c:if test="${dispatchData.conLstatus eq 0}">
      <div style="color: red;text-align: center">合同变更审核中，暂不能生成派工单！！！</div>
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
        <input type="hidden" id="conId" name="conId" value="${dispatchData.conId}">

        <table>
          <tr>
            <td>合同号：<input type="text" id="conVer" name="conVer" readonly value='${dispatchData.conVer}'</td>
            <td>区域标准：<input type="text" class="w100" id="qybz" name="qybz" value="${dispatchData.qybz}"></td>
          </tr>
          <tr>
            <td>牵引车：<input type="text" style="width: 400px" id="qyc" name="qyc" value="${dispatchData.qyc}"></td>
            <td>活式运输：<input type="text" class="w50" id="hsys" name="hsys" value="${dispatchData.hsys}"></td>
          </tr>
          <tr>
            <td>车类型：<input type="text" style="width: 300px" id="cx" name="cx" value="${dispatchData.cx}"></td>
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
              前 高：<input type="text" class="w50 sdsr fdc" id="lbqg" name="lbqg" value="${dispatchData.lbqg}">
              后 高：<input type="text" class="w50 sdsr fdc" id="lbhg" name="lbhg" value="${dispatchData.lbhg}">
              厚度：<input type="text" class="w50 fdc" id="lbhd" name="lbhd"  value="${dispatchData.lbhd}">
            </td>
            <td rowspan="30" style="border-top: medium double black">
              <div style="width: 100%;max-width: 240px;height: 950px;margin-top: -0px">
                <textarea id="remark" name="remark" rows="30" cols="20" style="margin-top:1px;width: 100%;height:930px;border: 0px;padding-top: 0">${dispatchData.remark}</textarea>
              </div>
            </td>
          </tr>
          <tr>
            <td style="text-align: center">翼板</td>
            <td>
              上/宽：<input type="text" class="w50 fdc" id="ybsk" name="ybsk" value="${dispatchData.ybsk}">
              下/宽：<input type="text" class="w50 fdc" id="ybxk" name="ybxk" value="${dispatchData.ybxk}">
              台阶：<input type="text" class="w50 sdsr fdc" id="tjg" name="tjg" value="${dispatchData.tjg}">
            </td>
          </tr>
          <tr>
            <td rowspan="8" class="center" style="border-top: medium double black">底<br>盘</td>
            <td class="center" style="border-top: medium double black">架 子</td>
            <td style="border-top: medium double black">
              长：<input type="text" class="w50 sdsr" id="jzc" name="jzc" value="${dispatchData.jzc}">
              前/后宽：<input type="text" class="w200" id="jzk" name="jzk" value="${dispatchData.jzk}">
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
              <input type="text" style="width: 350px;" id="cl" name="cl" value="${dispatchData.cl}"><br>
              前边梁：<input type="text" class="w50 sdsr" id="qbl" name="qbl" value="${dispatchData.qbl}">
            </td>
          </tr>
          <tr>
            <td class="center">厢 底</td>
            <td>
              底板规格：<input type="text" class="w100" id="xd" name="xd" value="${dispatchData.xd}">&nbsp;&nbsp;
              水包空：<input type="text" class="w50 fdc" id="sbk" name="sbk" value="${dispatchData.sbk}">
              <c:if test="${fn:contains(dispatchData.cx, '侧翻')}">
                <br>上挖机
                翻转方向：<input type="text" class="w50" id="fzfx" name="fzfx" value="${dispatchData.fzfx}">
                油顶规格：<input type="text" class="w160" id="yggg" name="yggg" value="${dispatchData.yggg}">
              </c:if>
            </td>
          </tr>
          <tr>
            <td class="center">牵引销/板</td>
            <td>
              Φ：<input type="text" style="width: 176px" id="qyx" name="qyx" class="fdc" value="${dispatchData.qyx}">&nbsp;&nbsp;&nbsp;
              牵引板：<input type="text" class="w50 sdsr fdc" id="qyb" name="qyb" value="${dispatchData.qyb}">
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
              高度：<input type="text" class="w40 sdsr fdc" id="xggd" name="xggd" value="${dispatchData.xggd}">
              宽度：<input type="text" class="w40 sdsr fdc" id="xgkd" name="xgkd" value="${dispatchData.xgkd}">
              <%--new--%>
              <c:if test="${not empty dispatchData.hyz}">
                黄油嘴：<input type="text" class="w40 fdc" id="hyz" name="hyz" value="${dispatchData.hyz}">
              </c:if>
              中心距：<input type="text" class="w40 fdc" id="zxj" name="zxj" value="${dispatchData.zxj}">

            </td>
          </tr>
          <tr>
            <td class="d-line center" style="border-top: medium double black">主机参数</td>
            <td class="d-line" style="border-top: medium double black">
              前置距：<input type="text" class="w50 fdc" id="qzj" name="qzj" value="${dispatchData.qzj}">
              后直距：<input type="text" class="w50 fdc" id="hzj" name="hzj" value="${dispatchData.hzj}">
              离地高：<input type="text" class="w50 fdc" id="ldg" name="ldg" value="${dispatchData.ldg}">
            </td>
          </tr>

          <c:choose>
            <c:when test="${fn:contains(dispatchData.cx, '低平板')}">
              <c:set var="isDpb" value="1"/>
              <tr>
                <td class="d-line center" style="border-top: medium double black" rowspan="5">低<br>平<br>板<br>配<br>置</td>
                <td class="d-line center" style="border-top: medium double black">前平台宽</td>
                <td class="d-line" style="border-top: medium double black"><input type="text" name="qptk" class="w360" value="${dispatchData.qptk}"></td>
              </tr>

              <tr>
                <td class=" center">前挡样式</td>
                <td><input type="text" class="w360" id="qdys" name="qdys" value="${dispatchData.qdys}"></td>
              </tr>
              <tr>
                <td class=" center">双销设计</td>
                <td><input type="text" class="w360" id="sxsj" name="sxsj" value="${dispatchData.sxsj}"></td>
              </tr>
              <tr>
                <td class=" center">上挖机</td>
                <td><input type="text" class="w360" id="swj" name="swj" value="${dispatchData.swj}"></td>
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
                <td class="d-line" style="border-top: medium double black"><input type="text" class="w360" name="fsc2" value="${dispatchData.fsc}"></td>
              </tr>
              <tr>
                <td class=" center">开门形式</td>
                <td><input type="text" class="w360" id="kmxs" name="kmxs" value="${dispatchData.kmxs}"></td>
              </tr>
              <tr>
                <td class=" center">厢  板</td>
                <td><input type="text" class="w360" id="xb" name="xb" value="${dispatchData.xb}"></td>
              </tr>
              <tr>
                <td class=" center">厢板边框</td>
                <td><input type="text" class="w400" id="xbbk" name="xbbk" value="${dispatchData.xbbk}"></td>
              </tr>
              <tr>
                <td class=" center">厢板尺寸</td>
                <td><input type="text" class="w400 sdsr" id="xbcc" name="xbcc" placeholder="文字不要超出右边框" value="${dispatchData.xbcc}"></td>
              </tr>
              <tr>
                <td class=" center">花&nbsp;&nbsp;栏</td>
                <td>
                  <textarea id="hl" name="hl" class="w400" >${dispatchData.hl}</textarea>
                </td>
              </tr>
              <tr>
                <td class=" center">合&nbsp;&nbsp;页</td>
                <td>
                  厢板：<input type="text" class="w160" id="xbhy" name="xbhy" value="${dispatchData.xbhy}">
                  花栏：<input type="text" class="sdsr" style="width: 140px" id="hlhy" name="hlhy" value="${dispatchData.hlhy}">
                </td>
              </tr>
              <tr>
                <td class="center">篷杆孔</td>
                <td>
                    <%--棚杆顺编--%>
                  篷杆数：<input type="text" class="w50" id="pgs" name="pgs" value="${dispatchData.pgs}">
                  每侧开孔：
                  <input type="text" class="w160" id="pgk" name="pgk" value="${dispatchData.pgk}">
                </td>
              </tr>
              <tr>
                <td class=" center">后&nbsp;&nbsp;门</td>
                <td>
                  <textarea type="text" class="w400" id="hm" name="hm">${dispatchData.hm}</textarea>
                </td>
              </tr>
            </c:otherwise>
          </c:choose>

          <tr>
            <td class="d-line center" style="border-top: medium double black" rowspan="6">厢<br>板<br>装<br>配</td>
            <td class="d-line center" style="border-top: medium double black">车辆尺寸</td>
            <td class="d-line" style="border-top: medium double black">
              长：<input type="text" class="w50" id="clc" name="clc" value="${dispatchData.clc}">
              宽：<input type="text" style="width: 170px" id="clk" name="clk" value="${dispatchData.clk}">
              高：<input type="text" style="width: 40px" id="clg" name="clg" value="${dispatchData.clg}">
            </td>
          </tr>
          <tr>
            <td class="center">立柱/拉撑</td>
            <td>
              宽：<input type="text" class="w160 sdsr" id="lzk" name="lzk" value="${dispatchData.lzk}">
              厚：<input type="text" class="w160 sdsr" id="lzh" name="lzh" value="${dispatchData.lzh}">
              <input type="text" class="w360"  id="lzbz" name="lzbz" value="${dispatchData.lzbz}" placeholder="立柱备注">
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
              <input type="text" class="w360 sdsr" id="lmj" name="lmj" value="${dispatchData.lmj}">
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
              推车器：<input type="text" class="w50 fdc" id="tcq" name="tcq" value="${dispatchData.tcq}">
              <input type="text" class="w360" id="hw" name="hw" value="${dispatchData.hw}">
            </td>
          </tr>
          <tr>
            <td class="center">其它</td>
            <td>
            备胎架：<input type="text" class="w50 fdc" id="btj" name="btj" value="${dispatchData.btj}">
            防护网：<input type="text" class="w50 sdsr" id="fhw" name="fhw" value="${dispatchData.fhw}">
            </td>
          </tr>

          <tr>
            <td class="d-line center" style="border-top: medium double black">喷漆</td>
            <td class="d-line center" style="border-top: medium double black">颜&nbsp;&nbsp;色</td>
            <td class="d-line" style="border-top: medium double black">
              车厢：<input type="text" class="w50" id="cxys" name="cxys" value="${dispatchData.cxys}">
              车架：<input type="text" class="w50" id="cjys" name="cjys" value="${dispatchData.cjys}">
            </td>
          </tr>

          <tr id="xpj">
            <td class="center">装配</td>
            <td colspan="2" style="padding-top: 5px;padding-bottom: 5px">

              <div style="display: inline-block;width:68%">车轴：<input type="text" style="width: 280px" id="cz" name="cz" value="${dispatchData.cz}"></div>
              <div style="display: inline-block;width:30%">气室：<input type="text" class="w50 sdsr" id="qs" name="qs" value="${dispatchData.qs}"></div>
              <div style="display: inline-block;width:45%">板簧：<input type="text" class="w160"  id="bh" name="bh" value="${dispatchData.bh}"></div>
              <div style="display: inline-block;width:53%">
                ABS：<input type="text" class="w50" id="abs" name="abs" value="${dispatchData.abs}">
                <%--new--%>
                支腿：<input type="text" class="w100" id="qzt" name="qzt" value="${dispatchData.qzt}">
              </div>
              <div style="display: inline-block;width:45%">轮圈：<input type="text" class="w160" id="lq" name="lq" value="${dispatchData.lq}"></div>
              <div style="display: inline-block;width:53%">轮胎：<input type="text" style="width: 200px" id="ltxh" name="ltxh" value="${dispatchData.ltxh}"></div>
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


      <%--<c:if test="${!empty requestScope.spList}">
        <table style="width: 100%;border: 1px black;border-collapse: collapse;margin-top: 15px;padding-bottom: 20px">
          <tr style="border: 1px black solid;">
            <td colspan="5" style="font-size: 20px;text-align: center;padding: 10px">派工单审批记录</td>
          </tr>
          <tr style="border: 1px black solid;">
            <td style="width: 10%;text-align: center">序号</td>
            <td style="width: 20%;text-align: center">审批时间</td>
            <td style="width: 15%;text-align: center">审批人</td>
            <td style="width: 15%;text-align: center">审批结果</td>
            <td style="width: 39%;text-align: center">审批意见</td>
          </tr>
          <c:forEach var="sp" items="${requestScope.spList}" varStatus="status">
            <tr style="border: 1px black solid;">
              <td style="width: 10%;text-align: center">${status.index+1}</td>
              <td style="width: 20%;text-align: center"><fmt:formatDate value="${sp.spDate}" pattern="yyyy-MM-dd HH:mm"/> </td>
              <td style="width: 15%;text-align: center">${sp.spName}</td>
              <td style="width: 15%;text-align: center">
                <c:choose>
                  <c:when test="${sp.result eq 1}">通过</c:when>
                  <c:when test="${sp.result eq 2}">否决</c:when>
                </c:choose>
              </td>
              <td style="width: 39%;text-align: center">${sp.remark}</td>
            </tr>
          </c:forEach>
        </table>
      </c:if>--%>


      <div style="width: 100%;padding: 10px 0;text-align:center;margin-top: 15px">
        <input type="button" class="oa-button " style="text-align: center" id="commit_zc" name="commit" status="2" value="暂存">
        <%--变更中的合同不显示提交按钮--%>
        <c:if test="${dispatchData.conLstatus ne 0}">
          <input type="button" class="oa-button " style="text-align: center" id="commit" name="commit" status="3" value="提交">
        </c:if>
      </div>

    </div>
  </div>
  </div>

    <%--低平板标识--%>
    <input type="hidden" id="isDpb" value="${isDpb}">
    <%--派工单id--%>
    <input type="hidden" name="id" value="${dispatchData.id}">
    <%--审批状态--%>
    <input type="hidden" id="status" name="status" value="${dispatchData.status}">
    <input type="hidden" id="conLstatus" name="conLstatus" value="${dispatchData.conLstatus}">



  </form>
</body>
</html>