package model;

import java.util.ArrayList;
import java.util.List;

import oracle.net.jdbc.TNSAddress.AddressList;

public class AddrDAO {

	List<AddrDTO> addrlist = new ArrayList<AddrDTO>();
	
	//주소록에 등록
	public void add(AddrDTO ab) {
		addrlist.add(ab);
	}
	
	//주소록 전체 출력
	public List<AddrDTO> getAddrlist() {
		return addrlist;
	}
	
	//이름으로 찾기
	public AddrDTO getadd(String username) {
		for(AddrDTO ab:addrlist) {
			if(ab.getUsername().equals(username)) {
				return ab;
			}//if
		}//for
		
		return null;
	}
	
	
	
}
