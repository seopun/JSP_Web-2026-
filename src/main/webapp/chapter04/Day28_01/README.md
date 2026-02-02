코드 리뷰

· 파일: 01_ELTest.jsp · 주제: 스크립트릿(Scriptlet)과 EL(Expression Language)의 데이터 접근 차이 · 날짜: 2026-01-28
핵심 개념

JSP 스크립트릿에서 선언된 지역 변수와 달리, EL(${})은 기본적으로 Page, Request, Session, Application 스코프에 저장된 속성(Attribute)에만 접근하여 출력 및 연산을 수행합니다.
주석 검토

※ @me가 포함된 사용자 주석이 발견되지 않았습니다.
주석 없는 핵심 구간

· EL 변수 접근: ${j}는 스크립트릿의 일반 변수가 아닌 request.setAttribute("j", 3)으로 저장된 속성값을 찾아 출력합니다. 따라서 일반 변수인 i는 ${i}로 출력되지 않습니다. 검색어: "JSP EL scope attribute access"

· EL 자동 형변환: ${k+7}처럼 문자열 숫자가 포함된 경우, EL은 이를 자동으로 숫자 타입으로 변환하여 산술 연산을 수행합니다. 검색어: "EL implicit type conversion"

· EL 비교 연산: ${k>j}는 문자열 "5"를 숫자 5로 취급하여 j의 값인 3과 크기를 비교한 결과값(true/false)을 반환합니다. 검색어: "EL relational operators"
명령어 요약 (암기용)

· ${var}: 지정된 스코프 내의 속성(Attribute) 값을 찾아 출력 · 호출 형태: ${attributeName}

· EL 산술 연산: ${} 내부에서 +, -, *, /, % 사용 가능 (문자열 숫자 자동 변환) · 호출 형태: ${num1 + num2}

· EL 비교 연산: >, <, >=, <=, ==(eq), !=(ne) 등을 사용하여 논리값 반환 · 호출 형태: ${value1 > value2}

참고: 사용 맥락 EL은 스크립트릿의 복잡한 문법(<%= request.getAttribute("name") %>)을 간결하게 대체하여 JSP를 순수 HTML과 유사하게 유지하기 위해 사용합니다.