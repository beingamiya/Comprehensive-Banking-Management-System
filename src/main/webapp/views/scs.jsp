<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transfer Successful - Abibo Banking</title>
    <link rel="stylesheet" href="/static/css/banking-style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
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
                        Transfer Successful!
                    </h2>
                    <p class="card-subtitle">Your money has been transferred successfully</p>
                </div>
                
                <div class="message message-success" style="margin: 2rem 0;">
                    <i class="fas fa-info-circle"></i>
                    <strong>Success!</strong> Your transfer has been processed and both accounts have been updated.
                </div>

                <!-- Transfer Confirmation -->
                <div style="background: var(--gray-50); padding: 2rem; border-radius: var(--radius-lg); margin: 2rem 0;">
                    <h3 style="color: var(--primary-color); margin-bottom: 1.5rem;">
                        <i class="fas fa-exchange-alt"></i> Transfer Completed
                    </h3>
                    <div style="display: flex; align-items: center; justify-content: center; gap: 2rem; flex-wrap: wrap;">
                        <div style="text-align: center; padding: 1.5rem; background: var(--white); border-radius: var(--radius-md); box-shadow: var(--shadow-sm); min-width: 200px;">
                            <i class="fas fa-user" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                            <h4>From Account</h4>
                            <p style="font-size: 1.1rem; font-weight: 600; color: var(--primary-color);">${fromAccount}</p>
                        </div>
                        <div style="display: flex; align-items: center; font-size: 2rem; color: var(--success-color);">
                            <i class="fas fa-arrow-right"></i>
                        </div>
                        <div style="text-align: center; padding: 1.5rem; background: var(--white); border-radius: var(--radius-md); box-shadow: var(--shadow-sm); min-width: 200px;">
                            <i class="fas fa-user-check" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                            <h4>To Account</h4>
                            <p style="font-size: 1.1rem; font-weight: 600; color: var(--primary-color);">${toAccount}</p>
                        </div>
                    </div>
                    
                    <!-- Transfer Amount Display -->
                    <div style="text-align: center; margin-top: 2rem; padding: 1.5rem; background: var(--white); border-radius: var(--radius-md); border: 2px solid var(--success-color);">
                        <h4 style="color: var(--success-color); margin-bottom: 0.5rem;">Amount Transferred</h4>
                        <p style="font-size: 2rem; font-weight: 700; color: var(--success-color); margin: 0;">$${amount}</p>
                    </div>
                    
                    <!-- Remaining Balance Display -->
                    <c:if test="${not empty balance}">
                        <div style="text-align: center; margin-top: 1rem; padding: 1rem; background: var(--info-color); color: white; border-radius: var(--radius-md);">
                            <h5 style="margin-bottom: 0.5rem;">Your Remaining Balance</h5>
                            <p style="font-size: 1.5rem; font-weight: 600; margin: 0;">$${balance}</p>
                        </div>
                    </c:if>
                </div>

                <!-- Quick Actions -->
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-top: 2rem;">
                    <a href="/balance" class="btn btn-primary">
                        <i class="fas fa-wallet"></i> Check Balance
                    </a>
                    <a href="/transfer" class="btn btn-success">
                        <i class="fas fa-exchange-alt"></i> New Transfer
                    </a>
                    <a href="/deposit" class="btn btn-primary">
                        <i class="fas fa-arrow-down"></i> Make Deposit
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
                        <i class="fas fa-info-circle"></i> Transfer Information
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-shield-alt" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>Secure Transfer</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">All transfers are processed with advanced security protocols</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-bolt" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                        <h4>Instant Transfer</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Money is transferred instantly between accounts</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-receipt" style="font-size: 2rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>Transaction Record</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Complete transaction history maintained for your records</p>
                    </div>
                </div>
            </div>

            <!-- Security Notice -->
            <div class="card fade-in" style="border-left: 4px solid var(--info-color);">
                <div style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem;">
                    <i class="fas fa-info-circle" style="color: var(--info-color); font-size: 1.5rem;"></i>
                    <h4 style="margin: 0; color: var(--info-color);">Important Security Notice</h4>
                </div>
                <p style="color: var(--gray-600); margin: 0;">
                    For your security, please verify all transfer details. If you notice any unauthorized transactions, 
                    contact our customer service immediately. Keep your account information confidential and never share 
                    your login credentials with anyone.
                </p>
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