<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>86 (the band) – True Life Songs and Pictures</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>">
</head>
<body>
<main class="page">
    <section class="card">
        <h1>86 (the band) – True Life Songs and Pictures</h1>
        <p class="subtle">Choose a track to download.</p>

        <c:choose>
            <c:when test="${not empty sessionScope.productCode}">
                <c:set var="code" value="${sessionScope.productCode}"/>
            </c:when>
            <c:otherwise>
                <c:set var="code" value="8601"/>
            </c:otherwise>
        </c:choose>

        <table>
            <thead>
            <tr><th>Song title</th><th>Audio format</th></tr>
            </thead>
            <tbody>
            <tr>
                <td>You Are a Star</td>
                <td>
                    <c:url var="mp3_star" value="/sound/${code}/star.mp3"/>
                    <a class="btn secondary" href="${mp3_star}">MP3</a>
                </td>
            </tr>
            <tr>
                <td>Don't Make No Difference</td>
                <td>
                    <c:url var="mp3_diff" value="/sound/${code}/no_difference.mp3"/>
                    <a class="btn secondary" href="${mp3_diff}">MP3</a>
                </td>
            </tr>
            </tbody>
        </table>

        <div class="mt-16">
            <a class="btn secondary" href="<c:url value='/'/>">← Back to albums</a>
        </div>
    </section>
</main>
</body>
</html>
