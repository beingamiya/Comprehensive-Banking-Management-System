<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Operation Failed - Abibo Banking</title>
<link rel="stylesheet" href="/static/css/banking-style.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<script>
        <c:choose>
            <c:when test="${not empty errorMessage}">
                alert("${errorMessage}");
            </c:when>
            <c:otherwise>
                alert("Sorry Account Not Found");
            </c:otherwise>
        </c:choose>
    </script>
      <style>
        *{
    margin: 0;
    padding: 0;
    font-family: cursive;
}
</style> 
</head>
<center>
<body style="background-color: cadetblue;">
<c:choose>
    <c:when test="${not empty errorMessage}">
        <h1 style="background-color: darkslategrey;">TRANSFER FAILED!</h1><br>
        <p style="background-color: coral; cursor: pointer;">Error: ${errorMessage}</p><br>
        <p style="background-color: lightblue; cursor: pointer;">Please check account numbers and try again!</p><br>
    </c:when>
    <c:otherwise>
        <h1 style="background-color: darkslategrey;">YOUR DATA IS NOT AVAILABLE(Sorry)!</h1><br>
        <p style="background-color: coral; cursor: pointer;">Want To Create Your Account Go to NewAccount Page!</p><br>
    </c:otherwise>
</c:choose>
 
        <!-- Glass-style Navigation (same as dashboard) -->
        <nav class="nav">
            <div class="nav-container">
                <button class="nav-toggle" aria-label="Toggle navigation">
                    <i class="fas fa-bars"></i>
                </button>
                <ul class="nav-list">
                    <li class="nav-item">
                        <a href="/" class="nav-link">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/newaccount" class="nav-link">
                            <i class="fas fa-user-plus"></i> New Account
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/balance" class="nav-link">
                            <i class="fas fa-wallet"></i> Check Balance
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/deposit" class="nav-link">
                            <i class="fas fa-arrow-down"></i> Deposit
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/withdraw" class="nav-link">
                            <i class="fas fa-arrow-up"></i> Withdraw
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/transfer" class="nav-link">
                            <i class="fas fa-exchange-alt"></i> Transfer
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/closeacnt" class="nav-link">
                            <i class="fas fa-times-circle"></i> Close Account
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/about" class="nav-link">
                            <i class="fas fa-info-circle"></i> About
                        </a>
                    </li>
                    <li class="nav-item">
                        <button class="theme-toggle-btn" aria-label="Toggle theme" title="Toggle theme" style="border: none; background: transparent; cursor: pointer;">
                            <i class="fas fa-moon moon-icon"></i>
                        </button>
                    </li>
                </ul>
            </div>
        </nav>
    </center>
    <script src="/static/js/banking-script.js"></script>
</body>
</html>