코드 리뷰

· 파일: 01_jstlExam_2.jsp (추정) · 주제: JSTL ForTokens 및 FMT 라이브러리 활용 · 날짜: 2026-01-28
핵심 개념

문자열 분리 반복(c:forTokens), 숫자/날짜 포맷팅(fmt), 외부 자원 삽입(c:import) 및 출력 제어(c:out)를 통해 데이터를 가공하여 화면에 표시합니다.
주석 검토

    "var="i"는 int i랑 같음" · 판단: 보완 필요 · 설명: 자료형이 고정된 int i와 달리, var에 지정된 변수는 해당 스코프 내의 **객체(Object)**로 저장됩니다. 반복문 내에서는 현재 순서의 값을 담는 참조 변수 역할을 합니다. · 관련 코드: <c:forTokens var="sol" ...> (코드상에서는 sol)

    "c:forTokens는 향상된 for문처럼 생각하면 된다?" · 판단: 정확 · 설명: 문자열을 delims(구분자)로 쪼개어 생성된 토큰들을 하나씩 꺼내어 반복한다는 점에서 자바의 향상된 for문이나 StringTokenizer와 동작 원리가 같습니다. · 관련 코드: <c:forTokens var="sol" items="..." delims=",">

    "pattern가 printf 같은 건가?" · 판단: 정확 · 설명: 자바의 DecimalFormat이나 SimpleDateFormat의 패턴과 같습니다. 출력될 데이터의 형식을 지정하는 문자열 서식입니다. · 관련 코드: pattern="#.00", pattern="yyyy-MM-dd HH:mm:ss"

    "jsp/는 뭐길래 없으면 망가지는 거지? http://java.sun.com/jstl/core랑 http://java.sun.com/jsp/jstl/core" · 판단: 질문/의문 · 설명: jsp/가 포함된 것이 JSTL 1.1 이상 버전의 표준 URI입니다. 이전 버전(1.0)과 구분하기 위한 식별자이므로, 환경에 맞는 정확한 주소를 적어야 라이브러리가 로드됩니다. · 관련 코드: <%@ taglib prefix ="c" uri="http://java.sun.com/jsp/jstl/core" %>

    "escapeXml가 문자를 인식 못 하게 하는 역할?" · 판단: 오개념 · 설명: <나 > 같은 특수문자를 HTML 태그로 해석할지(false), 아니면 단순 문자로 화면에 그대로 보여줄지(true) 결정합니다. false이면 태그를 작동하게 둡니다. · 관련 코드: <c:out value="${myurl }" escapeXml="false" />

주석 없는 핵심 구간

· fmt:formatDate: Date 객체를 원하는 날짜/시간 형식의 문자열로 변환하여 출력합니다. 검색어: "JSTL fmt formatDate pattern list"

· c:import: 지정한 URL의 콘텐츠를 가져와 변수에 저장하거나 현재 페이지에 직접 삽입합니다. 검색어: "JSTL c:import vs jsp:include"
명령어 요약 (암기용)

· c:forTokens: 구분자로 문자열을 분리하여 반복 처리 · 호출 형태: <c:forTokens items="문자열" delims="구분자" var="변수명">

· fmt:formatNumber: 숫자를 지정한 패턴(소수점 등)으로 변환 · 호출 형태: <fmt:formatNumber value="숫자" pattern="형식" />

· c:out: 데이터를 출력하되, HTML 태그 해석 여부를 escapeXml로 제어 · 호출 형태: <c:out value="값" escapeXml="true/false" />

참고: 사용 맥락 fmt 라이브러리는 국가별 언어 설정(Locale)에 맞춰 숫자나 날짜 형식을 자동으로 바꿔주는 기능을 제공하므로, 글로벌 서비스 구현 시 필수적으로 사용됩니다.