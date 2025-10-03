<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit Successful - Abibo Banking</title>
    <link rel="stylesheet" href="/static/css/banking-style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <!-- Theme Toggle Button -->
    <div class="theme-toggle">
        <button class="theme-toggle-btn" aria-label="Toggle theme">
            <i class="fas fa-moon moon-icon"></i>
        </button>
    </div>

    <!-- Header Section -->
    <header class="header">
        <div class="header-content">
            <h1><i class="fas fa-university"></i> Abibo Banking</h1>
            <p class="header-subtitle">Your Trusted Financial Partner</p>
        </div>
    </header>

    <!-- Navigation -->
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
            </ul>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="main-content">
        <div class="container">
            <!-- Success Message -->
            <div class="card fade-in" style="text-align: center; max-width: 600px; margin: 2rem auto;">
                <div class="card-header">
                    <div style="font-size: 4rem; color: var(--success-color); margin-bottom: 1rem;">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h2 class="card-title" style="color: var(--success-color);">
                        Deposit Successful!
                    </h2>
                    <p class="card-subtitle">Your money has been deposited successfully</p>
                </div>
                
                <div class="message message-success" style="margin: 2rem 0;">
                    <i class="fas fa-info-circle"></i>
                    <strong>Success!</strong> Your deposit has been processed and your account balance has been updated.
                </div>

                <!-- Transaction Information -->
                <c:if test="${not empty balance}">
                    <div style="background: var(--gray-50); padding: 2rem; border-radius: var(--radius-lg); margin: 2rem 0;">
                        <h3 style="color: var(--primary-color); margin-bottom: 1.5rem;">
                            <i class="fas fa-receipt"></i> Transaction Details
                        </h3>
                        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.5rem;">
                            <div style="text-align: center; padding: 1.5rem; background: var(--white); border-radius: var(--radius-md); box-shadow: var(--shadow-sm);">
                                <i class="fas fa-hashtag" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                                <h4>Account Number</h4>
                                <p style="font-size: 1.2rem; font-weight: 600; color: var(--primary-color);">${banking.accountno}</p>
                            </div>
                            <div style="text-align: center; padding: 1.5rem; background: var(--white); border-radius: var(--radius-md); box-shadow: var(--shadow-sm);">
                                <i class="fas fa-dollar-sign" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                                <h4>Updated Balance</h4>
                                <p style="font-size: 1.5rem; font-weight: 700; color: var(--success-color);">$${balance}</p>
                            </div>
                        </div>
                    </div>
                </c:if>

                <!-- Quick Actions -->
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-top: 2rem;">
                    <a href="/balance" class="btn btn-primary">
                        <i class="fas fa-wallet"></i> Check Balance
                    </a>
                    <a href="/withdraw" class="btn btn-primary">
                        <i class="fas fa-arrow-up"></i> Withdraw Money
                    </a>
                    <a href="/transfer" class="btn btn-primary">
                        <i class="fas fa-exchange-alt"></i> Transfer Money
                    </a>
                    <a href="/" class="btn btn-primary">
                        <i class="fas fa-home"></i> Go to Dashboard
                    </a>
                </div>
            </div>

            <!-- Additional Information -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-piggy-bank"></i> Deposit Benefits
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-shield-alt" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>Secure Deposits</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Your deposits are protected with bank-level security</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-bolt" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                        <h4>Instant Processing</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Deposits are processed immediately and available right away</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-percentage" style="font-size: 2rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>Earn Interest</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Start earning competitive interest on your deposits</p>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer style="background: var(--gray-800); color: var(--white); text-align: center; padding: 2rem 0; margin-top: 4rem;">
        <div class="container">
            <p>&copy; 2024 Abibo Banking. All rights reserved. | Secure • Reliable • Trusted</p>
        </div>
    </footer>

    <script src="/static/js/banking-script.js"></script>
</body>
</html>