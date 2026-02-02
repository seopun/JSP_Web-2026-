<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Tweet</title>
</head>
<body>
	<%
	request.setCharacterEncoding("utf-8");
	
	//로그인 정보 가져오기(session)
	String id = (String)session.getAttribute("id");
	
	//트윗 메시지 가져오기(request)
	String msg = request.getParameter("msg");
	
	//메시지 ArrayList의 예전 메시지 불러서
	ArrayList<String> msgs = (ArrayList<String>) application.getAttribute("msgs");

	//msgs == null일 때 msgs 만들어서 application영역에 조장
	if (msgs == null) {
		msgs = new ArrayList<String>();
		application.setAttribute("msgs", msgs);
	}
	//신규 메시지 추가
	msgs.add(id+": "+msg);
	
	//tweet_list 페이지로 이동
	response.sendRedirect("twitter_list.jsp");
	
	%>
</body>
</html>