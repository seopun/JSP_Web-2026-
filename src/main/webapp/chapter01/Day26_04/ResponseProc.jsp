<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ResponseProc</title>
</head>
<body>
	<%
	// 오라클에 저장된 데이터로 가설
	String dbid = "soldesk";
	String dbpass = "12345";

	// request 객체에 id, pass 받아오기
	String id = request.getParameter("id");
	String pass = request.getParameter("pass");

	if (dbid.equals(id) && dbpass.equals(pass)) {
		session.setAttribute("id", id); /* 앞에 있는 건 컬럼명. 보통 통일함. */
		session.setAttribute("pass", pass); /* session 영역에 저장 */
		response.sendRedirect("ResponseLogin.jsp");
	} else {
	%>
	<script>
		alert("아이디와 비밀번호가 일치하지 않습니다.")
		history.go(-1);
	</script>
	<%
	}
	%>

	지금 이 문장은 보일까?

</body>
</html>
<!-- forward는 페이지를 하나밖에 넘지 못함. 아이디 비번은 로그아웃 전까지 계속 따라붙어야 하는 값인데, 모든 페이지에 forward를 넣으려고?
세션은 브라우저를 바꾸면 없어짐. -->