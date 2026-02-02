<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix ="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Jstl_Foreach</title>
</head>
<body bgcolor="#FFFFCC">
	<h3>&lt;c:forTokens&gt;</h3>
	
	<c:forTokens var="sol" items="솔데스크, 02-7895-4561, 종로구" delims=",">
	${sol } <br />
	</c:forTokens>
	<hr />
	<fmt:formatNumber value="3.141592" pattern="#.00"/>
	<p></p>
	<% java.util.Date now = new java.util.Date();
	pageContext.setAttribute("currentDate", now);
	%>
	
	<fmt:formatDate value="${currentDate }" pattern="yyyy-MM-dd HH:mm:ss"/>
	<fmt:formatDate value="${currentDate }" pattern="MM/dd/yyyy"/>
	<fmt:formatDate value="${currentDate }" pattern="HH:mm:ss"/>
	
	<hr />
	<center>
		<h3>import:https://www.daum.net/</h3>
	</center>
	<c:import var="myurl" url="https://www.daum.net/" />
	<c:out value="${myurl }" escapeXml="false" />
	
	
	
</body>
</html>
<!-- @me var="i"는 int i랑 같음
@me c:forTokens는 향상된 for문처럼 생각하면 된다?
@me pattern가 printf 같은 건가?
@me jsp/는 뭐길래 없으면 망가지는 거지? http://java.sun.com/jstl/core랑 http://java.sun.com/jsp/jstl/core
@me escapeXml가 문자를 인식 못 하게 하는 역할?-->