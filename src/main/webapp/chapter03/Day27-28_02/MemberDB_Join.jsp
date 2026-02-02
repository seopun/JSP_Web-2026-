<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>회원 정보 저장</title>
<link rel="stylesheet" type="text/css" href="../../css/member.css" />
</head>
<body>
	<%
	request.setCharacterEncoding("UTF-8");
	String[] hobby=request.getParameterValues("hobby");
	
	String texthobby="";
	
	for(int i=0; i<hobby.length; i++) {
		texthobby+=hobby[i] + " ";
	}
	%>

	<!-- 클래스: MemberDTO 객체이름: mbean -->
	<jsp:useBean class="model.MemberDTO" id="mbean">
		<jsp:setProperty name="mbean" property="*" />
	</jsp:useBean>
	
	<jsp:useBean class="model.MemberDAO"  id="mdao" />
	
	<%
	//회원가입
	mbean.setHobby(texthobby);
	mdao.insertMember(mbean);
	//회원목록 출력
	response.sendRedirect("MemberList.jsp");
	%>
	
	
	
</body>
</html>




<!-- @me getter/setter가 없으면 property를 쓸 이유도 없다.
@me hobby는 배열이기 때문에 getParameterValues로 받는다.
@me 바로 넘기는 역할을 response.sendRedirect(MemberList.jsp)가 함.
그러니까 데이터베이스에서 가져온 걸 send로 보내서 class에서 수정하는 건가 -->