<%@ page language="java" contentType="text/html; charset=utf-8"
				 pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%--根据条件查询库存车--%>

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
	<style type="text/css">

		input{

			width: 140px;
			font-size:12px;
			/* 设置输入框中字体的大小 */

			height:25px;
			/* 设置输入框的高度 */

			border-radius:4px;
			/* 设置输入框的圆角的大小 */

			border:1px solid #c8cccf;
			/* 设置输入框边框的粗细和颜色 */

			/*color:#986655;*/
			/* 设置输入框中文字的颜色 */

			outline:0;
			/* 将输入框点击的时候出现的边框去掉 */

			text-align:left;
			/* 设置输入框中文字的位置 */

			padding-left: 10px;

			/*display:block;*/
			/* 将输入框设置为块级元素 */

			cursor: pointer;

			/*box-shadow: 2px 2px 5px 1px #ccc;*/

		}

		input::-webkit-input-placeholder{
			color: #986655;
			font-size: 12px;
		}

		.table {
			margin: 5px; /* 外边距50px */
			border-collapse: collapse; /* 合并为单一的边框线 */
		}

		.table tr {
			height: 30px;
		}

		.table tr td, tr th {
			/* 		border: 1px solid #C0CCDD; */
			vertical-align: middle;
			padding: 5px;
			border: 1px solid #95D2FF;
			/*border-top: 1px solid #95D2FF;*/
			/*border-bottom: 1px solid #95D2FF;*/
		}

		.table tbody {
			padding: 5px;
			font-size: 12px;
		}

		.table tr:HOVER {
			background: #FFFFEE;
		}

		/*明细表范围*/
		.detail_1 {
			text-align: center;
			margin: 0 auto;
			/*overflow: auto*/
			overflow: hidden;
		}

		input:HOVER {
			cursor: pointer;
		}

		select  {
			border-radius: 3px;
			text-align: center;
			text-align-last:center;
		}
		input[type=text], input[type=button], select {
			border:none;
			border:1px solid #95B8E7;
			height: 25px;
			border-radius: 5px
		}

		.title {
			/*设置文字大小和字体样式*/
			font:12px Verdana, Arial, Sans-Serif;
			margin: 0 auto;
			width: 1220px;
		}

		.title li {
			/*将默认的列表符号去掉*/
			list-style: none;
			/*将默认的内边距去掉*/
			padding: 5px;
			/*将默认的外边距去掉*/
			margin: 0;
			/*border: 1px solid red;*/
			float: left;
		}

		input::-webkit-input-placeholder, textarea::-webkit-input-placeholder {
			color: #cecece;
			font-size: 12px;
		}

		input:-moz-placeholder, textarea:-moz-placeholder {
			color: #cecece;
			font-size: 12px;
		}

		input::-moz-placeholder, textarea::-moz-placeholder {
			color: #cecece;
			font-size: 12px;
		}

		input:-ms-input-placeholder, textarea:-ms-input-placeholder {
			color: #cecece;
			font-size: 12px;
		}

		.nui-scroll{
			/*margin-left: 100px;*/
			/*border: 1px solid #95D2FF;*/
			width: 200px;
			height: 500px;
			overflow: auto;
		}
		.nui-scroll::-webkit-scrollbar {
			width: 8px;
			height: 8px;
		}
		/*正常情况下滑块的样式*/
		.nui-scroll::-webkit-scrollbar-thumb {
			background-color: rgba(0,0,0,.05);
			border-radius: 10px;
			-webkit-box-shadow: inset 1px 1px 0 rgba(0,0,0,.1);
		}
		/*鼠标悬浮在该类指向的控件上时滑块的样式*/
		.nui-scroll:hover::-webkit-scrollbar-thumb {
			background-color: rgba(0,0,0,.2);
			border-radius: 10px;
			-webkit-box-shadow: inset 1px 1px 0 rgba(0,0,0,.1);
		}
		/*鼠标悬浮在滑块上时滑块的样式*/
		.nui-scroll::-webkit-scrollbar-thumb:hover {
			background-color: rgba(0,0,0,.4);
			-webkit-box-shadow: inset 1px 1px 0 rgba(0,0,0,.1);
		}
		/*正常时候的主干部分*/
		.nui-scroll::-webkit-scrollbar-track {
			border-radius: 10px;
			-webkit-box-shadow: inset 0 0 6px rgba(0,0,0,0);
			background-color: white;
		}
		/*鼠标悬浮在滚动条上的主干部分*/
		.nui-scroll::-webkit-scrollbar-track:hover {
			-webkit-box-shadow: inset 0 0 6px rgba(0,0,0,.4);
			background-color: rgba(0,0,0,.01);
		}
	</style>
	<script type="text/javascript">

    $(function() {

      // 查询
      $("#query").click(function() {

        $('#remark').keydown(function () {
          $('#remark').css("background", '#fff');
        });

        if ($.trim($('#remark').val()).length == 0) {
          alert("合同备注必填！");
          $('#remark').css("background", 'red');
          return;
				}

        $("#listView").css("height", ($('body').height()-230)+'px');

        // input元素去空格
        $('input').each(function () {
          var val = $(this).val();
          $(this).val($.trim(val));
        });

        $("body").mLoading();
        $.ajax({
          type: 'POST',
          url: 'queryContract',
          contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional:true, //传统的方式来序列化数据
          data:JSON.stringify($("#contractShow").serializeObject()),
          success: function(br) {
            console.log(br);
            console.log(br.length);

            // 清除tbody中的数据
            if ($('#dataGrid tbody tr').length > 0) {
              $('#dataGrid tbody tr').remove();
            }
            // l.id conListId, y.sort1 area, g.name salesUser, c.contract_no contractNo, x.remark, c.create_date createDate
            if (br.length > 0) {
              var index;
              for (index in br) {
                $('#dataGrid tbody').append(
                    '<tr style="text-align: center">'
                    + '<td width="8%">' + (Number(index) + 1) + '</td>'
                    + '<td width="8%">' + formatDate(br[index].createDate) + '</td>'
                    + '<td width="8%">' + br[index].area + '</td>'
                    + '<td width="15%" ><a href="#" onclick="showModel('+br[index].conListId+')">' + br[index].contractNo + '</a></td>'
                    + '<td width="60%" align="left">' + br[index].remark + '</td>'
                    // + '<td width="60px">' + br[index].ys + '</td>'
                    // + '<td width="170px">' + br[index].lb + '</td>'
                    // + '<td width="140px">' + br[index].hm + '</td>'
                    // + '<td width="60px">' + br[index].db + '</td>'
                    // + '<td width="90px">' + br[index].bh + '</td>'
                    // + '<td width="150px">' + br[index].gjxz + '</td>'
                    // + '<td width="150px">' + br[index].gjxy + '</td>'
                    // + '<td width="40px">' + br[index].zj + '</td>'
                    // + '<td width="60px">' + br[index].ck + '</td>'
                    // + '<td width="30px">' + ((br[index].ccling > br[index].kl) ? br[index].kl : br[index].ccling) +'</td>'
                    // + '<td width="30px">' + br[index].kl +'</td>'
                    // + '<td width="40px">' + (br[index].dj > 0 ? br[index].dj : "无") + '</td>'
                    // + '<td width="80px">' + (br[index].kh != null && br[index].kh.length > 5 ? br[index].kh.substring(0, 5) : br[index].kh) + '</td>'
                    // // + '<td width="80px">' + (br[index].licDate == null ? '--' : br[index].licDate) + br[index].price1 + '</td>'
                    // + '<td width="80px">' + br[index].price1 + '</td>'
                    + '</tr>'
                );

                index++;
              }
              $("tbody tr:odd").addClass("even");
              $("#total").html('共计'+br.length+'条');
            }
            else {
              $('#dataGrid tbody').append('<tr><td colspan="20" width="31px" style="color:red">查无资料！</td></tr>');
              $("#total").html('共计0条');
            }
            $("body").mLoading("hide");
          },
          error :function (e) {
            alert(e);
            $("#total").html('共计0条');
            alert('查询异常!');
            $("body").mLoading("hide");
          }
        });
      });
    });
	</script>
</head>
<body>
<form id="contractShow">
	<div class="main" >
		<c:import url='../main/top.jsp'/>
		<div style="width:100%;text-align: center;margin: auto;">
			<p style="text-align: left;" class="grad">销售管理 > 合同查询</p>
		</div>
		<div id="message" class="msg">${message}</div>
		<div style="margin-top: 3px">
			<c:import url="../main/left.jsp"/>
			<div style="text-align:center;margin:0 auto;">
				<div style="width: 80%;height: 40px; margin: 0 auto;">
					<ul class="title" style="margin-top: 10px">
						<li>
							合同备注：<input style="width: 300px" id="remark" name="remark" placeholder="必填项">
							<input style="position: absolute;z-index:1000;float: right;width: 50px;margin-left:10px" type="button" id="query" name="query" value="查询">
						</li>
						<%--<li>车型：<input id="cx" name="cx" placeholder="鹅颈"></li>--%>
						<%--<li>规格：<input id="gg" name="gg" placeholder="1600"></li>--%>
						<%--<li>颜色：<input id="ys" name="ys" placeholder="红"></li>--%>
						<%--<li>栏板：<input id="lb" name="lb" placeholder="一体对开"></li>--%>
						<%--<li>后门：<input id="hm" name="hm" placeholder="半封"></li>--%>
					</ul>
					<%--<ul class="title">--%>
						<%--<li>区域：<input id="qy" name="qy" placeholder="蒙阴"></li>--%>
						<%--<li>底板：<input id="db" name="db" placeholder="2"></li>--%>
						<%--<li>板簧：<input id="bh" name="bh" placeholder="4"></li>--%>
						<%--<li>仓库：<input id="ck" name="ck" placeholder="首达"></li>--%>
						<%--<li>汽贸：<input id="kh" name="kh" placeholder="德广"></li>--%>
						<%--<li>轴距：<input id="zj" name="zj" placeholder="6680"></li>--%>
					<%--</ul>--%>
					<%--<input style="position: absolute;z-index:1000;margin-top:20px;float: right;width: 50px;" type="button" id="query" name="query" value="查询">--%>
				</div>

				<div id="total" class="detail_1 nui-scroll" style="width: 70%;color:#1d75b3;line-height: 20px;min-width:700px;height:20px;padding-left:30px;font-weight: bold;text-align: left;"></div>
				<div id="listView" class="detail_1 nui-scroll" style="width: 70%; min-height:300px;">
					<table class="table" id="dataGrid" style="width:99.8%;min-width:700px;margin:auto; font-family:微软雅黑">
						<thead>
						<tr>
							<th class="vert">序号</th>
							<th class="vert">合同日期</th>
							<th class="vert">区域</th>
							<th class="vert">合同</th>
							<th class="vert">备注信息</th>
							<%--<th class="vert">颜色</th>--%>
							<%--<th class="vert">栏板</th>--%>
							<%--<th class="vert">后门</th>--%>
							<%--<th class="vert">底板</th>--%>
							<%--<th class="vert">板簧</th>--%>
							<%--<th class="vert">箱左</th>--%>
							<%--<th class="vert">箱右</th>--%>
							<%--<th class="vert">轴距</th>--%>
							<%--<th class="vert">仓库</th>--%>
							<%--<th class="vert">核龄</th>--%>
							<%--<th class="vert">实龄</th>--%>
							<%--<th class="vert">定金</th>--%>
							<%--<th class="vert">客户</th>--%>
							<%--<th class="vert">成本</th>--%>
						</tr>
						</thead>
						<tbody>
						</tbody>
					</table>
					<%--<c:import url="../common/pageModel.jsp"/>--%>
				</div>
			</div>
		</div>
	</div>
</form>
</body>
</html>