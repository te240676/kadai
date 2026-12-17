<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Arrays" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <title>書籍在庫管理システム - 書籍登録確認画面</title>
</head>
<body>
  <h2>書籍在庫管理システム</h2>
  <h3>【書籍登録確認画面】</h3>

  <%
    String[] genres = (String[]) request.getAttribute("genres");
    String genreText = (genres != null) ? String.join("、", Arrays.asList(genres)) : "";
  %>

  <p>タイトル：<%= request.getAttribute("title") %></p>
  <p>著者：<%= request.getAttribute("author") %></p>
  <p>出版社：<%= request.getAttribute("publisher") %></p>
  <p>価格：<%= request.getAttribute("price") %></p>
  <p>ジャンル：<%= genreText %></p>
  <p>在庫：<%= request.getAttribute("stock") %></p>
  <p>備考：<%= request.getAttribute("note") %></p>

  <button type="button" onclick="history.back();">キャンセル</button>
</body>
</html>