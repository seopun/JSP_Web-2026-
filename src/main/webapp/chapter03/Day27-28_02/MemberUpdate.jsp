<%@page import="model.MemberDTO"%>
<%@page import="model.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>정보수정</title>
<link rel="stylesheet" type="text/css" href="../../css/member.css" />
</head>
<body>

	<%
	String id = request.getParameter("id");
	MemberDAO mdao = new MemberDAO();
	MemberDTO mbean = mdao.oneSelectMember(id);
	%>

	<center>
		<h2>회원 정보 수정하기</h2>
		<form action="MemberUpdateProc.jsp" method="get">
			<table width="400" border="1">
				<tr height="40">
					<td align="center" width="150">아이디</td>
					<td width="250"><%=mbean.getId()%></td>
				</tr>
				<tr height="40">
					<td align="center" width="150">패스워드</td>
					<td width="250"><input type="password" name="pass1"
						value="<%=mbean.getPass1()%>" placeholder="비밀번호 확인" /></td>
				</tr>

				<tr height="40">
					<td align="center" width="150">이메일</td>
					<td width="250"><input type="email" name="email"
						value="<%=mbean.getEmail()%>" /></td>
				</tr>
				<tr height="40">
					<td align="center" width="150">전화번호</td>
					<td width="250"><input type="phone" name="phone"
						value="<%=mbean.getPhone()%>" /></td>
				</tr>
				<tr height="40">
					<td align="center" width="150">주소</td>
					<td width="250"><input type="text" name="address"
						value="<%=mbean.getAddress()%>" /></td>
				</tr>
				<tr height="40">
					<td align="center" colspan="2">
					<input type="hidden" name="id" value="<%=id%>" />
					<input type="submit" value="수정완료" />
						<p></p> <input type="button" value="전체회원보기"
						onclick="location.href='MemberList.jsp'" /></td>
				</tr>

			</table>











		</form>
	</center>



</body>
</html>
<!-- @me oneSelectMember가 뭐더라/ html 태그 중에 입력 가능한 건 input 태그/ input태그에서 name은 변수방 이름/
@me submit는 홈태그. 제일 위에 있는 action으로 이동/ input태그로 입력한 내용만 action으로 옮길 수 있음./
@me value="<%=id%>"는 위에서 파라미터로 가져온 String id. -->