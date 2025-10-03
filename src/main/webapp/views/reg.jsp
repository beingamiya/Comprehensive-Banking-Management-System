<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Account Registration - Abibo Banking</title>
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
                    <a href="/newaccount" class="nav-link active">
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
            <!-- Page Header -->
            <div class="card fade-in">
                <div class="card-header">
                    <h2 class="card-title">
                        <i class="fas fa-user-plus" style="color: var(--success-color);"></i> Open New Account
                    </h2>
                    <p class="card-subtitle">Create a new bank account with us and start your financial journey</p>
                </div>
                <div class="message message-info">
                    <i class="fas fa-info-circle"></i> Please enter correct details to create your new account.
                </div>
            </div>

            <!-- Registration Form -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-edit"></i> Account Registration Form
                    </h3>
                </div>
                
                <form action="/register" method="post" class="registration-form">
                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 1.5rem;">
                        <!-- Left Column -->
                        <div>
                            <div class="form-group">
                                <label for="accountno" class="form-label">
                                    <i class="fas fa-hashtag"></i> Account Number
                                </label>
                                <input 
                                    type="number" 
                                    id="accountno" 
                                    name="accountno" 
                                    class="form-input" 
                                    placeholder="Enter desired account number"
                                    required
                                    min="100000"
                                    max="999999999999"
                                >
                            </div>

                            <div class="form-group">
                                <label for="name" class="form-label">
                                    <i class="fas fa-user"></i> Full Name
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
                                    placeholder="Create a strong password"
                                    required
                                    minlength="4"
                                    maxlength="20"
                                >
                            </div>

                            <div class="form-group">
                                <label for="confirm_Psw" class="form-label">
                                    <i class="fas fa-lock"></i> Confirm Password
                                </label>
                                <input 
                                    type="password" 
                                    id="confirm_Psw" 
                                    name="confirm_Psw" 
                                    class="form-input" 
                                    placeholder="Confirm your password"
                                    required
                                    minlength="4"
                                    maxlength="20"
                                >
                            </div>
                        </div>

                        <!-- Right Column -->
                        <div>
                            <div class="form-group">
                                <label for="amount" class="form-label">
                                    <i class="fas fa-rupee-sign"></i> Initial Deposit Amount
                                </label>
                                <input 
                                    type="number" 
                                    id="amount" 
                                    name="amount" 
                                    class="form-input" 
                                    placeholder="Enter initial deposit (minimum ₹1000)"
                                    required
                                    min="1000"
                                    step="0.01"
                                >
                            </div>

                            <div class="form-group">
                                <label for="address" class="form-label">
                                    <i class="fas fa-map-marker-alt"></i> Address
                                </label>
                                <textarea 
                                    id="address" 
                                    name="address" 
                                    class="form-input" 
                                    placeholder="Enter your complete address"
                                    required
                                    rows="3"
                                    style="resize: vertical; min-height: 80px;"
                                ></textarea>
                            </div>

                            <div class="form-group">
                                <label for="mobile_No" class="form-label">
                                    <i class="fas fa-phone"></i> Mobile Number
                                </label>
                                <input 
                                    type="tel" 
                                    id="mobile_No" 
                                    name="mobile_No" 
                                    class="form-input" 
                                    placeholder="Enter 10-digit mobile number"
                                    required
                                    pattern="[0-9]{10}"
                                    minlength="10"
                                    maxlength="10"
                                >
                            </div>
                        </div>
                    </div>

                    <div class="form-group" style="margin-top: 2rem;">
                        <button type="submit" class="btn btn-success btn-block">
                            <i class="fas fa-user-plus"></i> Create Account
                        </button>
                    </div>
                 </form>

                <!-- Terms and Conditions -->
                <div class="message message-info" style="margin-top: 2rem;">
                    <i class="fas fa-shield-alt"></i>
                    <strong>Terms & Conditions:</strong> By creating an account, you agree to our terms of service. All information is encrypted and secure.
                </div>
            </div>

            <!-- Account Benefits -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-star"></i> Account Benefits
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-shield-alt" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>Secure Banking</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Bank-level security with encrypted transactions</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-mobile-alt" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                        <h4>Mobile Access</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Access your account from anywhere, anytime</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-headset" style="font-size: 2rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>24/7 Support</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Round-the-clock customer support</p>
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
            <p>&copy; ©️2024 Abibo Banking. All rights reserved.</p>
                </div>
    </footer>

    <script src="/static/js/banking-script.js"></script>
</body>
</html>