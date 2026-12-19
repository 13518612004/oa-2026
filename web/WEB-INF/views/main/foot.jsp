<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style type="text/css">
	div:HOVER {
/* 		cursor: pointer; */
	}
	.foot {
		position:absolute;
		margin-bottom:0px;
		bottom:0;
		width: 100%;
		height: 20px;
		background-color: #3085CB;
/* 		border:1px solid red; */
		color: #fff;
	}
	
	.foot span {
		float: right;
		margin-right: 5px;
		font-size: 12px;
	}
</style>

<div class="foot">
	<div>
		<span style="float:left;margin-left:5px">用户：${gate.name}</span>
		山东首达汽车制造有限公司
		<c:import url="../common/version.jsp"/>
	</div>
</div>
