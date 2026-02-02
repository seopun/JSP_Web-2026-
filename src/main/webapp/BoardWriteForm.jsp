<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet" type="text/css" href="./css/board.css">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<title>BBS Write</title>
</head>
<body>
	<div id="container">
		<h2>게시글 입력하기</h2>
		<p />
		<form action="BoardWriteProcCon.do" method="get">
			<center>
				<table class="table table-striped table-bordered table-hover">
					<tbody>
						<tr height="50">
							<th width="150" align="center">작성자</th>
							<td width="400" align="left"><input type="text"
								name="writer" size="60" style="background: transparent;" /></td>
						</tr>
						
						<tr height="50">
							<th width="150" align="center">제목</th>
							<td width="400" align="left">
							<input type="text" name="subject" size="60" style=" background: transparent">
							</td>
						</tr>
						
						<tr height="50">
							<th width="150" align="center">이메일</th>
							<td width="400" align="left">
							<input type="email" name="email" size="60" style=" background: transparent">
							</td>
						</tr>
						
						<tr height="50">
							<th width="150" align="center">비밀번호</th>
							<td width="400" align="left">
							<input type="password" name="password" size="60" style=" background: transparent">
							</td>
						</tr>
						
						<tr height="50">
							<th width="150" align="center">글내용</th>
							<td width="400" align="left">
							<textarea rows="10" cols="50" name="content"></textarea>
							</td>
						</tr>
						
						<tr height="50">
							<th align="center" colspan="2">
							<input type="submit" value="글쓰기">&nbsp;&nbsp;
							<input type="reset" value="다시작성" >
							&nbsp;&nbsp;
							<button type="button" onclick="location.href='BoardListCon.do'">목록보기</button></th>
						</tr>
					</tbody>
				</table>
			</center>
		</form>
	</div>



</body>
</html>


<!-- @me text-decoration: none는 앵커태그 시의 파란색 링크를 없앤다. -->
<!-- @me #이 id, .이 class, ./는 나 자신이 있는 경로-->
<!-- @me method="get"가 뭐더라? 다른 건 뭐가 있었지? -->
<!-- @me tr가 줄, 진하게가 th. 뭐의 약자들이지? -->
<!-- @me 인라인 css. 인라인 css가 우선권을 갖는다. -->
<!-- @me transparent는 투명하게  -->
<!-- @me 서플릿의 리퀘스트. do로(자바. document)로 전달 -->
<!-- @me nbsp는 논브레이크스페이스바 -->
<!-- @me location.href= 는 저 장소로 이동. history.go도 기억할 것. -->
<!-- @me 나중에 자바에서 던질 때는 sendredirect -->
<!-- @me @는 지시. @WebServlet를 통해서 파일명이 달라도 불러올 수 있음 -->