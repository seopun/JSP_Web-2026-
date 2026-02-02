코드 리뷰

파일: 02_Member_Form.jsp, MemberDB_Join.jsp, MemberList.jsp, MemberDAO.java, MemberDTO.java
주제: JSP + JDBC를 이용한 회원가입 및 목록 출력 시스템
날짜: 2026-01-27
핵심 개념

JSP에서 폼 데이터를 받아 JavaBeans 규약을 따르는 DTO로 매핑하고, DAO 클래스를 통해 Oracle 데이터베이스에 INSERT/SELECT를 수행합니다.
PreparedStatement로 SQL 인젝션을 방지하며, ResultSet으로 조회 결과를 Vector에 담아 JSP로 전달합니다.
useBean 액션 태그의 property="*"는 요청 파라미터와 DTO 필드명이 일치할 때 자동으로 setter를 호출합니다.
주석 검토

    "getter/setter가 없으면 property를 쓸 이유도 없다."

    판단: 정확

    설명: <jsp:setProperty property="*">는 내부적으로 리플렉션을 사용해 JavaBeans 규약의 setter 메서드를 호출하므로, setter가 없으면 매핑이 불가능합니다.

    관련 코드: MemberDB_Join.jsp의 <jsp:setProperty name="mbean" property="*" />

    "hobby는 배열이기 때문에 getParameterValues로 받는다."

    판단: 정확

    설명: 체크박스는 동일한 name으로 여러 값을 전송하므로 getParameterValues()로 String[] 배열을 받아야 합니다.

    관련 코드: MemberDB_Join.jsp의 String[] hobby=request.getParameterValues("hobby");

    "바로 넘기는 역할을 response.sendRedirect(MemberList.jsp)가 함. 그러니까 데이터베이스에서 가져온 걸 send로 보내서 class에서 수정하는 건가"

    판단: 오개념

    설명:

        오해의 원인: sendRedirect를 "데이터 전달"로 이해한 것으로 보입니다.

        올바른 멘탈 모델: response.sendRedirect()는 브라우저에게 "다른 페이지로 새로 요청하라"고 지시하는 HTTP 302 리다이렉트입니다. 데이터베이스 저장(mdao.insertMember(mbean))은 리다이렉트 전에 이미 완료되었으며, MemberList.jsp는 데이터베이스에서 다시 조회(mdao.allSelectMember())하여 목록을 표시합니다. 리다이렉트는 단순히 화면 이동만 담당하며, 데이터를 전달하지 않습니다.

        실무 사례: POST 후 리다이렉트 패턴(PRG: Post-Redirect-Get)으로, 새로고침 시 중복 등록을 방지합니다. forward(<jsp:forward>)를 사용하면 request 객체가 유지되지만, sendRedirect는 완전히 새로운 요청을 생성합니다.

    관련 코드: MemberDB_Join.jsp의 response.sendRedirect("MemberList.jsp");

    "그래서 이거 순서가 어떻게 되는 거지? DAO -> DTO? 반대?"

    판단: 질문/의문

    설명: 작업 방향에 따라 다릅니다.

        INSERT 시: JSP → DTO(데이터 담기) → DAO(DTO를 받아 DB 저장)

        SELECT 시: DAO(DB 조회 → ResultSet → DTO 생성 → Vector에 추가) → JSP(Vector에서 꺼내 화면 출력)

        DTO는 데이터 운반 수단이고, DAO는 DB 작업 수행자입니다. MemberDB_Join.jsp에서는 mbean(DTO)에 데이터를 담은 후 mdao.insertMember(mbean)으로 전달합니다. MemberList.jsp에서는 mdao.allSelectMember()가 Vector를 반환하며, 각 요소는 DTO입니다.

    관련 코드: MemberDAO.insertMember(), MemberDAO.allSelectMember()

    "executeUpdate가 뭐야? ()에 뭘 넣으니까 입력이 안 되네"

    판단: 질문/의문

    설명: executeUpdate()는 INSERT/UPDATE/DELETE 같은 DML 실행 메서드로, 영향받은 행 수를 int로 반환합니다. 파라미터는 없습니다(executeUpdate()만 호출). SQL은 이미 PreparedStatement pstmt = con.prepareStatement(sql)로 설정되었고, pstmt.setString()으로 ?에 값을 바인딩한 후 executeUpdate()를 호출하면 실행됩니다. 만약 executeUpdate(sql)처럼 인자를 넣으면 오류가 발생합니다(PreparedStatement는 생성 시 SQL을 고정).

    관련 코드: MemberDAO.insertMember()의 pstmt.executeUpdate();

    "PreparedStatement 중요할 듯"

    판단: 감정 표현 (분석 제외)

    "next 있을 때까지 돌린다"

    판단: 보완 필요

    설명: rs.next()는 커서를 다음 행으로 이동시키며, 행이 존재하면 true, 없으면 false를 반환합니다. ResultSet은 초기 위치가 첫 행 이전이므로, 첫 번째 next() 호출로 첫 행에 접근합니다. while(rs.next())는 "다음 행이 있는 동안 반복"이며, 모든 행을 순회합니다.

    관련 코드: MemberDAO.allSelectMember()의 while(rs.next())

    "rs에서 데이터를 DTO(자바에서의 데이터베이스)로 가져오고, set으로 변경"

    판단: 보완 필요

    설명: DTO는 "자바에서의 데이터베이스"가 아니라 "데이터 운반 객체"입니다. ResultSet은 DB 조회 결과를 담은 커서이고, 이를 자바 객체(DTO)로 변환하는 과정이 rs.getString(1) → bean.setId()입니다. "변경"이 아니라 "새 DTO 객체 생성 후 값 할당"입니다. while 루프마다 new MemberDTO()로 새 객체를 만들어 Vector에 추가합니다.

    관련 코드: MemberDAO.allSelectMember()의 while 블록 내부

주석 없는 핵심 구간

PreparedStatement의 ? 바인딩
PreparedStatement는 SQL 템플릿에 ?를 사용하고, setString(인덱스, 값)으로 값을 채웁니다. 인덱스는 1부터 시작하며, SQL 문자열 연결 방식 대비 SQL 인젝션 공격을 방지합니다. pstmt.setString(1, mDTO.getId())는 첫 번째 ?에 id 값을 설정합니다.
검색어: "PreparedStatement SQL injection prevention"

Vector vs ArrayList
Vector는 동기화된(thread-safe) 컬렉션이지만, 단일 스레드 환경에서는 ArrayList가 더 빠릅니다. 현대 자바에서는 Vector 대신 ArrayList 사용을 권장하며, 멀티스레드가 필요하면 Collections.synchronizedList()나 CopyOnWriteArrayList를 사용합니다.
검색어: "Vector vs ArrayList Java"

체크박스 배열 처리와 공백 연결
getParameterValues("hobby")로 받은 배열을 for 문으로 순회하며 문자열로 연결합니다. 현재는 공백으로 연결하지만, 실무에서는 구분자(쉼표 등)를 사용하거나 별도 테이블로 정규화합니다.
검색어: "checkbox multiple values database normalization"

ResultSet의 컬럼 인덱스
rs.getString(1)은 SELECT 결과의 첫 번째 컬럼을 의미합니다. 인덱스는 1부터 시작하며, rs.getString("id")처럼 컬럼명으로도 접근 가능합니다. 컬럼명 방식이 가독성은 좋지만, 인덱스 방식이 약간 빠릅니다.
검색어: "ResultSet getString index vs column name"

Connection 자원 누수
insertMember()에서는 con.close()를 호출하지만, allSelectMember()에는 누락되었습니다. ResultSet과 PreparedStatement도 명시적으로 닫아야 하며, try-with-resources 사용을 권장합니다.
검색어: "JDBC resource leak try-with-resources"
용어 정리

PreparedStatement
정의: SQL 문을 미리 컴파일하여 ?로 파라미터를 바인딩할 수 있는 JDBC 인터페이스입니다.
└ 맥락: Statement 대비 SQL 인젝션 방지, 파라미터 타입 안전성, 반복 실행 시 성능 향상 등의 장점이 있어 실무 필수입니다.

ResultSet
정의: DB 조회 결과를 담는 커서 객체로, next() 메서드로 행을 이동하며 데이터를 읽습니다.
└ 맥락: 초기 위치는 첫 행 이전(before first)이므로 첫 데이터 접근 전 반드시 next()를 호출해야 합니다.

executeUpdate() vs executeQuery()
정의: executeUpdate()는 INSERT/UPDATE/DELETE용(int 반환), executeQuery()는 SELECT용(ResultSet 반환)입니다.
└ 맥락: 잘못 사용하면 컴파일 에러는 없지만 런타임 예외가 발생합니다. DML은 Update, DQL은 Query로 기억하세요.

response.sendRedirect()
정의: 클라이언트(브라우저)에게 HTTP 302 상태 코드와 함께 새 URL로 재요청하도록 지시하는 메서드입니다.
└ 맥락: forward와 달리 URL이 변경되며, request 객체가 새로 생성됩니다. POST 후 리다이렉트 패턴(PRG)으로 중복 제출을 방지합니다.
개선 제안

요지: Connection/ResultSet/PreparedStatement 자원 누수 방지 및 코드 중복 제거

allSelectMember()에서 Connection을 닫지 않아 연결이 누적됩니다. try-with-resources를 사용하면 자동으로 자원이 해제되며, getCon() 메서드를 Connection 반환형으로 변경하면 더 안전합니다.

public Vector<MemberDTO> allSelectMember() {
    Vector<MemberDTO> v = new Vector<MemberDTO>();
    
    String sql = "select * from member";
    
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        try (Connection con = DriverManager.getConnection(url, user, pass);
             PreparedStatement pstmt = con.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while(rs.next()) {
                MemberDTO bean = new MemberDTO();
                bean.setId(rs.getString(1));
                bean.setPass1(rs.getString(2));
                bean.setPass2(rs.getString(3));
                bean.setEmail(rs.getString(4));
                bean.setGender(rs.getString(5));
                bean.setAddress(rs.getString(6));
                bean.setPhone(rs.getString(7));
                bean.setHobby(rs.getString(8));
                bean.setJob(rs.getString(9));
                bean.setAge(rs.getString(10));
                bean.setInfo(rs.getString(11));
                
                v.add(bean);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    return v;
}
