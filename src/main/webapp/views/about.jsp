<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Abibo Banking</title>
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
                    <a href="/about" class="nav-link active">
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
                        <i class="fas fa-info-circle" style="color: var(--accent-color);"></i> About Abibo Banking
                    </h2>
                    <p class="card-subtitle">Learn more about our mission, values, and commitment to financial excellence</p>
                </div>
                <div class="message message-info">
                    <i class="fas fa-info-circle"></i> Thank you for exploring our about section! Discover what makes Abibo Banking special.
                </div>
            </div>

            <!-- Company Overview -->
            <div class="about-content fade-in">
                <h3 style="color: var(--primary-color); margin-bottom: 1.5rem;">
                    <i class="fas fa-building"></i> Our Story
                </h3>
                <p>
                    Abibo Banking is a modern financial institution that combines traditional banking values with cutting-edge technology. 
                    We are committed to providing secure, reliable, and accessible banking services to individuals and businesses alike. 
                    Our mission is to make banking simple, transparent, and convenient for everyone.
                </p>
                <p>
                    A banking system is a network of financial institutions that offer services such as deposits, loans, investments, and payments. 
                    It operates under regulatory oversight, employs technology for transactions, and plays a crucial role in the global economy. 
                    Security measures, global interconnectedness, and efforts for financial inclusion are key aspects. 
                    The integration of financial technology (fintech) has further modernized banking services.
                </p>
            </div>

            <!-- Our Values -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-heart"></i> Our Core Values
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 2rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-shield-alt" style="font-size: 3rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>Security First</h4>
                        <p style="color: var(--gray-600);">We prioritize the security of your financial data and transactions with bank-level encryption and monitoring.</p>
                    </div>
                    <div style="text-align: center; padding: 2rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-handshake" style="font-size: 3rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                        <h4>Trust & Transparency</h4>
                        <p style="color: var(--gray-600);">We believe in building long-term relationships based on trust, honesty, and transparent communication.</p>
                    </div>
                    <div style="text-align: center; padding: 2rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-lightbulb" style="font-size: 3rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>Innovation</h4>
                        <p style="color: var(--gray-600);">We continuously innovate to provide you with the latest and most convenient banking solutions.</p>
                    </div>
                </div>
            </div>

            <!-- Services -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-cogs"></i> Our Services
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="padding: 1.5rem; border-left: 4px solid var(--success-color); background: var(--gray-50); border-radius: var(--radius-lg);">
                        <h4 style="color: var(--success-color); margin-bottom: 1rem;">
                            <i class="fas fa-arrow-down"></i> Deposits
                        </h4>
                        <p style="color: var(--gray-600);">Secure and instant money deposits with competitive interest rates and flexible terms.</p>
                    </div>
                    <div style="padding: 1.5rem; border-left: 4px solid var(--warning-color); background: var(--gray-50); border-radius: var(--radius-lg);">
                        <h4 style="color: var(--warning-color); margin-bottom: 1rem;">
                            <i class="fas fa-arrow-up"></i> Withdrawals
                        </h4>
                        <p style="color: var(--gray-600);">Convenient cash withdrawals with 24/7 access through our online platform.</p>
                    </div>
                    <div style="padding: 1.5rem; border-left: 4px solid var(--accent-color); background: var(--gray-50); border-radius: var(--radius-lg);">
                        <h4 style="color: var(--accent-color); margin-bottom: 1rem;">
                            <i class="fas fa-exchange-alt"></i> Transfers
                        </h4>
                        <p style="color: var(--gray-600);">Fast and secure money transfers between accounts with real-time processing.</p>
                    </div>
                    <div style="padding: 1.5rem; border-left: 4px solid var(--info-color); background: var(--gray-50); border-radius: var(--radius-lg);">
                        <h4 style="color: var(--info-color); margin-bottom: 1rem;">
                            <i class="fas fa-wallet"></i> Account Management
                        </h4>
                        <p style="color: var(--gray-600);">Complete account management with balance checking and transaction history.</p>
                    </div>
                </div>
            </div>

            <!-- Technology -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-laptop-code"></i> Technology & Security
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-lock" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>End-to-End Encryption</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">All data is encrypted using industry-standard protocols</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-mobile-alt" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                        <h4>Responsive Design</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Access your account from any device, anywhere</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem; background: var(--gray-50); border-radius: var(--radius-lg);">
                        <i class="fas fa-cloud" style="font-size: 2rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>Cloud Infrastructure</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Reliable cloud-based systems for 99.9% uptime</p>
                    </div>
                </div>
            </div>

            <!-- Contact Information -->
            <div class="card fade-in">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-phone"></i> Contact Us
                    </h3>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
                    <div style="text-align: center; padding: 1.5rem;">
                        <i class="fas fa-envelope" style="font-size: 2rem; color: var(--primary-color); margin-bottom: 1rem;"></i>
                        <h4>Email Support</h4>
                        <p style="color: var(--gray-600);">support@abibobanking.com</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem;">
                        <i class="fas fa-phone" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>Phone Support</h4>
                        <p style="color: var(--gray-600);">+1 (555) 123-4567</p>
                    </div>
                    <div style="text-align: center; padding: 1.5rem;">
                        <i class="fas fa-clock" style="font-size: 2rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>Business Hours</h4>
                        <p style="color: var(--gray-600);">24/7 Online Support</p>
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
                    <a href="/" class="btn btn-primary">
                        <i class="fas fa-home"></i> Dashboard
                    </a>
                    <a href="/newaccount" class="btn btn-success">
                        <i class="fas fa-user-plus"></i> Open Account
                    </a>
                    <a href="/balance" class="btn btn-primary">
                        <i class="fas fa-wallet"></i> Check Balance
                    </a>
                    <a href="/deposit" class="btn btn-success">
                        <i class="fas fa-arrow-down"></i> Deposit Money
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
