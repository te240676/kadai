<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Arrays" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <title>書籍在庫管理システム - 書籍登録画面</title>
  <style>
    .error-box {
      color: #d00000;
      font-weight: bold;
      margin-bottom: 12px;
    }
    .row {
      margin-bottom: 8px;
    }
  </style>
</head>
<body>
  <h2>書籍在庫管理システム</h2>
  <h3>【書籍登録画面】</h3>

  <%
    @SuppressWarnings("unchecked")
    List<String> errorMessages = (List<String>) request.getAttribute("errorMessages");
    if (errorMessages != null && !errorMessages.isEmpty()) {
  %>
    <div class="error-box">
      <% for (String msg : errorMessages) { %>
        <div><%= msg %></div>
      <% } %>
    </div>
  <% } %>

  <%
    String title = (String) request.getAttribute("title");
    String author = (String) request.getAttribute("author");
    String publisher = (String) request.getAttribute("publisher");
    String price = (String) request.getAttribute("price");
    String[] genres = (String[]) request.getAttribute("genres");
    String stock = (String) request.getAttribute("stock");
    String note = (String) request.getAttribute("note");

    List<String> genreList = (genres != null) ? Arrays.asList(genres) : Arrays.asList();
  %>

  <form action="<%= request.getContextPath() %>/BookAddAction" method="post">
    <div class="row">
      <label>タイトル：
        <input type="text" name="title" value="<%= title != null ? title : "" %>">
      </label>
    </div>

    <div class="row">
      <label>著者：
        <input type="text" name="author" value="<%= author != null ? author : "" %>">
      </label>
    </div>

    <div class="row">
      <label>出版社：
        <input type="text" name="publisher" value="<%= publisher != null ? publisher : "" %>">
      </label>
    </div>

    <div class="row">
      <label>価格：
        <input type="text" name="price" value="<%= price != null ? price : "" %>">
      </label>
    </div>

    <div class="row">
      ジャンル：
      <%
        String[] allGenres = {"文芸", "実用", "ビジネス", "教養", "趣味"};
        for (String g : allGenres) {
          boolean checked = genreList.contains(g);
      %>
        <label>
          <input type="checkbox" name="genre" value="<%= g %>" <%= checked ? "checked" : "" %>>
          <%= g %>
        </label>
      <% } %>
    </div>

    <div class="row">
      在庫：
      <label>
        <input type="radio" name="stock" value="あり" <%= ("あり".equals(stock) || stock == null) ? "checked" : "" %>>
        あり
      </label>
      <label>
        <input type="radio" name="stock" value="なし" <%= "なし".equals(stock) ? "checked" : "" %>>
        なし
      </label>
    </div>

    <div class="row">
      <label>備考：<br>
        <textarea name="note" rows="4" cols="30"><%= note != null ? note : "" %></textarea>
      </label>
    </div>

    <div class="row">
      <button type="submit">登録</button>
    </div>
  </form>
</body>
</html>