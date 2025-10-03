<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transfer Money - Abibo Banking</title>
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
                    <a href="/transfer" class="nav-link active">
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
                        <i class="fas fa-exchange-alt" style="color: var(--accent-color);"></i> Transfer Money
                    </h2>
                    <p class="card-subtitle">Send money to other accounts quickly and securely</p>
                </div>
                <div class="message message-info">
                    <i class="fas fa-info-circle"></i> Please enter valid details to transfer money between accounts.
                </div>
            </div>

            <!-- Transfer Form -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-paper-plane"></i> Transfer Form
                    </h3>
                </div>
                
                <form action="/checked" method="post" class="transfer-form">
                    <div class="form-group">
                        <label for="fromaccountno" class="form-label">
                            <i class="fas fa-user"></i> From Account Number
                        </label>
                        <input 
                            type="number" 
                            id="fromaccountno" 
                            name="fromaccountno" 
                            class="form-input" 
                            placeholder="Enter sender account number"
                            required
                            min="100000"
                            max="999999999999"
                        >
                    </div>

                    <div class="form-group">
                        <label for="toaccountno" class="form-label">
                            <i class="fas fa-user-friends"></i> To Account Number
                        </label>
                        <input 
                            type="number" 
                            id="toaccountno" 
                            name="toaccountno" 
                            class="form-input" 
                            placeholder="Enter recipient account number"
                            required
                            min="100000"
                            max="999999999999"
                        >
                    </div>

                    <div class="form-group">
                        <label for="amount" class="form-label">
                            <i class="fas fa-rupee-sign"></i> Transfer Amount
                        </label>
                        <input 
                            type="number" 
                            id="amount" 
                            name="amount" 
                            class="form-input" 
                            placeholder="Enter amount to transfer"
                            required
                            min="100"
                            step="0.01"
                        >
                    </div>

                    <div class="form-group">
                        <button type="submit" class="btn btn-primary btn-block">
                            <i class="fas fa-paper-plane"></i> Transfer Money
                        </button>
                    </div>
                </form>

                <!-- Security Notice -->
                <div class="message message-info" style="margin-top: 2rem;">
                    <i class="fas fa-shield-alt"></i>
                    <strong>Security Notice:</strong> All transfers are processed securely. Please verify account numbers before confirming.
                </div>
            </div>

            <!-- Transfer Guidelines -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-info-circle"></i> Transfer Guidelines
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 1rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-clock" style="font-size: 1.5rem; color: var(--info-color); margin-bottom: 0.5rem;"></i>
                        <h4 style="font-size: 1rem; margin-bottom: 0.5rem;">Instant Transfer</h4>
                        <p style="font-size: 0.875rem; color: var(--gray-600);">Transfers are processed instantly within our banking system</p>
                    </div>
                    <div style="text-align: center; padding: 1rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-shield-alt" style="font-size: 1.5rem; color: var(--success-color); margin-bottom: 0.5rem;"></i>
                        <h4 style="font-size: 1rem; margin-bottom: 0.5rem;">Secure Process</h4>
                        <p style="font-size: 0.875rem; color: var(--gray-600);">All transactions are encrypted and monitored for security</p>
                    </div>
                    <div style="text-align: center; padding: 1rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-check-circle" style="font-size: 1.5rem; color: var(--accent-color); margin-bottom: 0.5rem;"></i>
                        <h4 style="font-size: 1rem; margin-bottom: 0.5rem;">Easy Process</h4>
                        <p style="font-size: 0.875rem; color: var(--gray-600);">Simple form with clear instructions for hassle-free transfers</p>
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
                    <a href="/balance" class="btn btn-primary">
                        <i class="fas fa-wallet"></i> Check Balance
                    </a>
                    <a href="/deposit" class="btn btn-success">
                        <i class="fas fa-arrow-down"></i> Deposit Money
                    </a>
                    <a href="/withdraw" class="btn btn-warning">
                        <i class="fas fa-arrow-up"></i> Withdraw Money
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