<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Joe Rut – Genuine Wood Grained Finish</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>">
</head>
<body>
<main class="page">
    <section class="card">
        <h1>Joe Rut – Genuine Wood Grained Finish</h1>
        <p class="subtle">Choose a track to download.</p>

        <!-- Lấy productCode từ session nếu có, mặc định jr01 -->
        <c:choose>
            <c:when test="${not empty sessionScope.productCode}">
                <c:set var="code" value="${sessionScope.productCode}"/>
            </c:when>
            <c:otherwise>
                <c:set var="code" value="jr01"/>
            </c:otherwise>
        </c:choose>

        <table>
            <thead>
            <tr>
                <th>Song title</th>
                <th>Audio format</th>
            </tr>
            </thead>
            <tbody>
            <tr>
                <td>Filter</td>
                <td>
                    <c:url var="mp3_filter" value="/sound/${code}/filter.mp3"/>
                    <a class="btn secondary" href="${mp3_filter}">MP3</a>
                </td>
            </tr>
            <tr>
                <td>So Long Lazy Ray</td>
                <td>
                    <c:url var="mp3_solong" value="/sound/${code}/so_long.mp3"/>
                    <a class="btn secondary" href="${mp3_solong}">MP3</a>
                </td>
            </tr>
            </tbody>
        </table>

        <div class="mt-16">
            <a class="btn secondary" href="<c:url value='/'/>">← Back to albums</a>
            <c:url var="viewCookies" value="/download"><c:param name="action" value="viewCookies"/></c:url>
            <a class="btn secondary" href="${viewCookies}">View cookies</a>
        </div>
    </section>
</main>
</body>
</html>
