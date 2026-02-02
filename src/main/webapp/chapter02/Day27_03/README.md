코드 리뷰

파일: 03_addr_form.jsp, AddrDAO.java, AddrDTO.java, addr_add.jsp, addr_list.jsp, sname.jsp
주제: JSP Model 1 아키텍처 기반 메모리 주소록 관리 시스템
날짜: 2026-01-27
핵심 개념

JSP의 useBean 액션 태그와 JavaBeans 규약을 활용해 사용자 입력 데이터를 DTO로 매핑하고, DAO를 통해 관리하는 구조입니다.
데이터는 데이터베이스가 아닌 application scope의 ArrayList에 저장되므로, 서버 재시작 시 모두 소실됩니다.
Model 1 아키텍처 패턴으로, JSP가 화면 표시와 비즈니스 로직을 모두 처리합니다.
주석 검토

    "@me null포인트 이그젭션?"

    판단: 질문/의문

    설명: NullPointerException(NPE)에 대한 질문으로 보입니다. sname.jsp에서 AddrDTO addr = am.getadd(username); 실행 후 addr이 null일 가능성을 우려한 것으로 판단됩니다. 코드에서는 이미 if (addr != null) 조건문으로 null 체크를 수행하고 있어 NPE는 발생하지 않습니다. NPE는 null 객체의 메서드나 필드에 접근할 때 발생하는데(예: addr.getUsername()), null 체크 후 안전하게 분기 처리했기 때문에 문제없습니다. 만약 null 체크 없이 <%= addr.getUsername() %>를 직접 실행했다면 NPE가 발생했을 것입니다.

    관련 코드: sname.jsp의 조건 분기 블록 (if (addr != null) ~ else)

주석 없는 핵심 구간

useBean의 scope="application"
application scope는 웹 애플리케이션 전체에서 공유되는 서블릿 컨텍스트 영역입니다. 모든 사용자가 동일한 AddrDAO 인스턴스를 공유하므로, A 사용자가 등록한 주소를 B 사용자도 볼 수 있습니다. 서버 재시작 시 데이터가 모두 사라지며, 실무에서는 데이터베이스나 파일 저장소를 사용합니다.
검색어: "JSP scope application session request"

JavaBeans 규약과 property="*"
<jsp:setProperty name="addr" property="*" />는 요청 파라미터 이름과 일치하는 모든 setter를 자동 호출합니다. 이를 위해 AddrDTO는 private 필드, public getter/setter, 기본 생성자를 가진 JavaBeans 규약을 따릅니다. 폼의 name 속성(username, tel 등)과 DTO 필드명이 정확히 일치해야 매핑됩니다.
검색어: "JavaBeans convention JSP"

AddrDAO.getadd() 메서드의 선형 탐색
이름으로 검색할 때 ArrayList 전체를 순회(for-each)하며 equals() 비교를 수행합니다. 데이터가 많아질수록 성능이 저하되며, 실무에서는 DB의 인덱스나 HashMap 자료구조를 사용해 O(1) 검색을 구현합니다.
검색어: "HashMap vs ArrayList search performance"

HTML Doctype과 charset 처리
모든 JSP에서 request.setCharacterEncoding("utf-8")를 호출해 POST 요청의 한글 깨짐을 방지합니다. HTML4 Transitional DTD를 사용 중이지만, 현재는 HTML5(<!DOCTYPE html>)가 표준입니다.
검색어: "request.setCharacterEncoding filter"
용어 정리

DTO (Data Transfer Object)
정의: 계층 간 데이터 전송을 위한 순수 데이터 객체로, 비즈니스 로직 없이 getter/setter만 가집니다.
└ 맥락: JSP에서는 폼 데이터를 받거나 화면에 전달할 때 사용하며, JavaBeans 규약을 따라야 useBean 태그와 연동됩니다.

DAO (Data Access Object)
정의: 데이터 저장소(DB, 파일 등)에 대한 접근 로직을 캡슐화하는 객체입니다.
└ 맥락: 현재 코드는 ArrayList로 메모리 저장만 하지만, 실무에서는 JDBC나 MyBatis를 사용해 실제 DB CRUD를 수행합니다.

NullPointerException (NPE)
정의: null 참조 변수의 메서드나 필드에 접근할 때 발생하는 런타임 예외입니다.
└ 맥락: Java에서 가장 흔한 에러로, null 체크(if (obj != null)) 또는 Optional 사용으로 방지합니다.
개선 제안

요지: 중복된 인코딩 설정을 필터로 통합 및 charset 응답 헤더 누락 보완

모든 JSP에서 request.setCharacterEncoding("utf-8")를 반복하는 대신, 서블릿 필터로 한 곳에서 처리하면 유지보수가 편리합니다. 또한 응답 인코딩도 명시해야 브라우저가 정확히 렌더링합니다.

// web.xml 또는 @WebFilter 사용
public class EncodingFilter implements Filter {
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        chain.doFilter(request, response);
    }
}
