코드 리뷰

    파일: 회원 관리 시스템 (JSP, DAO, DTO, CSS)

    주제: JDBC를 사용한 회원 CRUD 구현

    날짜: 2026-01-28

핵심 개념

JSP에서 폼 데이터를 받아 useBean과 setProperty로 DTO에 자동 바인딩한 후, DAO의 메서드를 호출해 데이터베이스에 INSERT/UPDATE/DELETE/SELECT를 수행하는 구조입니다.
주석 검토

1. "getter/setter가 없으면 property를 쓸 이유도 없다."

    판단: 정확

    설명: setProperty는 내부적으로 DTO의 setter 메서드를 호출하므로 setter가 없으면 작동하지 않습니다.

    관련 코드: <jsp:setProperty name="mbean" property="*" />

2. "hobby는 배열이기 때문에 getParameterValues로 받는다."

    판단: 정확

    설명: 같은 name 속성을 가진 체크박스 여러 개는 배열로 전송되므로 getParameterValues()를 사용해야 합니다.

    관련 코드: String[] hobby=request.getParameterValues("hobby");

3. "바로 넘기는 역할을 response.sendRedirect(MemberList.jsp)가 함. 그러니까 데이터베이스에서 가져온 걸 send로 보내서 class에서 수정하는 건가"

    판단: 오개념

    설명: sendRedirect는 단순히 브라우저에게 다른 페이지로 이동하라고 지시하는 것입니다. 데이터베이스 작업은 sendRedirect 이전에 mdao.insertMember(mbean)에서 이미 완료되었고, MemberList.jsp로 이동하면 그 페이지에서 다시 DB 조회가 새로 시작됩니다. 데이터를 "보내는" 것이 아니라 페이지만 이동시키는 것입니다.

    관련 코드: response.sendRedirect("MemberList.jsp");

4. "history.go -1 좀 외워라. 뭐더라?"

    판단: 질문

    설명: history.go(-1)은 브라우저 히스토리에서 한 페이지 뒤로 이동합니다. -1은 이전 페이지, -2는 두 페이지 전으로 이동하고, 1은 앞으로 이동합니다.

    관련 코드: history.go(-1);

5. "location.href는 특정페이지로. 외워라.2"

    판단: 정확

    설명: location.href는 현재 페이지의 URL을 설정하거나 반환합니다. 값을 할당하면 해당 URL로 페이지가 이동합니다.

    관련 코드: onclick="location.href='MemberList.jsp'"

6. "alert가 뭐더라?"

    판단: 질문

    설명: 자바스크립트 내장 함수로 브라우저에 경고 창을 표시합니다. 사용자가 확인 버튼을 누를 때까지 다음 코드 실행을 멈춥니다.

    관련 코드: alert("패스워드가 일치하지 않습니다.")

7. "mdto.getPass1()는 내가 입력. mdao.getPass(mdto.getId())는 데이터서 끌고 온 거"

    판단: 정확

    설명: mdto.getPass1()은 폼에서 입력한 비밀번호, mdao.getPass()는 DB에 저장된 비밀번호를 조회한 값입니다.

    관련 코드: if(mdto.getPass1().equals(pass))

8. "jsp:useBean랑 jsp:setProperty가 뭐더라? 왜 setProperty는 /가 필수지?"

    판단: 질문 (이미 이전에 답변했으나 재확인)

    설명: useBean은 객체 생성, setProperty는 필드 값 설정입니다. /는 XML 문법에서 여는 태그와 닫는 태그를 하나로 합친 자기닫기 태그 표시입니다. <jsp:setProperty />는 <jsp:setProperty></jsp:setProperty>와 동일합니다.

    관련 코드: <jsp:setProperty name="mdto" property="*"/>

9. "The method updateMember(MemberDTO) from the type MemberDAO is not visible가 뜨면 method가 private이라 안 넘어온다는 뜻."

    판단: 정확

    설명: private 메서드는 클래스 외부에서 호출할 수 없으므로 public으로 변경해야 합니다.

    관련 코드: public void updateMember(MemberDTO bean)

10. "4, bean.getId()에서 4가 상징하는 바가 뭐지?"

    판단: 질문

    설명: UPDATE 문의 물음표 순서입니다. SET email=?, phone=?, address=? WHERE id=?에서 4번째 물음표가 WHERE 절의 id이므로 setString(4, bean.getId())로 바인딩합니다.

    관련 코드: pstmt.setString(4, bean.getId());

11. "아, 이것도 넣어야 하는구나."

    판단: 정확

    설명: DELETE 문에도 WHERE 조건의 물음표에 값을 바인딩해야 합니다.

    관련 코드: pstmt.setString(1, id);

주석 없는 핵심 구간

getParameterValues() 사용 시점
같은 name을 가진 input이 여러 개일 때(체크박스, 다중 select) 배열로 값을 받습니다. 단일 값은 getParameter()를 사용합니다.

→ 검색어: "request.getParameterValues checkbox"

UPDATE 문의 setString 인덱스
SQL 문자열에서 물음표가 나타나는 순서대로 1번부터 인덱스를 부여합니다. SET 절 물음표들을 먼저 채운 후 WHERE 절 물음표를 마지막에 채웁니다.
→ 검색어: "PreparedStatement setString index order"

hidden input 필드
화면에 표시되지 않지만 폼 전송 시 함께 전달되는 값입니다. 수정 페이지에서 id처럼 변경하면 안 되는 값을 전달할 때 사용합니다.
→ 검색어: "HTML input type hidden"
명령어 요약 (암기용)

    request.getParameterValues("name"): 같은 name을 가진 여러 input 값을 String 배열로 반환

    history.go(-1): 브라우저 히스토리에서 한 페이지 뒤로 이동 (뒤로 가기 버튼과 동일)

    location.href = "URL": 지정한 URL로 페이지 이동

    alert("메시지"): 브라우저에 경고창 표시

    <input type="hidden" name="id" value="값"/>: 화면에 보이지 않지만 폼 전송 시 포함되는 필드

    pstmt.setString(인덱스, 값): SQL의 n번째 ? 위치에 값 바인딩 (SET 절 → WHERE 절 순서)

    response.sendRedirect("URL"): 클라이언트에게 지정한 URL로 새 요청을 보내도록 지시 (페이지 이동)
