<!DOCTYPE>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlet Tuan 7</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css" />
</head>
<body>
    <h1>List of albums</h1>

    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
    <c:if test="${cookie.firstNameCookie.value != null}">
        <p>Welcome back, <c:out value="${cookie.firstNameCookie.value}"/></p>
    </c:if>
    <p>
        <a href="download?action=checkUser&amp;productCode=8601">86 (the band) - True Life Songs and Pictures</a>
        <a href="download?action=checkUser&amp;productCode=pf01">Paddlefoot - The First CD</a>
        <a href="download?action=checkUser&amp;productCode=pf02">Paddlefoot - The Second CD</a>
        <a href="download?action=checkUser&amp;productCode=jr01">Joe Rut - Genuine Wood Grained Finish</a>
    </p>
</body>
</html>