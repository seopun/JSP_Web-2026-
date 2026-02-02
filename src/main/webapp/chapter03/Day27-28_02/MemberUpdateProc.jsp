<%@page import="model.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>업데이트</title>
<link rel="stylesheet" type="text/css" href="../../css/member.css" />
</head>
<body>
<%
	request.setCharacterEncoding("UTF-8");
%>

<jsp:useBean class="model.MemberDTO" id="mdto">
<jsp:setProperty name ="mdto" property="*"/>
</jsp:useBean>

<%
MemberDAO mdao = new MemberDAO();
//데이터베이스에 있는 비밀번호
String pass = mdao.getPass(mdto.getId());
if(mdto.getPass1().equals(pass)){
	mdao.updateMember(mdto); //업데이트 완료
	response.sendRedirect("MemberList.jsp");
} else {
	%>
	<script type="text/javascript">
	alert("패스워드가 일치하지 않습니다.")
	history.go(-1);
	</script>
	<%
}
%>

</body>
</html>

<!-- @me alert가 뭐더라? Type mismatch: cannot convert from MemberDTO to String는 왜 뜨는 거야? 갑자기 또 사라지네.
@me mdto.getPass1()는 내가 입력. mdao.getPass(mdto.getId())는 데이터서 끌고 온 거-->

<!-- @me jsp:useBean랑 jsp:setProperty가 뭐더라? 왜 setProperty는 /가 필수지?
@me response.sendRedirect의 역할이 정확히 뭐더라?
@me The method updateMember(MemberDTO) from the type MemberDAO is not visible가 뜨면 method가 private이라 안 넘어온다는 뜻.-->