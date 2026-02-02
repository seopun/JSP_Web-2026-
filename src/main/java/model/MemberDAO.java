package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

public class MemberDAO {

	// 오라클 접속
	String url = "jdbc:oracle:thin:@localhost:1521:xe";
	String user = "system";
	String pass = "12345";

	Connection con; // 접속 설정
	PreparedStatement pstmt; // String -> Sql 로 형변환
	ResultSet rs; // 데이터 즉 결과값 리턴 받는 객체

	// ------------------------------------------------------

	public void getCon() {
		try {

			Class.forName("oracle.jdbc.driver.OracleDriver");
			con = DriverManager.getConnection(url, user, pass);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}// getCon

	// --------------------1.insert(C)----------------------
	// 입력
	public void insertMember(MemberDTO mDTO) {

		try {
			// 연동
			getCon();
			// ------------------------
			String sql = "insert into member values(?,?,?,?,?,?,?,?,?,?,?)";
			// String -> sql
			pstmt = con.prepareStatement(sql);

			pstmt.setString(1, mDTO.getId()); // MemberDTO
			pstmt.setString(2, mDTO.getPass1());
			pstmt.setString(3, mDTO.getPass2());
			pstmt.setString(4, mDTO.getEmail());
			pstmt.setString(5, mDTO.getGender());
			pstmt.setString(6, mDTO.getAddress());
			pstmt.setString(7, mDTO.getPhone());
			pstmt.setString(8, mDTO.getHobby());
			pstmt.setString(9, mDTO.getJob());
			pstmt.setString(10, mDTO.getAge());
			pstmt.setString(11, mDTO.getInfo());

			pstmt.executeUpdate(); // 오라클에 데이터 전달
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}

	}// insertMember

	// --------------------2.select(R)----------------------
	public Vector<MemberDTO> allSelectMember() {

		Vector<MemberDTO> v = new Vector<MemberDTO>();

		try {
			getCon();

			String sql = "select * from member";
			pstmt = con.prepareStatement(sql);
			rs = pstmt.executeQuery();

			while (rs.next()) {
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
				bean.setInfo(rs.getString(10));

				v.add(bean);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return v;
	}// allSelectMember

	// --------------------3.select(상세정보)--------------------
	public MemberDTO oneSelectMember(String id) {
		MemberDTO bean = new MemberDTO();

		try {
			getCon();

			String sql = "select * from member where id=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, id); // @me 물음표 안에 id를 넣는다.
			rs = pstmt.executeQuery(); // @me select는 무조건 Query. DB에서 상세정보 가져옴

			if (rs.next()) {
				bean.setId(rs.getString(1));
				bean.setPass1(rs.getString(2));
				bean.setPass2(rs.getString(3));
				bean.setEmail(rs.getString(4));
				bean.setGender(rs.getString(5));
				bean.setAddress(rs.getString(6));
				bean.setPhone(rs.getString(7));
				bean.setHobby(rs.getString(8));
				bean.setJob(rs.getString(9));
				bean.setInfo(rs.getString(10));

			}
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}

		return bean;
		// @me 필요한 건 id뿐이니 vector가 필요없음. 최종적으로 bean을 리턴
	}// oneSelectMember

	// --------------------4.비밀번호 일치여부 체크--------------------
	public String getPass(String id) {

		String pass = "";
		
		try {
			getCon();

			// 해당 id 회원의 pass1을 select로 받기 => jsp에서 pass2와 같은지 비교
			String sql = "select pass1 from member where id=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, id);
			rs = pstmt.executeQuery();
			
			if(rs.next()) {
				pass = rs.getString(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return pass;
	}//getPass
	
	
	// --------------------5.업데이트--------------------
	public void updateMember(MemberDTO bean) {
		try {
			// 연동
			getCon();
			// ------------------------
			String sql = "update member set email=?, phone=?, address=? where id=?";
			// String -> sql
			pstmt = con.prepareStatement(sql);
			
			pstmt.setString(1, bean.getEmail()); // MemberDTO
			pstmt.setString(2, bean.getPhone());
			pstmt.setString(3, bean.getAddress());
			pstmt.setString(4, bean.getId());

			// ------------------------
			pstmt.executeUpdate(); // 오라클에 데이터 전달
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
	
	// --------------------6.삭제하기--------------------
	public void deleteMember(String id) {
		try {
			// 연동
			getCon();
			// ------------------------
			String sql = "delete from member where id=?";
			// String -> sql
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, id); //@me 아, 이것도 넣어야 하는구나.

			// ------------------------
			pstmt.executeUpdate(); // 오라클에 데이터 전달
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}

//@me 그래서 이거 순서가 어떻게 되는 거지? DAO -> DTO? 반대?
//@me executeUpdate가 뭐야? ()에 뭘 넣으니까 입력이 안 되네
//@me PreparedStatement 중요할 듯
//@me next 있을 때까지 돌린다
//@me rs에서 데이터를 DTO(자바에서의 데이터베이스)로 가져오고, set으로 변경
//@me where id는 고정인가? 뭘 알아야지 제출을 하지.
//@me 4, bean.getId()에서 4가 상징하는 바가 뭐지?
