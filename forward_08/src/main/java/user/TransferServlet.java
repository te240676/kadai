package user;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Servlet")
public class TransferServlet extends HttpServlet {

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    request.setCharacterEncoding("UTF-8");

    String button = request.getParameter("button");
    String ctx = request.getContextPath();

    // フォワード時に参照できる属性をセット（リダイレクト時は引き継がれない）
    request.setAttribute("selectedButton", button);
    request.setAttribute("sourceServlet", "TransferServlet");

    if ("1".equals(button)) {
      // ボタン１：result.jsp にフォワード
      request.setAttribute("methodType", "フォワード");
      request.getRequestDispatcher("/user/result.jsp").forward(request, response);
    } else if ("2".equals(button)) {
      // ボタン２：result.jsp にリダイレクト
      response.sendRedirect(ctx + "/user/result.jsp?button=2&method=redirect");
    } else if ("3".equals(button)) {
      // ボタン３：UserAddServlet にフォワード
      request.setAttribute("methodType", "フォワード");
      request.getRequestDispatcher("/user/add").forward(request, response);
    } else if ("4".equals(button)) {
      // ボタン４：UserAddServlet にリダイレクト
      response.sendRedirect(ctx + "/user/add?button=4&method=redirect");
    } else {
      response.sendRedirect(ctx + "/user/input.jsp");
    }
  }
}
