코드 리뷰

· 파일: 03_jstl_url.jsp / 04_jstl_redirect.jsp · 주제: JSTL URL 관리 및 페이지 제어 · 날짜: 2026-01-28
핵심 개념

URL 파라미터 규약(Query String)을 준수하며 동적인 경로를 생성하고, 리다이렉트를 통해 제어권을 완전히 다른 페이지로 넘기는 방식입니다.
주석 검토

    "?는 구분자. 두 번째부터는 &라는 모양. 그렇군." · 판단: 정확 · 설명: URL에서 주소와 파라미터를 처음 구분할 때는 ?를 사용하고, 이후 파라미터들을 서로 연결할 때는 &를 사용하는 것이 HTTP 표준 규약입니다. · 관련 코드: value="choose.jsp?sel1-Butter&"

    "c:redirect 아래에 있는 코드는 안 읽힌다." · 판단: 정확 · 설명: <c:redirect>가 실행되면 서버는 즉시 브라우저에게 "다른 주소로 가라"는 응답을 보내고 현재 페이지의 처리를 중단합니다. 따라서 그 아래에 작성된 HTML이나 코드는 브라우저에 전달되지 않습니다. · 관련 코드: 04_jstl_redirect.jsp의 하단 영역

    "<option ${param.sel2=='Garlic'? 'selected':''}>Garlic</option> param으로 가져온 게 맞나요?" · 판단: 정확 · 설명: 이전 페이지의 <c:param name="sel2"> 값이 현재 페이지의 param 내장 객체에 매핑되어 들어옵니다.

    "맞으면 <select name="sel">에 들어가므로 <c:when test="${param.sel=='sel2'}">Garlic를 선택</c:when>이 되었음." · 판단: 오개념 · 설명: param.sel2는 독립된 변수입니다. <select name="sel"> 태그의 값으로 들어가려면 전송 시 name이 sel이어야 합니다. 즉, param.sel2와 param.sel은 서로 다른 바구니입니다.

주석 없는 핵심 구간

· Query String 구조: 주소?이름=값&이름=값 형태를 띠며, JSTL의 <c:param>은 이 구조를 자동으로 완성해 줍니다.

검색어: "URL query string syntax"
명령어 요약 (암기용)

· ? (물음표): URL 경로와 파라미터의 시작을 구분 · & (앰퍼샌드): 여러 파라미터를 연결하는 연결자 · c:redirect: 브라우저의 요청 주소를 강제로 변경하고 현재 페이지 중단

참고: 사용 맥락 <c:redirect>를 사용할 때 아래에 코드를 작성하지 않는 이유는 불필요한 서버 자원 소모를 방지하고 논리적인 가독성을 높이기 위함입니다.