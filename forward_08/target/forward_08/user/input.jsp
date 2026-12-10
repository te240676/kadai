<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ボタン選択</title>
</head>
<body>
    <h2>ボタンを選択してください</h2>

    <form action="<%= request.getContextPath() %>/Servlet" method="post">
        <button type="submit" name="button" value="1">ボタン１</button>
        <button type="submit" name="button" value="2">ボタン２</button>
        <button type="submit" name="button" value="3">ボタン３</button>
        <button type="submit" name="button" value="4">ボタン４</button>
    </form>

</body>
</html>
