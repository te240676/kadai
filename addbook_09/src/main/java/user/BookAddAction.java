package user;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BookAddAction")
public class BookAddAction extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 入力値の取得
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String publisher = request.getParameter("publisher");
        String priceStr = request.getParameter("price");
        String[] genres = request.getParameterValues("genre");
        String stock = request.getParameter("stock");
        String note = request.getParameter("note");

        List<String> errorMessages = new ArrayList<>();

        // 1. タイトル：必須入力
        if (title == null || title.trim().isEmpty()) {
            errorMessages.add("■タイトルは必須入力です。");
        }

        // 2. 著者：10文字以内（文字数ベース）
        if (author != null && author.length() > 10) {
            errorMessages.add("■著者は10文字以内です。");
        }

        // 3. 価格：数値入力（マイナス不可・0以上）
        Integer price = null;
        if (priceStr != null && !priceStr.trim().isEmpty()) {
            try {
                price = Integer.parseInt(priceStr.trim());
                if (price < 0) {
                    errorMessages.add("■価格は0以上です。");
                }
            } catch (NumberFormatException e) {
                errorMessages.add("■価格は数値入力です。");
            }
        }

        // 4. ジャンル：1つ以上3つ以下選択
        int genreCount = (genres == null) ? 0 : genres.length;
        if (genreCount == 0) {
            errorMessages.add("■ジャンルを選択してください。");
        } else if (genreCount >= 4) {
            errorMessages.add("■ジャンルの選択は3つまでです。");
        }

        // 入力値をリクエスト属性に保持（再表示・確認画面用）
        request.setAttribute("title", title);
        request.setAttribute("author", author);
        request.setAttribute("publisher", publisher);
        request.setAttribute("price", priceStr);
        request.setAttribute("genres", genres);
        request.setAttribute("stock", stock);
        request.setAttribute("note", note);

        // エラーがある場合は登録画面へ戻す
        if (!errorMessages.isEmpty()) {
            request.setAttribute("errorMessages", errorMessages);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/user/bookadd.jsp");
            dispatcher.forward(request, response);
            return;
        }

        // 正常時は確認画面へ遷移
        RequestDispatcher dispatcher = request.getRequestDispatcher("/user/bookadd-confirm.jsp");
        dispatcher.forward(request, response);
    }
}
