<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Check Balance - Abibo Banking</title>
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
                    <a href="/balance" class="nav-link active">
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
            <!-- Page Header -->
            <div class="card fade-in">
                <div class="card-header">
                    <h2 class="card-title">
                        <i class="fas fa-wallet" style="color: var(--info-color);"></i> Check Account Balance
                    </h2>
                    <p class="card-subtitle">View your current account balance and transaction history</p>
                </div>
                <div class="message message-info">
                    <i class="fas fa-info-circle"></i> Please enter valid details to fetch your account balance.
                </div>
            </div>

            <!-- Balance Check Form -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-search"></i> Balance Inquiry Form
                    </h3>
                </div>
                
                <form action="/check" method="post" class="balance-form">
                    <div class="form-group">
                        <label for="accountno" class="form-label">
                            <i class="fas fa-hashtag"></i> Account Number
                        </label>
                        <input 
                            type="number" 
                            id="accountno" 
                            name="accountno" 
                            class="form-input" 
                            placeholder="Enter your account number"
                            required
                            min="100000"
                            max="999999999999"
                        >
                    </div>

                    <div class="form-group">
                        <label for="name" class="form-label">
                            <i class="fas fa-user"></i> Account Holder Name
                        </label>
                        <input 
                            type="text" 
                            id="name" 
                            name="name" 
                            class="form-input" 
                            placeholder="Enter your full name"
                            required
                            minlength="2"
                            maxlength="50"
                        >
                    </div>

                    <div class="form-group">
                        <label for="password" class="form-label">
                            <i class="fas fa-lock"></i> Password
                        </label>
                        <input 
                            type="password" 
                            id="password" 
                            name="password" 
                            class="form-input" 
                            placeholder="Enter your password"
                            required
                            minlength="4"
                        >
                    </div>

                    <div class="form-group">
                        <button type="submit" class="btn btn-primary btn-block">
                            <i class="fas fa-search"></i> Check Balance
                        </button>
                    </div>
                </form>

                <!-- Security Notice -->
                <div class="message message-info" style="margin-top: 2rem;">
                    <i class="fas fa-shield-alt"></i>
                    <strong>Security Notice:</strong> Your balance information is encrypted and secure. Only you can access your account details.
                </div>
            </div>

            <!-- Account Features -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-star"></i> Account Features
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-chart-line" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>Real-time Balance</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Get instant, up-to-date balance information</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-history" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                        <h4>Transaction History</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">View detailed transaction records</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-download" style="font-size: 2rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>Download Statements</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Download account statements anytime</p>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-bolt"></i> Quick Actions
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem;">
                    <a href="/deposit" class="btn btn-success">
                        <i class="fas fa-arrow-down"></i> Deposit Money
                    </a>
                    <a href="/withdraw" class="btn btn-warning">
                        <i class="fas fa-arrow-up"></i> Withdraw Money
                    </a>
                    <a href="/transfer" class="btn btn-primary">
                        <i class="fas fa-exchange-alt"></i> Transfer Money
                    </a>
                    <a href="/" class="btn btn-primary">
                        <i class="fas fa-home"></i> Back to Dashboard
                    </a>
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