코드 리뷰

파일: 01_DBTest.jsp
주제: JDBC를 이용한 Oracle 데이터베이스 기본 연결
날짜: 2026-01-27
핵심 개념

이 코드는 JSP에서 JDBC API를 사용해 Oracle 데이터베이스에 연결하는 기본 패턴을 구현하고 있습니다.
Class.forName()으로 드라이버를 로드하고, DriverManager.getConnection()으로 Connection 객체를 얻는 2단계 과정을 보여줍니다.
현재 구조는 연결 성공 여부만 확인하는 테스트 용도입니다.
주석 검토

사용자 주석 없음
주석 없는 핵심 구간

Class.forName("oracle.jdbc.driver.OracleDriver")
JDBC 4.0 이전 방식의 드라이버 명시적 로딩입니다. 최신 환경(JDBC 4.0 이상, ojdbc6 이상)에서는 자동 로딩되므로 생략 가능하지만, 레거시 호환성이나 학습 목적으로 여전히 사용됩니다.
검색어: "JDBC 4.0 driver auto-loading"

Connection 자원 관리 누락
Connection 객체는 데이터베이스 세션을 나타내는 고비용 자원입니다. 현재 코드에서는 사용 후 close()를 호출하지 않아 연결이 해제되지 않고 누수됩니다.
검색어: "try-with-resources JDBC"

예외 처리와 사용자 피드백 불일치
catch 블록에서 예외를 처리했음에도, JSP는 항상 "데이터베이스 연동 성공" 메시지를 출력합니다. 연결 실패 시에도 성공 메시지가 표시되는 구조입니다.

연결 정보 하드코딩
데이터베이스 URL, 사용자명, 비밀번호가 JSP 파일에 직접 기록되어 있습니다. 실무에서는 Tomcat의 context.xml에 DataSource로 설정하거나, properties 파일로 분리합니다.
검색어: "JDBC connection pool context.xml"
용어 정리

DriverManager
정의: JDBC 드라이버 집합을 관리하며, URL 패턴에 맞는 드라이버를 선택해 Connection을 생성하는 기본 팩토리 클래스입니다.
└ 맥락: 실무에서는 DataSource(Connection Pool)를 사용하지만, 학습 초기 단계에서 JDBC 동작 원리를 이해하기 위해 사용합니다.

jdbc:oracle:thin
정의: Oracle JDBC Thin 드라이버를 사용하겠다는 프로토콜 지정입니다.
└ 맥락: Thin 드라이버는 순수 Java로 구현되어 별도 Oracle 클라이언트 설치 없이 작동하며, OCI 드라이버 대비 설치가 간편합니다.
개선 제안

요지: Connection 자원 누수 방지 및 연결 성공 여부 정확한 피드백

현재 코드는 Connection을 닫지 않고, 연결 실패 시에도 성공 메시지를 출력합니다. try-with-resources를 사용해 자원을 자동 해제하고, 불린 플래그로 실제 연결 결과를 화면에 반영합니다.

<%
String url = "jdbc:oracle:thin:@localhost:1521:xe";
String user = "system";
String pass = "12345";
boolean isConnected = false;

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    try (Connection con = DriverManager.getConnection(url, user, pass)) {
        isConnected = true;
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>

<h2>데이터베이스 연동 <%= isConnected ? "성공" : "실패" %></h2>
