<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Paddlefoot – The Second CD</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>">
</head>
<body>
<main class="page">
    <section class="card">
        <h1>Paddlefoot – The Second CD</h1>
        <p class="subtle">Choose a track to download.</p>

        <table>
            <thead><tr><th>Song</th><th>Format</th></tr></thead>
            <tbody>
            <tr>
                <td>Neon</td>
                <td>
                    <c:url var="mp3" value="/sound/pf02/neon.mp3"/>
                    <a class="btn secondary" href="${mp3}">MP3</a>
                </td>
            </tr>
            <tr>
                <td>Tank</td>
                <td>
                    <c:url var="mp3" value="/sound/pf02/tank.mp3"/>
                    <a class="btn secondary" href="${mp3}">MP3</a>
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
