// 上传图片
function upload() {
  if ($('#uploadImg').val() == '') {  //检查input[type=file]是否有值
    // plus.nativeUI.toast('请选择图片再进行上传操作！');
    //console.log('请选择图片再进行上传操作！');
    alert('请选择图片再进行上传操作！');
  } else {
    var filePath = $("#uploadImg").val();
    var extStart = filePath.lastIndexOf(".");
    var ext = filePath.substring(extStart, filePath.length).toUpperCase();

    if (!(ext == ".JPG" || ext == ".JPEG" || ext == ".PNG" || ext == ".BMP")) {
      alert("请上传图片!");
      return;
    }
    if (($("#uploadImg").get(0).files[0].size) > 15 * 1024 * 1024) {
      alert("请上传小于15M的图片!");
      return;
    }

    console.log($("#uploadImg").get(0).files[0].size);
    var formdata = new FormData();
    formdata.append('formFile', $("#uploadImg").get(0).files[0]);

    // showLoader();
    $.ajax({
      url: '/oa/uploadImg',
      type: 'post',
      data: formdata, // 上传formData上传的数据包
      // dataType : 'JSON',
      cache: false, // 不缓存
      processData: false, // jquery 不处理发送的数据
      contentType: false, // jquery不设置Content-Type请求头
      success: function (result) {
        // hideLoader();

        // 清空file上传组件内容
        $("#uploadImg").val("");

        // console.log("成功啦：" + result.status);
        if (result.status) {
          var imgId = result.data.imgId;
          var src1 = "/oa/getImage?flag=s&id=" + imgId;
          var src2 = "/oa/getImage?id=" + imgId;

          $("#galley").children().append(
              '<li style="margin-left: 5px;list-style: none"><img id="' + imgId + '" src="' + src1 + '" src2="' + src2 + '"></li>'
          );

          // 将生成的图片id存放到image text中
          var imgObj = $("#iamges");
          if (imgObj.val() == '') {
            imgObj.val(imgId);
          } else {
            imgObj.val(imgObj.val() + "," + imgId);
          }

          document.getElementById(imgId).addEventListener('click', function () {
            var image = new Image();
            //image.src = '../images/tibet-1.jpg';
            image.src = $(this).attr("src2");
            var viewer = new Viewer(image, {
              hidden: function () {
                viewer.destroy();
              }
            });
            // image.click();
            viewer.show();
          });
        }
      },
      error: function (data) {
        // hideLoader();
        console.log("失败啦：" + data);
        console.log(data);
      }
    });
  }
}

// 获取上传图片的ids
function getImageIds() {
  var funId = $('#funId').val();
  var modelId = $('#modelId').val();
  console.log("funId:"+funId);
  console.log("modelId:"+modelId);
  if (funId == "" && modelId == "") {
    return;
  }
console.log("发起请求");
  $.ajax({
    url: '/oa/getImageIds',
    type: 'post',
    data: JSON.stringify({funId: funId, modelId: modelId}), // 上传功能id
    dataType: 'json',
    cache: false, // 不缓存
    contentType: "application/json;charset=utf-8",
    success: function (images) {

      console.log("图片集合：" + images == "");
      console.log("集合大小：" + images.length);

      if (images.length > 0) {

        $(".img-area").show();

        var index;
        for (index in images) {

          var imgId = images[index];

          var src1 = "/oa/getImage?flag=s&id=" + imgId;
          var src2 = "/oa/getImage?id=" + imgId;

          $("#galley").children().append(
              '<li style="float: left;margin-left: 5px;list-style: none"><img id="' + imgId + '" src="' + src1 + '" src2="' + src2 + '"></li>'
          );

          // 将生成的图片id存放到image text中
          var imgObj = $("#iamges");
          if (imgObj.val() == '') {
            imgObj.val(imgId);
          } else {
            imgObj.val(imgObj.val() + "," + imgId);
          }

          document.getElementById(imgId).addEventListener('click', function () {
            var image = new Image();
            //image.src = '../images/tibet-1.jpg';
            image.src = $(this).attr("src2");
            var viewer = new Viewer(image, {
              hidden: function () {
                viewer.destroy();
                $('#dd').dialog('open');
              }
            });
            // image.click();
            viewer.show();
            $('#dd').dialog('close');
          });
        }
      }
    },
    error: function (data) {
      console.log("失败啦：" + data);
      console.log(data);
    }
  })
}