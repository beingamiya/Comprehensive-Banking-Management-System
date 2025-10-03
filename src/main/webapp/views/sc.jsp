<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Account Deleted - Abibo Banking</title>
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
                    <a href="/closeacnt" class="nav-link active">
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
            <!-- Account Deletion Success Message -->
            <div class="card fade-in" style="text-align: center; max-width: 600px; margin: 2rem auto;">
                <div class="card-header">
                    <div style="font-size: 4rem; color: var(--warning-color); margin-bottom: 1rem;">
                        <i class="fas fa-user-times"></i>
                    </div>
                    <h2 class="card-title" style="color: var(--warning-color);">
                        Account Deleted Successfully
                    </h2>
                    <p class="card-subtitle">We're sorry to see you go!</p>
                </div>
                
                <div class="message message-warning" style="margin: 2rem 0;">
                    <i class="fas fa-exclamation-triangle"></i>
                    <strong>Account Closed!</strong> Your account has been permanently deleted from our system.
                </div>

                <!-- Farewell Message -->
                <div style="background: var(--gray-50); padding: 2rem; border-radius: var(--radius-lg); margin: 2rem 0;">
                    <h3 style="color: var(--primary-color); margin-bottom: 1.5rem;">
                        <i class="fas fa-heart"></i> Thank You for Banking with Us
                    </h3>
                    <p style="color: var(--text-secondary); font-size: 1.1rem; line-height: 1.6; margin-bottom: 1.5rem;">
                        We appreciate the trust you placed in Abibo Banking. While we're sad to see you leave, 
                        we respect your decision. If you ever decide to return, we'll be here to welcome you back.
                    </p>
                    
                    <!-- What Happens Next -->
                    <div style="background: var(--white); padding: 1.5rem; border-radius: var(--radius-md); margin-top: 1.5rem;">
                        <h4 style="color: var(--info-color); margin-bottom: 1rem;">
                            <i class="fas fa-info-circle"></i> What Happens Next?
                        </h4>
                        <ul style="text-align: left; color: var(--text-secondary); line-height: 1.8;">
                            <li>Your account data has been permanently removed</li>
                            <li>All associated services have been terminated</li>
                            <li>You will no longer receive communications from us</li>
                            <li>Any remaining balance would have been processed as per policy</li>
                        </ul>
                    </div>
                </div>

                <!-- Quick Actions -->
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-top: 2rem;">
                    <a href="/newaccount" class="btn btn-primary">
                        <i class="fas fa-user-plus"></i> Create New Account
                    </a>
                    <a href="/about" class="btn btn-secondary">
                        <i class="fas fa-info-circle"></i> Learn About Us
                    </a>
                    <a href="/" class="btn btn-primary">
                        <i class="fas fa-home"></i> Go to Homepage
                    </a>
                </div>
            </div>

            <!-- Feedback Section -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-comment"></i> We Value Your Feedback
                    </h3>
                </div>
                <div style="padding: 2rem; text-align: center;">
                    <p style="color: var(--text-secondary); font-size: 1.1rem; margin-bottom: 1.5rem;">
                        Your experience matters to us. If you have a moment, we'd appreciate any feedback 
                        about your time with Abibo Banking to help us improve our services.
                    </p>
                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem;">
                        <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                            <i class="fas fa-star" style="font-size: 2rem; color: var(--warning-color); margin-bottom: 1rem;"></i>
                            <h4>Rate Our Service</h4>
                            <p style="color: var(--gray-600); font-size: 0.9rem;">Help others by sharing your experience</p>
                        </div>
                        <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                            <i class="fas fa-envelope" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                            <h4>Contact Support</h4>
                            <p style="color: var(--gray-600); font-size: 0.9rem;">Questions about your account closure?</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Return Information -->
            <div class="card fade-in" style="border-left: 4px solid var(--success-color);">
                <div style="padding: 2rem;">
                    <div style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem;">
                        <i class="fas fa-undo-alt" style="color: var(--success-color); font-size: 1.5rem;"></i>
                        <h4 style="margin: 0; color: var(--success-color);">Want to Return?</h4>
                    </div>
                    <p style="color: var(--gray-600); margin: 0;">
                        If you change your mind in the future, you're always welcome to create a new account with us. 
                        We'll be happy to serve you again with the same commitment to excellence and security.
                    </p>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer style="background: var(--gray-800); color: var(--white); text-align: center; padding: 2rem 0; margin-top: 4rem;">
        <div class="container">
            <p>&copy; 2024 Abibo Banking. All rights reserved. | Thank you for choosing us</p>
        </div>
    </footer>

    <script src="/static/js/banking-script.js"></script>
</body>
</html>