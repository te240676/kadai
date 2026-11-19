<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8" %>
<%@ page import="uranai.Uranai"%>
<%
Uranai uranai = new Uranai();
String luck = uranai.getLuck();
String today = uranai.getToday();
%>

<html>
<head>
<meta charset="UTF-8">
<title>スッキリ占い</title>
</head>
<body>
<p><%= today %>の運勢は「<%= luck %>」です</p>
</body>
</html>