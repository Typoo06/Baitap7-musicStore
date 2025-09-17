<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Register – Music Store</title>
    <link rel="stylesheet" href="<c:url value='/styles/main.css'/>">
</head>
<body>
<main class="page">
    <section class="card">
        <h1>Register</h1>
        <p class="subtle">Enter your info to unlock the downloads.</p>

        <form class="form" action="<c:url value='/download'/>" method="post">
            <input type="hidden" name="action" value="registerUser">
            <label for="firstName">First name</label>
            <input id="firstName" name="firstName" type="text" placeholder="Jane" required>

            <label for="lastName">Last name</label>
            <input id="lastName" name="lastName" type="text" placeholder="Doe" required>

            <label for="email">Email</label>
            <input id="email" name="email" type="email" placeholder="you@example.com" required>

            <div class="buttons">
                <button class="btn" type="submit">Register</button>
                <a class="btn secondary" href="<c:url value='/'/>">Cancel</a>
            </div>
        </form>
    </section>
</main>
</body>
</html>
