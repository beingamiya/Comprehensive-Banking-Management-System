<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit Money - Abibo Banking</title>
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
                    <a href="/deposit" class="nav-link active">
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
                <!-- Theme Toggle inside Nav (icon only) -->
                <li class="nav-item">
                    <button class="theme-toggle-btn" aria-label="Toggle theme" title="Toggle theme" style="border: none; background: transparent; cursor: pointer;">
                        <i class="fas fa-moon moon-icon"></i>
                    </button>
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
                        <i class="fas fa-arrow-down" style="color: var(--success-color);"></i> Deposit Money
                    </h2>
                    <p class="card-subtitle">Add funds to your account securely and instantly</p>
                </div>
                <div class="message message-info">
                    <i class="fas fa-info-circle"></i> Please enter valid details to deposit money into your account.
                </div>
            </div>

            <!-- Deposit Form -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-credit-card"></i> Deposit Form
                    </h3>
                </div>
                
                <form action="/checking" method="post" class="deposit-form">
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
                        <label for="amount" class="form-label">
                            <i class="fas fa-rupee-sign"></i> Amount to Deposit
                        </label>
                        <input 
                            type="number" 
                            id="amount" 
                            name="amount" 
                            class="form-input" 
                            placeholder="Enter amount (minimum ₹100)"
                            required
                            min="100"
                            step="0.01"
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
                        <button type="submit" class="btn btn-success btn-block">
                            <i class="fas fa-arrow-down"></i> Deposit Money
                        </button>
                    </div>
    </form>

                <!-- Security Notice -->
                <div class="message message-info" style="margin-top: 2rem;">
                    <i class="fas fa-shield-alt"></i>
                    <strong>Security Notice:</strong> All transactions are encrypted and secure. Your password is required for verification.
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