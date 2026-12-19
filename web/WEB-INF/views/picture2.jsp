<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/bootstrap.min.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-3.4.1.slim.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/bootstrap.bundle.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <style type="text/css">
    .pictures {
      list-style: none;
      margin: 0;
      max-width: 30rem;
      padding: 0;
    }

    .pictures > li {
      border: 1px solid transparent;
      float: left;
      height: calc(100% / 3);
      margin: 0 -1px -1px 0;
      overflow: hidden;
      width: calc(100% / 3);
    }

    .pictures > li > img {
      cursor: zoom-in;
      width: 100%;
    }
  </style>
  <script type="text/javascript">

    function listener() {

    window.addEventListener('DOMContentLoaded', function () {
      var galley = document.getElementById('galley');
      var viewer = new Viewer(galley, {
        url: 'data-original',
        title: function (image) {
          return image.alt + ' (' + (this.index + 1) + '/' + this.length + ')';
        },
      });
    });

    }



    $(function () {
     // listener();

    });

    function upload() {
      if ($('#uploadImg').val() == '') {  //检查input[type=file]是否有值
        // plus.nativeUI.toast('请选择图片再进行上传操作！');
        console.log('请选择图片再进行上传操作！');
      }else {

        var filePath = $("#uploadImg").val();
        var extStart = filePath.lastIndexOf(".");
        var ext = filePath.substring(extStart, filePath.length).toUpperCase();

        if (!(ext == ".JPG" || ext == ".JPEG" || ext == ".PNG")) {

          alert("请上传图片!");
          return;
        }

        console.log($("#uploadImg").get(0).files[0]);
        var formdata = new FormData();
        formdata.append('formFile', $("#uploadImg").get(0).files[0]);

        showLoader();
        $.ajax({
          url: 'uploadImg',
          type: 'post',
          data: formdata, // 上传formData上传的数据包
          // dataType : 'JSON',
          cache: false, // 不缓存
          processData: false, // jquery 不处理发送的数据
          contentType: false, // jquery不设置Content-Type请求头
          //async : false,   //同步异步
          success: function (result) {
            hideLoader();
            console.log("成功啦：" + result.status);
            if (result.status) {
              console.log("文件路径：" + result.data.filePath);
              console.log("文件编号：" + result.data.imgId);
              $("#galley").children().append(
                // var id = data.image.id;
                '<li><img id="'+result.data.imgId+'" src="${pageContext.request.contextPath}/getImage?id=' + result.data.imgId + '"></li>'
              );

              document.getElementById(result.data.imgId).addEventListener('click', function () {
                var image = new Image();
                //image.src = '../images/tibet-1.jpg';
                image.src = $(this).attr("src");
                var viewer = new Viewer(image, {
                  hidden : function () {
                    viewer.destroy();
                  },
                });
                // image.click();
                viewer.show();
              });
            }
          },
          error: function (data) {
            hideLoader();
            console.log("失败啦：" + data);
            console.log(data);
          }

        });

        // $.ajax({
        //   url: 'uploadImg',
        //   data: formdata,
        //   type: "POST",
        //   async: false,
        //   cache: false,
        //   contentType: false,
        //   processData: false,
        //   success: function(data) {
        //     console.log(JSON.stringify(data));
        //     $('#updata_img').src
        //   },
        //   error: function(data) {
        //     console.log(data.status);
        //   }
        // });
      }
    }
  </script>
</head>
<body>
<form>
  <div data-role="page" id="page1">
    <div data-role="main" class="container ui-grid-a">
      <h3 style="text-align: center;width: 100%">图片列表</h3>
      <div id="galley">
        <ul class="pictures">
        </ul>
      </div>
    </div>

    <div data-role="main" class="ui-grid-a">
      <label>上传图片：</label>
      <label style="width: 100%">
        <input id="uploadImg" type="file" data-role="button">
      </label>
      <label>
      <a href="#" onclick='upload()' data-role="button">上传</a>
      </label>
    </div>
    <div id="imageList">
    </div>

  </div>
</form>
</body>
</html>