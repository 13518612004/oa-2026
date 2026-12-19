<%@ page language="java" pageEncoding="UTF-8" %>
<html>
<script>
  $(function () {
    // 加载图片
    getImageIds();
  });
</script>
<body>
  <%--模块id--%>
  <input type="hidden" id="modelId" value="${modelId}">
  <div data-role="content" id="galley" style="overflow:hidden;width: 100%;">
    <ul class="pictures"></ul>
  </div>
</body>
</html>