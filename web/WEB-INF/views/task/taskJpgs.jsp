<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>生产登记-工时明细</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">--%>
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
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
    height: 35px;
  }

  table tr td {
    /* 		border: 1px solid #C0CCDD; */
    vertical-align: middle;
    padding: 5px;
    border: 1px solid #C0CCDD;
    border-collapse: collapse; /* 95D2FF 合并为单一的边框线 */
  }

  talbl thead {
    background-color: blue;
  }

  input::-webkit-outer-spin-button,
  input::-webkit-inner-spin-button {
    -webkit-appearance: none;
  }

  input[type="number"] {
    -moz-appearance: textfield;
    border: none;
  }
  input, textarea {
    border: 0;  // 去除未选中状态边框
    outline: none; // 去除选中状态边框
    background-color: rgba(0, 0, 0, 0);// 透明背景
  }
  input:focus, textarea:focus {
    outline: none;
  }
  .price {
    width: 45px;
    text-align: right;
  }
  .unit {
    width: 50px;
    text-align: center;
  }
  .money {
    width: 50px;
    text-align: right
  }
  .count {
    width: 50px;
    text-align: center
  }

  .worker {
    width: 90px;
    text-align: center
  }

</style>
<script type="text/javascript">
  $(function() {
    // alert(window.opener.location.href);
    // 计算工时费
    $('#tab').on('keyup', "input[name='count']", function () {
      var price = $(this).parent().prev().prev().children().val();
      $(this).parent().next().children().val(($(this).val()*price).toFixed(2));
      $(this).parent().next().next().children().val('全组人员');
      clacTotalMoney();
    });
    $('#tab').on('keyup', "input[name='price']", function () {
      var count = $(this).parent().next().next().children().val();
      $(this).parent().next().next().next().children().val(($(this).val()*count).toFixed(2));
      $(this).parent().next().next().next().next().children().val('全组人员');
      clacTotalMoney();
    });


    //bind方法绑定
    $('#add').click(function() {
      var rowNum = $('#tab').find("tr").length-1;
      $('#tab tbody').append(
          '<tr align="center"><td>'+ rowNum + '<img src="/oa/img/no.png" style="cursor: pointer;width: 10px;height:10px;margin-left: 5px"/></td>'
          + '<td align="left"><textarea type="text" name="title" class="yz" placeholder="工作内容"></textarea></td>'
          + '<td align="center"><input type="number" class="price yz" name="price" placeholder="单价"></td>'
          + '<td align="center"><input type="text" class="unit yz" name="unit" placeholder="单位"></td>'
          + '<td align="center"><input type="number" class="count yz" name="count" placeholder="数量"></td>'
          + '<td align="center"><input type="number" class="money yz" name="money" readonly></td>'
          + '<td><input type="text" class="worker yz" name="worker" placeholder="参与人员"></td>'
          + '<td><input type="number" class="count" name="hour"></td>'
          + '<td><input type="text" class="worker" name="remark"></td>'
          + '</tr>'
      );
    });

    $('#tab').on("click", "img", function () {
      $(this).parent().parent().remove();
    });

        var teamId;
    // 提交事件
    $("#commit").click(function() {

      var flag = false;
      $('.yz').each(function () {
        if ($.trim($(this).val()) == '') {
          flag = true;
          alert('请完善填写数据！');
          return false;
        }
      });

      if (flag) { return;}

      var arr = [];
      $('#tab tbody tr').each(function () {
        var tdArr = $(this).children();
        if (tdArr.eq(5).children().val() > 0) {
          var dict = {};
          dict['title'] = $.trim(tdArr.eq(1).children().val());
          dict['price'] = $.trim(tdArr.eq(2).children().val());
          dict['unit'] = $.trim(tdArr.eq(3).children().val());
          dict['count'] = $.trim(tdArr.eq(4).children().val());
          dict['money'] = $.trim(tdArr.eq(5).children().val());
          dict['worker'] = $.trim(tdArr.eq(6).children().val());
          dict['hour'] = $.trim(tdArr.eq(7).children().val());
          dict['remark'] = $.trim(tdArr.eq(8).children().val());
          arr.push(dict);
        }
      });

      // alert(JSON.stringify(arr));
      // alert(window.opener.document.getElementById("taskInfo").value);
      // alert(window.opener.document.getElementById("recordDateStr").value);

      var taskInfo = window.opener.document.getElementById("taskInfo").value;
      var taskInfos = taskInfo.split('^');
      // 9794^26^2^2
      var taskDict = {};
      taskDict['contractId'] = $.trim(taskInfos[0]);
      taskDict['payId'] = $.trim(taskInfos[1]);
      taskDict['teamId'] = $.trim(taskInfos[2]);
      taskDict['processId'] = $.trim(taskInfos[3]);
      taskDict['typeId'] = $.trim(taskInfos[4]);
      taskDict['money'] = $.trim('${param.money}');
      taskDict['recordDate'] = window.opener.document.getElementById("recordDateStr").value;
      taskDict['detail'] = arr;
      teamId = taskInfos[2];

      // alert(JSON.stringify(taskDict));
      $.ajax({
        url: 'createTaskNew',
        type: 'post',
        data: JSON.stringify(taskDict),
        dataType: 'json',
        cache: false, // 不缓存
        contentType: "application/json;charset=utf-8",
        success: function (br) {
          if (br.status) {
            alert('登记成功！');
            var teamName = window.opener.document.getElementById("teamName").innerHTML;
            window.opener.location.href = "/oa/task/getPushContractGet?teamId="+teamId+'&paramTeamName='+$.trim(teamName);
            window.close();
          }
        },
        error: function (br) {
          alert(br.msg);
        }
      });
    });
  });

  // 计算工时费
  function clacTotalMoney() {
    var total = 0;
    $('[name="money"]').each(function () {
      total += Number($(this).val());
    });
    $('#totalMoney').val(total.toFixed(2));
  }
  // window.onunload  =  function() {
	//   $("#commit").click();
  // }

  window.onbeforeunload = function (event) {
    window.opener.location.href = window.opener.location.href+"Get?teamId="+teamId;
    //self.opener.location.reload(true);
  };
</script>
</head>
<body>
  <form id="listZhou">
  	<div>
        <div style="height:700px;text-align:center;margin:0 auto;">
        <div>
        	<h1>${param.contract}工时明细表</h1>
        </div>
        <div>
        <table id="tab" style="width:950px;margin: 0 auto;">
        	<thead style="font-weight: bold;">
        	 <tr>
             <td width="8%" align="center" class="vert">序号</td>
             <td width="30%" align="center" class="vert">工作内容</td>
             <td width="10%" align="center" class="vert">单价(元)</td>
             <td width="8%" align="center" class="vert">单位</td>
             <td width="8%" align="center" class="vert">数量</td>
             <td width="10%" align="center" class="vert">工时费(元)</td>
             <td width="9%" align="center" class="vert">工作人员</td>
             <td width="8%" align="center" class="vert">用时(h)</td>
             <td width="9%" align="center" class="vert">备注</td>
            </tr>
           </thead>
          <tbody>
            <tr>
              <td align="center">1</td>
              <td><input type="text" name="title" value="标准工时" readonly></td>
              <td align="center"><input type="text" class="price" name="price" value='<fmt:formatNumber value="${param.money}" pattern="##.##"/>' readonly></td>
              <td align="center"><input type="text" class="unit" name="unit" value='台' readonly></td>
              <td align="center"><input type="number" class="count" id="count${status.index}" name="count" value="1" style="width: 50px;text-align: center">
              <td align="center"><input type="number" class="money" id="money${status.index}" name="money" value='<fmt:formatNumber value="${param.money}" pattern="##.##"/>' readonly ></td>
              <td><input type="text" class="worker" name="worker" value="全组人员"></td>
              <td><input type="number" class="count" name="hour"></td>
              <td><input type="text" class="worker" name="remark"></td>
            </tr>
            <c:forEach items="${requestScope.taskJpgs}" var="jpgs" varStatus="status">
              <tr>
                <td align="center">${status.index+2}</td>
                <td><input type="text" name="title" value="${jpgs.title}" readonly></td>
                <td align="center"><input type="text" class="price" name="price" value='<fmt:formatNumber value="${jpgs.price}" pattern="##.##"/>' readonly></td>
                <td align="center"><input type="text" class="unit" name="unit" value='${jpgs.unit}' readonly></td>
                <%--onkeypress="return (/[\d]/.test(String.fromCharCode(event.keyCode)))"--%>
                <td align="center"><input type="number" class="count" id="count${status.index}" name="count" index="${status.index}" price="${jpgs.price}">
                <td align="center"><input type="number" class="money" id="money${status.index}" name="money" readonly></td>
                <td><input type="text" class="worker" name="worker"></td>
                <td><input type="number" class="count" name="hour"></td>
                <td><input type="text" class="worker" name="remark"></td>
               </tr>
            </c:forEach>
          </tbody>
          <tfoot>
            <tr style="font-weight: bold">
              <td colspan="5" align="center">工时合计</td>
              <td align="center"><input type="number" class="money" id="totalMoney" value='<fmt:formatNumber value="${param.money}" pattern="##.##"/>' readonly></td>
              <td></td>
              <td></td>
              <td></td>
            </tr>
          </tfoot>
        </table>
        </div>
        <div style="width: 950px;margin: auto">
        	<input type="button" id="add" value="添加" style="margin-top: 15px;float: left">
        	<input type="button" id="commit" value="提交" style="margin-top: 15px">
        </div>
      </div>
    </div>
  </form>
</body>
</html>