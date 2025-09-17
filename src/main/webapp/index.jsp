<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Music Store – Albums</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>">
</head>
<body>
<main class="page">
    <section class="card">
        <h1>List of Albums</h1>

        <c:choose>
            <c:when test="${not empty cookie.emailCookie.value and not empty cookie.firstNameCookie.value}">
                <p class="subtle">Welcome back,
                    <strong><c:out value='${cookie.firstNameCookie.value}'/></strong>.
                </p>
            </c:when>
            <c:otherwise>
                <p class="subtle">Please register to unlock downloads.</p>
            </c:otherwise>
        </c:choose>

        <div class="album-list">
            <c:url var="dl8601" value="/download"><c:param name="action" value="checkUser"/><c:param name="productCode" value="8601"/></c:url>
            <c:url var="dlpf01" value="/download"><c:param name="action" value="checkUser"/><c:param name="productCode" value="pf01"/></c:url>
            <c:url var="dlpf02" value="/download"><c:param name="action" value="checkUser"/><c:param name="productCode" value="pf02"/></c:url>
            <c:url var="dljr01" value="/download"><c:param name="action" value="checkUser"/><c:param name="productCode" value="jr01"/></c:url>

            <a href="${dl8601}">86 (the band) – True Life Songs and Pictures</a>
            <a href="${dlpf01}">Paddlefoot – The First CD</a>
            <a href="${dlpf02}">Paddlefoot – The Second CD</a>
            <a href="${dljr01}">Joe Rut – Genuine Wood Grained Finish</a>
        </div>

        <div class="mt-16">
            <c:url var="viewCookies" value="/download"><c:param name="action" value="viewCookies"/></c:url>
            <c:url var="delCookies" value="/download"><c:param name="action" value="deleteCookies"/></c:url>
            <a class="btn secondary" href="${viewCookies}">View cookies</a>
            <a class="btn secondary" href="${delCookies}">Delete cookies</a>
        </div>
    </section>
</main>
</body>
</html>
