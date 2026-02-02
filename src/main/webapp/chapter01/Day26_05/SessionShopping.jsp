<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>SessionShopping</title>
</head>
<body>
<h2>SolShop</h2>
<%String id=(String)session.getAttribute("id"); %>
<h3><%= id %>님 환영합니다.</h3>
세션유지기간: <%= session.getMaxInactiveInterval() %> <!-- 5초 -->
</body>
</html>