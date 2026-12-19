<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>">
  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <style type="text/css">
    body {
      font-size: 16px;
    }

    input {
      height: 2.5em;
      border-radius: 5px;
    }

    /*   body { */
    /*     width:414px; */
    /*     height:623px; */
    /*     background-image:url(/oa/img/mlogin.jpg); */
    /*   } */

    /**
     *  修改google浏览器，默认的聚焦黄色背景为白色
     */
    input:-webkit-autofill, select:-webkit-autofill {
      -webkit-box-shadow: 0 0 0px 1000px white inset !important;
    }

    input {
      outline-color: invert;
      outline-style: none;
      outline-width: 0px;
      border: none;
      border-style: none;
      text-shadow: none;
      -webkit-appearance: none;
      -webkit-user-select: text;
      outline-color: transparent;
      box-shadow: none;
      background-color: #95BCFF;
    }
  </style>
  <script type="text/javascript">
      $(function () {

        // $(document).keyup(function (event) {
        //   if (event.which == 13) {
        //     $("#query").click();
        //   }
        // });

        $(document).keyup(function (event) {
          if (event.which == 13) {
            $("#commit").click();
          }
        });
          // 	  alert($(window).height()); //浏览器时下窗口可视区域高度
          // 	  alert($(document).height()); //浏览器时下窗口文档的高度
          // 	  alert($(document.body).height());//浏览器时下窗口文档body的高度
          // 	  alert($(document.body).outerHeight(true));//浏览器时下窗口文档body的总高度 包括border padding

          // 	  alert($(window).width()); //浏览器时下窗口可视区域宽度
          // 	  alert($(document).width());//浏览器时下窗口文档对于象宽度
          // 	  alert($(document.body).width());//浏览器时下窗口文档body的高度
          // 	  alert($(document.body).outerWidth(true));//浏览器时下窗口文档body的总宽度 包括border padding margin

          $("img").attr("width", $(window).width());
          $("img").attr("height", $(window).height());
          $("#username").focus();

          // 根据返回值，做相应提示并获取相应焦点
          var reCode = "${data.message}";

          if (reCode == "1") {
              $("#message").html("账号错误！");
              $("#username").focus();
          } else if (reCode == "2") {
              $("#message").html("密码错误！");
              $("#pw").focus();
          }

          // 查询
          $("#commit").click(function () {
              if ($("#username").val().trim() == "") {
                  $("#username").focus();
                  $("#message").html("【用户名】不能为空！");
                  return;
              }
              if ($("#pw").val().trim() == "") {
                  $("#pw").focus();
                  $("#message").html("【密码】不能为空！");
                  return;
              }
              commit("mLogin", "m");
          });
      });
      //   width:414px;height:623px
  </script>
</head>
<body>
<form id="mLogin">
  <div style="width: 100%; height: 100%; overflow: hidden">
    <div id="message" style="color: red; margin: 0 auto;">${message}</div>
    <div style="border-radius: 3px; width: 84%; height: 35px; position: absolute; margin-top: 10%; margin-left: 8%; z-index: 100; text-align: center; padding-top: 4px">
      <input type="text" id="username" name="username" value="${param.username}" placeholder="请输入账号">
    </div>
    <%--       用户名：<input type="text" id="username" name="username" value="${param.username}"> --%>
    <div style="border-radius: 3px; width: 84%; height: 35px; position: absolute; margin-top:25%; margin-left: 8%; z-index: 100; text-align: center; padding-top: 4px">
      <input type="password" id="pw" name="pw" value="${param.pw}" placeholder="请输入密码">
    </div>
    <div style="border-radius: 3px; width: 84%; height: 35px; position: absolute; margin-top:40%; margin-left: 8%; z-index: 100; text-align: center; padding-top: 4px">
      <input type="button" id="commit" name="commit" value="登录">
    </div>
    <!--       <img style="vertical-align:middle;margin:0 auto;" src="/oa/img/mlogin.jpg"> -->
  </div>
</form>
</body>
</html>