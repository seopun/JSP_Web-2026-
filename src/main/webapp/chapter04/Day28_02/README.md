코드 리뷰

· 파일: ElLoginProc.jsp · 주제: EL 내장 객체 param을 이용한 파라미터 수신 · 날짜: 2026-01-28
핵심 개념

브라우저에서 폼(Form)을 통해 전송된 데이터는 서버의 request 객체에 담깁니다. EL은 이 데이터에 쉽게 접근할 수 있도록 param이라는 내장 객체를 제공합니다.
주석 검토

    "근데 param이 뭐야? 왜 param.id가 되는 거지?" · 판단: 질문/의문 · 설명: param은 EL에서 제공하는 **내장 객체(Implicit Object)**로, 자바의 request.getParameter("id")와 동일한 역할을 수행합니다. param.id라고 쓰면 id라는 이름(name)으로 넘어온 입력값을 자동으로 찾아 꺼내줍니다. · 관련 코드: ID: ${param.id }

주석 없는 핵심 구간

· 폼 데이터 전송: 02_ElLogin.jsp의 <input name="id">에서 정의한 name 속성값이 param 뒤에 붙는 키(key)가 됩니다. 검색어: "JSP EL param implicit object"

· GET 방식 처리: method="get"으로 전송된 데이터는 URL 뒤에 쿼리 스트링으로 붙으며, param 객체는 이를 파싱하여 값을 유지합니다. 검색어: "EL param vs requestScope"
명령어 요약 (암기용)

· param: 사용자가 입력하여 전송한 파라미터 값을 담고 있는 EL 내장 객체 · 호출 형태: ${param.입력태그name}

· paramValues: 동일한 이름으로 여러 개의 값이 넘어올 때(체크박스 등) 사용 · 호출 형태: ${paramValues.hobby[0]}

참고: 사용 맥락 스크립틀릿에서는 request.getParameter()를 호출할 때마다 매번 문자열 타입 체크와 널(null) 처리를 고민해야 하지만, param을 사용하면 데이터가 없을 때 에러 대신 빈 문자열을 출력하므로 화면 구현이 훨씬 안전해집니다.