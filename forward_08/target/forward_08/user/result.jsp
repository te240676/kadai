<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
  Object attrButton = request.getAttribute("selectedButton");
  String button = (attrButton != null) ? attrButton.toString() : request.getParameter("button");

  Object attrMethod = request.getAttribute("methodType");
  String method = (attrMethod != null) ? attrMethod.toString() : request.getParameter("method");

  Object attrVia = request.getAttribute("viaServlet");
  String viaServlet = (attrVia != null) ? attrVia.toString() : "直接遷移（またはリダイレクト）";
%>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <title>出力画面</title>
</head>
<body>
  <h2>出力画面</h2>
  <p>選択されたボタン：<%= button != null ? button : "不明" %></p>
  <p>遷移方式：<%= method != null ? method : "不明" %></p>
  <p>経由サーブレット：<%= viaServlet %></p>
  <br>
  <a href="<%= request.getContextPath() %>/user/input.jsp">入力画面へ戻る</a>
</body>
</html>