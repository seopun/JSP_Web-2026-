코드 리뷰

· 파일: 03_choose.jsp, ProductList.jsp, ProductSel.jsp · 주제: JSTL 조건문 활용 및 HTML 폼 데이터 연동 · 날짜: 2026-01-28
핵심 개념

사용자가 <select> 박스에서 선택한 값은 name 속성에 설정된 이름으로 서버에 전송되며, 이를 param 객체로 수신하여 조건 분기(<c:choose>) 처리합니다.
주석 검토

    "param.sel? 뭐더라" · 판단: 질문/의문 · 설명: <select name="sel"> 태그를 통해 전송된 데이터를 가리킵니다. 즉, 사용자가 선택한 옵션값이 sel이라는 이름으로 넘어온 것입니다. · 관련 코드: ${param.sel == 'a'}

    "select - option. option이 무슨 역할을 하지?" · 판단: 질문/의문 · 설명: <select>는 드롭다운 리스트를 만들고, <option>은 그 리스트 안에서 사용자가 선택할 수 있는 개별 항목들을 정의합니다. · 관련 코드: <option>a</option>

    "'<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>'는 무슨 역할을 하지?" · 판단: 질문/의문 · 설명: JSTL Core 라이브러리를 현재 JSP에서 사용하겠다고 등록하는 선언문입니다. 이 선언이 있어야 <c:choose> 같은 태그를 인식합니다.

    "choose는 case문, when은 if문" · 판단: 정확 · 설명: <c:choose>는 전체적인 선택지 묶음을 의미하며, <c:when>은 각각의 구체적인 조건식을 담당합니다.

    "lt는 괄호 열기, gt는 괄호 닫기." · 판단: 정확 · 설명: HTML 예약어인 <(less than)과 >(greater than)를 본문 텍스트로 안전하게 표시하기 위한 엔티티(Entity) 코드입니다.

    "<link ... >랑 <link ... />는 뭐가 다르지? 후자로 하면 css 적용이 안 되던데" · 판단: 보완 필요 · 설명: HTML5 표준에서는 둘 다 허용되나, 현재 코드의 상단에 선언된 HTML 4.01 Transitional 문서 규격에서는 /> 닫기 방식이 문법 오류를 일으켜 브라우저가 CSS를 무시할 수 있습니다. · 관련 코드: <link rel="stylesheet" ... />

    "div가 왜 필요하지?" · 판단: 질문/의문 · 설명: 레이아웃의 구역을 나누기 위한 논리적 컨테이너입니다. 본 코드에서는 align="center" 속성을 적용하여 내부 요소들을 한꺼번에 중앙 정렬하기 위해 사용되었습니다. · 관련 코드: <div align="center">

주석 없는 핵심 구간

· 삼항 연산자 활용: ${param.sel == 'a'? 'selected':''} 구문은 선택된 상태를 유지(Stateful)하게 만드는 기술입니다. 검색어: "JSP EL ternary operator selected option"

· jsp:useBean: 자바 객체(JavaBean)를 생성하거나 이미 생성된 객체를 찾아와서 사용할 수 있게 연결합니다. 검색어: "JSP jsp:useBean scope session"
명령어 요약 (암기용)

· selected: <option> 태그 내에서 사용되어 해당 항목이 기본으로 선택되게 함 · 호출 형태: <option selected>내용</option>

· param.name: 폼의 name 속성값을 통해 전달된 파라미터 읽기 · 호출 형태: ${param.name값}

참고: 사용 맥락 HTML 4.01 같은 구형 규격(DTD)을 사용할 때는 태그를 닫는 방식 하나로도 브라우저 렌더링이 깨질 수 있으므로, 프로젝트의 상단 DOCTYPE 선언을 확인하는 습관이 중요합니다.