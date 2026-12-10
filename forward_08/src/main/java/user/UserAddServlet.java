package user;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/user/add")
public class UserAddServlet extends HttpServlet {

  @Override
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    request.setCharacterEncoding("UTF-8");

    // フォワード時は request attribute、リダイレクト時はクエリパラメータから取得
    Object attrButton = request.getAttribute("selectedButton");
    String button = (attrButton != null) ? attrButton.toString() : request.getParameter("button");

    Object attrMethod = request.getAttribute("methodType");
    String method = (attrMethod != null) ? attrMethod.toString() : request.getParameter("method");

    request.setAttribute("selectedButton", button);
    request.setAttribute("methodType", method);
    request.setAttribute("viaServlet", "UserAddServlet");

    request.getRequestDispatcher("/user/result.jsp").forward(request, response);
  }

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    doGet(request, response);
  }
}