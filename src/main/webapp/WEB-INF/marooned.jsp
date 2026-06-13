<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Marooned! — Beidou's Treasure Hunt</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@400;600;700&family=Crimson+Text:ital,wght@0,400;0,600;1,400&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="/css/style.css" />
</head>
<body>

    <div class="map-bg">
        <img src="/images/map.png" alt="" />
    </div>

    <section class="marooned-modal show" id="maroonedPage">
        <div class="marooned-skull">☠</div>
        <h2>MAROONED!</h2>
        <p>
            Yer debts have swallowed ye whole. The crew has mutinied, the
            chest is bare, and ye are stranded on a deserted island with
            nothing but regret and crabs.
        </p>
        <p class="marooned-debt">Final balance: <strong>${coins} coins</strong></p>

        <form action="${pageContext.request.contextPath}/reset" method="post">
            <button type="submit">☠ Try Again, Fool ☠</button>
        </form>
    </section>

</body>
</html>