package model;

public class Member {

	
	private String name;
	private String email;
	
	public Member() {
		name="솔데스크";
		email="soldesk@soldesk.net";
	}
	
	public Member(String name, String email) {
		this.name = name;
		this.email = email;
	}
	
	
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	
	
	
}
/*
 * @me public Member() { name="솔데스크"; email="soldesk@soldesk.net"; } 같은 걸 칭하는 표현이 따로 있나? 기본생성자? 매개변수만 없을 뿐이지, 기본 생성자는 아니지 않나?
 * @me 뭐야 결국 이거 안 썼네
 */
