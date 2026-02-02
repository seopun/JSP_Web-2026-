package model;

public class LoginDAO {

	// 사용자
	private String userid;
	private String password;

	// DB로부터 가져온 아이디 비전이 있다고 가정
	final String _userid = "myuser";
	final String _password = "12345";

	// 로그인 시 아이디가 회원의 아이디인지 -> 비번 일치

	public boolean checkUser() {

		if (userid.isEmpty() || password.isEmpty()) {
			System.out.println("전부 입력해주시길 바랍니다.");
			return false;
		} else if (userid.equals(_userid) && password.equals(_password)) {
			return true;
		} else {
			System.out.println("아이디 혹은 비밀번호가 일치하지 않습니다.");
			return false;
		}
	}// checkUser

	public String getUserid() {
		return userid;
	}

	public void setUserid(String userid) {
		this.userid = userid;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

}// class
//DAO랑 DTO가 뭐가 다른 거지?