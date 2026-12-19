<%@ page language="java" pageEncoding="UTF-8" %>
<html>
<script>
  $(function () {
    // 加载图片
    getImageIds();
  });
</script>
<body>
  <div data-role="content" id="galley" style="overflow: hidden;width: 100%;">
    <ul class="pictures"></ul>
  </div>
  <input type="hidden" id="modelId" value="${modelId}">
  <input id="uploadImg" type="file" data-role="button">
  <input id="uploadIm" type="button" onclick="upload()" value="上传图片">
  <input type="hidden" id="iamges" name="images">
</body>
</html>