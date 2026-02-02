package board;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BoardWriteProcCon.do")
public class BoardWriteProcCon extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPro(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPro(request, response);
	}

	protected void reqPro(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		request.setCharacterEncoding("utf-8");
		
		//---------------JSP(Front)---------------
		String writer = request.getParameter("writer");
		String subject = request.getParameter("subject");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String content = request.getParameter("content");
		
		BoardDTO bean = new BoardDTO();
		//---------------JAVA(Back)---------------
		bean.setWriter(writer);
		bean.setSubject(subject);
		bean.setEmail(email);
		bean.setPassword(password);
		bean.setContent(content);
		
		//---------------Modle(Database)---------------
		BoardDAO bdao = new BoardDAO();
		bdao.insertBoard(bean);
		
		//글쓰기 완료 후 글번호 처리 ("BoardListCon.do")로 이동
		
		response.sendRedirect("BoardListCon.do");
		
	}
	
	
	
	
	
}



//@me 아 set이 있었지.
//@me request.setCharacterEncoding("utf-8");는 글자 깨짐 방지를 위해 넣는 건가?
//@me String content = request.getParameter("content");였구나. String content = request.getParameter(getServletName());는 안 되나?
//@me 근데 결국 request가 뭐지? jsp인가?
//@me 저장을 안 한 상태에서 다른 자바로 넘기기 위해서는 포워드를 해야 하나 리다이렉트를 해야 하나.
//@me RequestDispatcher가 뭐지? request, responsed의 차이가 뭐지?

//@me 데이터를 들고 간다는 오류가 있어서 sendredirect로 변경 RequestDispatcher dis = request.getRequestDispatcher("BoardListCon.do"); dis.forward(request, response);