package board;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BoardInfoControl.do")
public class BoardInfoControl extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPro(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPro(request, response);
	}

	protected void reqPro(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		int num = Integer.parseInt(request.getParameter("num")); // request는 String.
		BoardDAO bdao = new BoardDAO();
		BoardDTO bean=bdao.getOneBoard(num);
		
		//저장
		request.setAttribute("bean", bean);
		RequestDispatcher dis=request.getRequestDispatcher("BoardInfo.jsp");
		dis.forward(request, response);
		
		
		/* response.sendRedirect("BoardInfo.jsp"); */
		
		
		
		
		
		
	
	}

}
/* @me private static final long serialVersionUID = 1L;는 머지? 애당초 서블릿이 뭐지? */
/* @me bean의 타입은 BoardDTO인 건가? setAttribute가 저장이라고? */
//@me request.getParameter("num")에서 num은 변수방 이름인가? location.href='BoardRewriteCon.do?num=$로 받아오는 거고?