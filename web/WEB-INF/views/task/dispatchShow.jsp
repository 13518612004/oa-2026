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
      // // 计算底盘工序车长和车宽
      // var ggxxStr = ($("#hidGgxx").val()).split('*');
      // if (ggxxStr.length > 1) {
      //   $("#jzc").val(Number(ggxxStr[0])-20);
      //   $("#jzk").val(Number(ggxxStr[1])-10);
      // }
      // // 计算厢板装配车长
      // $("#clc").val(Number($("#jzc").val()) + 10);
      // // 计算厢板装配车宽
      // $("#clk").val($("#jzk").val());
      // // 计算厢板装配车高
      // $("#clg").val(ggxxStr[2]);

      // 计算前悬长
      // if ($("#zjc").val() != '无' && $("#hxc").val() != '无') {
      //   $("#qxc").val(Number(ggxxStr[0]) - Number($("#zjc").val()) - Number($("#hxc").val()) - 2640);
      // }
      // else {
      //   $("#qxc").val('(*◎ｖ◎*)');
      // }

      // 厢板
      // $("#xb").val(($("#xb").val()).split('，')[0]);

      // 保存派工单
      $('#commit').click(function() {
        // 获取选中的radio值
        var spReslt = $('input[name="result"]:checked').val();

        if (spReslt) { // 非空/非undefined即为选中

          if ($('#remark').val().trim() === '') {
            alert('请填写审批结果！');
            $('#remark').focus();
            return;
          }
        } else {
          alert('请选择审批结果！');
          return;
        }

        if (window.opener != null && !window.opener.closed) {
          window.opener.BBBB();//调用主页面的函数
        }

        $.ajax({
          type: 'POST',
          url: 'createDispatchSp',
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          // dataType: 'json',
          traditional: true, //传统的方式来序列化数据
          data: JSON.stringify($('#disSp').parseForm()),
          success: function (result) {
            if (result.status) {
              window.close(); // 关闭当前画面
            }
            else {
              alert(result.msg);
            }
          }
        });
      });
    });

    // // 打印变更
    // function printBg(id) {
    //   $("#" + id).printArea();
    // }
  </script>
</head>
<body>
  <form id="disSp">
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

    </style>
    <div style="width: 98%;height: 90%;border: 0px solid red;margin: auto">
      <div style="width: 100%;height:auto">
        <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
          <tr>
            <td style="text-align: center;font-weight: bold">合同号：</td>
            <td>${dispatch.conVer}
              <c:if test="${dispatch.batchCount > 1}"><span class="red" style="font-weight: bold;padding-left: 10px">(${dispatch.batchCount}台)</span></c:if>
            </td>
            <td style="text-align: center;font-weight: bold">生产号：</td>
            <td style="text-align: center;">${dispatch.prodNo}</td>
            <td style="text-align: center;font-weight: bold"> 活式运输：</td>
            <td style="text-align: center;">${dispatch.hsys}</td>
          </tr>
          <tr>
            <%--<td style="text-align: center;font-weight: bold">牵引车：</td>
            <td>${dispatch.qyc}</td>
            <td style="text-align: center;font-weight: bold">离地高：</td>
            <td style="text-align: center;">${dispatch.ldg}</td>
            <td style="text-align: center;font-weight: bold">活式运输：</td>
            <td style="text-align: center;">${dispatch.hsys}</td>--%>


              <td style="text-align: center;font-weight: bold">牵引车：</td>
              <td colspan="2">${dispatch.qyc}</td>

              <td style="text-align: center;font-weight: bold">区域标准：</td>
              <td colspan="2" style="text-align: center;">${dispatch.qybz}</td>
          </tr>
          <tr>
            <td style="text-align: center;font-weight: bold">车    型：</td>
            <td colspan="2">${dispatch.cx}</td>
            <td style="text-align: center;font-weight: bold">公告型号：</td>
            <td colspan="2" style="text-align: center;">${dispatch.ggxh}</td>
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
              <div style="display: inline-block;width:30%">前 高：${dispatch.lbqg}</div>
              <div style="display: inline-block;width:30%">后 高：${dispatch.lbhg}</div>
              <div style="display: inline-block;width:30%">厚度：${dispatch.lbhd}</div>
            </td>
            <td rowspan="30" style="border-top: medium double black">
              <div style="width: 100%;max-width: 240px;height: 1000px;">
<%--                <textarea id="remark" name="remark" rows="30" cols="20" style="width: 100%;height:800px;border: 0px;padding-top: 0"><c:forEach items="${dispatchData.xpbzList}" var="xpbz">${xpbz.remark}&#13;</c:forEach></textarea>--%>
                <textarea rows="30" cols="20" style="width: 100%;height:1000px;margin-top:0;border: 0px;padding-top: 0" readonly>${dispatch.remark}</textarea>
              </div>
            </td>
          </tr>
          <tr>
            <td style="text-align: center">翼板</td>
            <td>
              <div style="display: inline-block;width:30%">上/宽：${dispatch.ybsk}</div>
              <div style="display: inline-block;width:30%">下/宽：${dispatch.ybxk}</div>
              <div style="display: inline-block;width:30%">台阶：${dispatch.tjg}</div>
            </td>
          </tr>
          <tr>
            <td rowspan="8" class="center" style="border-top: medium double black">底<br>盘</td>
            <td class="center" style="border-top: medium double black">架 子</td>
            <td style="border-top: medium double black">
              <div style="display: inline-block;width:49%">长：${dispatch.jzc}</div>
              <div style="display: inline-block;width:49%">前/后宽：${dispatch.jzk}</div>
            </td>
          </tr>
          <tr>
            <td class="center">边 梁</td>
            <td>
              <div style="display: inline-block;width:49%">${dispatch.bl}</div>
              <div style="display: inline-block;width:49%">防水槽：${dispatch.fsc}</div>
            </td>
          </tr>
          <tr>
            <td class="center">穿 梁</td>
            <td>
              <div>${dispatch.cl}</div>
              <div>前边梁：${dispatch.qbl}</div>
            </td>
          </tr>
          <tr>
            <td class="center">厢 底</td>
            <td>
              <div style="display: inline-block;width:49%">底板规格：${dispatch.xd}</div>
              <div style="display: inline-block;width:49%">水包空：${dispatch.sbk}</div>
              <c:if test="${fn:contains(dispatch.cx, '侧翻')}">
                <div style="display: inline-block;width:49%">翻转方向：${dispatch.fzfx}</div>
                <div style="display: inline-block;width:49%">油顶规格：${dispatch.yggg}</div>
              </c:if>
            </td>
          </tr>
          <tr>
            <td class="center">牵引销/板</td>
            <td>
              <div style="display: inline-block;width:49%">Φ：${dispatch.qyx}</div>
              <div style="display: inline-block;width:49%">牵引板：${dispatch.qyb}</div>
            </td>
          </tr>
          <tr>
            <td class="center">轴 距</td>
            <td>
              <div style="display: inline-block;width:30%">前悬：${dispatch.qx}</div>
              <div style="display: inline-block;width:30%">轴距：${dispatch.zj}</div>
              <div style="display: inline-block;width:30%">后悬：${dispatch.hx}</div>
            </td>
          </tr>
          <tr>
            <td class="center">悬 挂</td>
            <td>
              <div style="display: inline-block;width:30%">高度：${dispatch.xggd}</div>
              <div style="display: inline-block;width:30%">宽度：${dispatch.xgkd}</div>
              <c:if test="${not empty dispatch.hyz}">
                <div style="display: inline-block;width:30%">黄油嘴：${dispatch.hyz}</div>
              </c:if>
              <div style="display: inline-block;width:30%">中心距：${dispatch.zxj}</div>
            </td>
          </tr>
          <tr>
            <td class="d-line center" style="border-top: medium double black">主机参数</td>
            <td class="d-line" style="border-top: medium double black">
              <div style="display: inline-block;width:32%">前置距：${dispatch.qzj}</div>
              <div style="display: inline-block;width:32%">后直距：${dispatch.hzj}</div>
              <div style="display: inline-block;width:32%">离地高：${dispatch.ldg}</div>
            </td>
          </tr>

          <c:choose>
            <c:when test="${fn:contains(dispatch.cx, '低平板')}">
              <tr>
                <td class="d-line center" style="border-top: medium double black" rowspan="5">低<br>平<br>板<br>配<br>置</td>
                <td class="d-line center" style="border-top: medium double black">前平台宽</td>
                <td class="d-line" style="border-top: medium double black">${dispatch.qptk}</td>
              </tr>
              <tr>
                <td class=" center">前挡样式</td>
                <td>${dispatch.qdys}</td>
              </tr>
              <tr>
                <td class=" center">双销设计</td>
                <td>${dispatch.sxsj}</td>
              </tr>
              <tr>
                <td class=" center">上挖机</td>
                <td>${dispatch.swj}</td>
              </tr>
              <tr>
                <td class=" center">板簧安装</td>
                <td>${dispatch.bhaz}</td>
              </tr>
            </c:when>
            <c:otherwise>
              <tr>
                <td class="d-line center" style="border-top: medium double black" rowspan="9">厢<br>板<br>制<br>作</td>
                <td class="d-line center" style="border-top: medium double black">防水槽</td>
                <td class="d-line" style="border-top: medium double black">${dispatch.fsc}</td>
              </tr>
              <tr>
                <td class=" center">开门形式</td>
                <td>${dispatch.kmxs}</td>
              </tr>
              <tr>
                <td class=" center">厢  板</td>
                <td>${dispatch.xb}</td>
              </tr>
              <tr>
                <td class=" center">厢板边框</td>
                <td>${dispatch.xbbk}</td>
              </tr>
              <tr>
                <td class=" center">厢板尺寸</td>
                <td>${dispatch.xbcc}</td>
              </tr>
              <tr>
                <td class=" center">花&nbsp;&nbsp;栏</td>
                <td>${dispatch.hl}</td>
              </tr>
              <tr>
                <td class=" center">合&nbsp;&nbsp;页</td>
                <td>
                  <div style="display: inline-block;width:49%">厢板：${dispatch.xbhy}</div>
                  <div style="display: inline-block;width:49%">花栏：${dispatch.hlhy}</div>
                </td>
              </tr>
              <tr>
                <td class="center">篷杆孔</td>
                <td>
                  <div style="display: inline-block;width:49%">篷杆数：${dispatch.pgs}</div>
                  <div style="display: inline-block;width:49%">每侧开孔：${dispatch.pgk}</div>
                </td>
              </tr>
              <tr>
                <td class=" center">后&nbsp;&nbsp;门</td>
                <td>${dispatch.hm}</td>
              </tr>
            </c:otherwise>
          </c:choose>

          <tr>
            <td class="d-line center" style="border-top: medium double black" rowspan="6">厢<br>板<br>装<br>配</td>
            <td class="d-line center" style="border-top: medium double black">车辆尺寸</td>
            <td class="d-line" style="border-top: medium double black">
              <div style="display: inline-block;width:30%">长：${dispatch.clc}</div>
              <div style="display: inline-block;width:30%">宽：${dispatch.clk}</div>
              <div style="display: inline-block;width:30%">高：${dispatch.clg}</div>
            </td>
          </tr>
          <tr>
            <td class="center">立柱/拉撑</td>
            <td>
              <div style="display: inline-block;width:49%">宽：${dispatch.lzk}</div>
              <div style="display: inline-block;width:49%">厚：${dispatch.lzh}</div>
              <div>${dispatch.lzbz}</div>
            </td>
          </tr>
          <tr>
            <td class="center">紧绳器</td>
            <td>${dispatch.jsq}
            </td>
          </tr>
          <tr>
            <td class="center">帽&nbsp;&nbsp;罩</td>
            <td>${dispatch.mz}
            </td>
          </tr>
          <tr>
            <td class="center">篷布框/爬梯</td>
            <td>
              <div style="display: inline-block;width:49%">爬梯：${dispatch.pt}</div>
              <div style="display: inline-block;width:49%">小框：${dispatch.xk}</div>
            </td>
          </tr>
          <tr>
            <td class="center">龙门架</td>
            <td>${dispatch.lmj}</td>
          </tr>

          <tr>
            <td class="d-line center" style="border-top: medium double black" rowspan="3">附件<br>安装</td>
            <td class="d-line center" style="border-top: medium double black">工具箱</td>
            <td class="d-line" style="border-top: medium double black">
              <div>左：${dispatch.gjxz}</div>
              <div>右：${dispatch.gjxy}</div>
            </td>
          </tr>
          <tr>
            <td class="center">后尾</td>
            <td>
              <%--<div style="display: inline-block;width:30%">推车器：${dispatch.tcq}</div>--%>
              <%--<div style="display: inline-block;width:68%">${dispatch.hw}</div>--%>
                推车器：${dispatch.tcq}；${dispatch.hw}
            </td>
          </tr>
          <tr>
            <td class="center">其它</td>
            <td>
              <div style="display: inline-block;width:50%">备胎架：${dispatch.btj}</div>
              <div style="display: inline-block;width:30%">防护网：${dispatch.fhw}</div>
            </td>
          </tr>

          <tr>
            <td class="d-line center" style="border-top: medium double black">喷漆</td>
            <td class="d-line center" style="border-top: medium double black">颜&nbsp;&nbsp;色</td>
            <td class="d-line" colspan="1" style="border-top: medium double black">
              <div style="display: inline-block;width:37%">车厢：${dispatch.cxys}</div>
              <div style="display: inline-block;width:49%">车架：${dispatch.cjys}</div>
            </td>
          </tr>

          <c:if test="${not fn:contains(dispatch.cx, '单车')}">
          <tr>
            <td class="center">装配</td>
            <td colspan="2" style="padding-top: 5px;padding-bottom: 5px">
              <div style="display: inline-block;width:67%">车轴：${dispatch.cz}</div>
              <div style="display: inline-block;width:30%">气室：${dispatch.qs}</div>

              <div style="display: inline-block;width:40%">板簧：${dispatch.bh}</div>
              <div style="display: inline-block;width:45%">ABS：${dispatch.abs}；&nbsp;&nbsp;支腿：${dispatch.qzt}</div>
              <%--<div style="display: inline-block;width:35%">ABS：${dispatch.abs}</div>--%>
              <%--<div style="display: inline-block;width:20%">支腿：${dispatch.qzt}</div>--%>

              <div style="display: inline-block;width:50%">轮圈：${dispatch.lq}</div>
              <div style="display: inline-block;width:49%">轮胎：${dispatch.ltxh}</div>
            </td>
          </tr>
          </c:if>
        </tbody>
      </table>

      <c:if test="${dispatch.batchCount > 1}">
        <table style="width: 100%;border: 1px black;border-collapse: collapse;margin-left: 3px" class="table">
          <tr>
            <td style="font-weight: bold">该派工单包含的合同号如下：</td>
          </tr>
          <tr>
            <td style="width: 100%">
                   <%-- 你的路径字符串，替换成后台传过来的变量即可 --%>
                  <c:set var="pathStr" value="${contractNos}"/>

                    <%-- 按 / 分割 --%>
                  <c:set var="pathArr" value="${fn:split(pathStr, '/')}"/>

                  <c:forEach items="${pathArr}" var="item" varStatus="vs">
                    <%-- 非空才拼接 / --%>
                    <c:if test="${not empty item}">
                      ${vs.index+1}:${item}&nbsp;
                      <%-- 每3个斜杠节点 换行 --%>
                      <c:if test="${vs.count % 5 == 0}">
                        <br>
                      </c:if>
                    </c:if>
                  </c:forEach>
            </td>
          </tr>
        </table>
      </c:if>

      <table style="width: 100%;border: 1px black;border-collapse: collapse">
        <tr>
          <td style="width: 33%;padding-left: 3px">制单人：${dispatch.zdUser}</td>
          <td style="width: 35%">复核人：${dispatch.fhUser}</td>
          <td style="width: 30%">复核日期：<fmt:formatDate value="${dispatch.fhDate}" pattern="yyyy-MM-dd"/></td>
        </tr>
      </table>


      <%--<c:if test="${dispatch.status eq  1}">
        <table style="width: 100%;border: 1px black;border-collapse: collapse;margin-top: 15px">
          <tr style="border: 1px solid">
            <td style="width: 25%;padding-left: 3px; height: 50px;">审批结果：
              <input type="radio" id="r1" name="result" value="1"><label for="r1">同意</label>
              <input type="radio" id="r2" name="result" value="2"><label for="r2">否决</label>
            </td>
            <td style="width: 70%;text-align: center">
              <div style="text-align: center"><spRan>审批意见：</spRan>
                <textarea id="remark" name="remark"></textarea></div>
            </td>
          </tr>
        </table>
        <div style="width: 100%;padding: 10px 0;text-align:center;margin-top: 15px">
          <input type="button" class="oa-button" style="text-align: center" id="commit" name="commit" value="提交">
        </div>
      </c:if>--%>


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
      </c:if>
      <div style="margin-top: 20px;width: 70%;color: #fff">000</div>--%>
    </div>
  </div>
  </div>
    <input type="hidden" name="disId" value="${dispatch.id}">




  </form>
</body>
</html>