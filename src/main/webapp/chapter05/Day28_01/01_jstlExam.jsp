<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>JSTL</title>
</head>
<body bgcolor="#ffffcc">

	<h3>&lt;c:remove&gt;</h3>
	<hr />
	<!-- java code: var msg = "free" -->
	<c:set var="msg" value="free" />
	before msg: ${msg }
	<br />
	<c:remove var="msg" />
	after msg: ${msg }
	<p></p>

	<h3>&lt;c:catch&gt;</h3>
	<hr />
	<c:catch var="errMsg">
		<%=9 / 0%>
	</c:catch>
	ERROR Message: ${errMsg}
	<p></p>
	<hr />

	<h3>&lt;c:if&gt;</h3>
	<c:set var="ifMsg" value="user1" />
	<hr />
	<br />
	<c:if test="${ ifMsg == 'user1' }" var="result">
	result: ${result }
	</c:if>
	<p></p>
	<c:set var="name" value="김경민" />
	이름: ${name }
	<br />
	<c:if test="${name eq'김경민' }">
		<p>김경민입니다.</p>
	</c:if>
	<br />
	<p></p>
	<hr />
	<!-- c:choose 태그 -->
	<h3>&lt;c:choose&gt;</h3>
	<c:set var="age" value="24" />
	<c:choose>
		<c:when test="${age >= 20 }">
			<p>성인입니다.</p>
		</c:when>
		<c:otherwise>미성년자입니다.</c:otherwise>
	</c:choose>
	<p></p>

	<c:set var="role" value="admin" />
	<c:choose>
		<c:when test="${role=='admin' }">
			<p>Welcome, Admin! You have full access</p>
		</c:when>
		<c:when test="${role=='user' }">
			<p>Welcome, User! You have limited access</p>
		</c:when>
		<c:otherwise>
			<p>Unknown role, access denied</p>
		</c:otherwise>
	</c:choose>
	<hr />
	<!-- c:forEach 태그  / 자바: for(int i=1;i<=5; i++)-->
	<c:forEach var="i" begin="1" end="5">
	<p>번호: ${i }</p>
	</c:forEach>




</body>
</html>

<!-- @me taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"가 상징하는 바가 뭐지?
@me 'user1'처럼 작은 따옴표나 큰 따옴표가 필요함.
@me 'c:otherwise'는 그 밖에. else 같은 건가. when이 조건? choose wise
@me 결국 이런 문법을 뭐라고 하는 거지? 쉽지 않네.-->