<%@page import="java.net.URI"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>choose</title>
</head>
<body bgcolor="#FFFFcc">
	<h3>&lt;c:choose&gt;</h3>
	<form>
		<select name="sel">
			<option>--</option>
			<option ${param.sel == 'a'? 'selected':''}>a</option>
			<option ${param.sel == 'b'? 'selected':''}>b</option>
			<option ${param.sel == 'c'? 'selected':''}>c</option>
			<option ${param.sel == 'd'? 'selected':''}>d</option>
		</select> <input type="submit" value="선택" />
		<p></p>
		<hr />
		<c:choose>
			<c:when test="${param.sel == 'a'}">a 선택됨</c:when>
			<c:when test="${param.sel == 'b'}">b 선택됨</c:when>
			<c:when test="${param.sel == 'c'}">c 선택됨</c:when>
			<c:when test="${param.sel == 'd'}">d 선택됨</c:when>
			<c:otherwise>a,b,c,d 이외의 것을 선택함</c:otherwise>
		</c:choose>
		

	</form>
</body>
</html>
<!-- @me param.sel? 뭐더라
@me select - option. option이 무슨 역할을 하지?
@me '<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>'는 무슨 역할을 하지?
@me choose는 case문, when은 if문
@me lt는 괄호 열기, gt는 괄호 닫기. -->