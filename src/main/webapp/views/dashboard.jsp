
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Abibo Banking - Dashboard</title>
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
                    <a href="/" class="nav-link active">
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
            <!-- Welcome Message -->
            <div class="card fade-in">
                <div class="card-header">
                    <h2 class="card-title">
                        <i class="fas fa-handshake"></i> Welcome to Abibo Banking
                    </h2>
                    <p class="card-subtitle">Your secure and reliable banking solution</p>
                </div>
                <div class="message message-info">
                    <i class="fas fa-info-circle"></i> Thank you for visiting our banking platform! Choose from the services below to get started.
                </div>
            </div>

            <!-- Dashboard Grid -->
            <div class="dashboard-grid">
                <!-- New Account Card -->
                <div class="dashboard-card slide-in">
                    <div class="dashboard-card-icon">
                        <i class="fas fa-user-plus" style="color: var(--success-color);"></i>
                    </div>
                    <h3 class="dashboard-card-title">Open New Account</h3>
                    <p class="dashboard-card-description">Create a new bank account with us and start your financial journey</p>
                    <a href="/newaccount" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Get Started
                    </a>
                </div>

                <!-- Check Balance Card -->
                <div class="dashboard-card slide-in">
                    <div class="dashboard-card-icon">
                        <i class="fas fa-wallet" style="color: var(--info-color);"></i>
                    </div>
                    <h3 class="dashboard-card-title">Check Balance</h3>
                    <p class="dashboard-card-description">View your current account balance and transaction history</p>
                    <a href="/balance" class="btn btn-primary">
                        <i class="fas fa-eye"></i> View Balance
                    </a>
                </div>

                <!-- Deposit Card -->
                <div class="dashboard-card slide-in">
                    <div class="dashboard-card-icon">
                        <i class="fas fa-arrow-down" style="color: var(--success-color);"></i>
                    </div>
                    <h3 class="dashboard-card-title">Deposit Money</h3>
                    <p class="dashboard-card-description">Add funds to your account securely and instantly</p>
                    <a href="/deposit" class="btn btn-success">
                        <i class="fas fa-plus"></i> Deposit Now
                    </a>
                </div>

                <!-- Withdraw Card -->
                <div class="dashboard-card slide-in">
                    <div class="dashboard-card-icon">
                        <i class="fas fa-arrow-up" style="color: var(--warning-color);"></i>
                    </div>
                    <h3 class="dashboard-card-title">Withdraw Money</h3>
                    <p class="dashboard-card-description">Withdraw cash from your account at your convenience</p>
                    <a href="/withdraw" class="btn btn-warning">
                        <i class="fas fa-minus"></i> Withdraw
                    </a>
                </div>

                <!-- Transfer Card -->
                <div class="dashboard-card slide-in">
                    <div class="dashboard-card-icon">
                        <i class="fas fa-exchange-alt" style="color: var(--accent-color);"></i>
                    </div>
                    <h3 class="dashboard-card-title">Transfer Money</h3>
                    <p class="dashboard-card-description">Send money to other accounts quickly and securely</p>
                    <a href="/transfer" class="btn btn-primary">
                        <i class="fas fa-paper-plane"></i> Transfer
                    </a>
                </div>

                <!-- Close Account Card -->
                <div class="dashboard-card slide-in">
                    <div class="dashboard-card-icon">
                        <i class="fas fa-times-circle" style="color: var(--error-color);"></i>
                    </div>
                    <h3 class="dashboard-card-title">Close Account</h3>
                    <p class="dashboard-card-description">Close your account if you no longer need our services</p>
                    <a href="/closeacnt" class="btn btn-danger">
                        <i class="fas fa-times"></i> Close Account
                    </a>
                </div>
            </div>

            <!-- Features Section -->
            <div class="card fade-in">
                <div class="card-header">
                    <h2 class="card-title">
                        <i class="fas fa-star"></i> Why Choose Abibo Banking?
                    </h2>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 2rem; margin-top: 2rem;">
                    <div style="text-align: center;">
                        <i class="fas fa-shield-alt" style="font-size: 2rem; color: var(--success-color); margin-bottom: 1rem;"></i>
                        <h4>Secure Banking</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Your data and money are protected with bank-level security</p>
                    </div>
                    <div style="text-align: center;">
                        <i class="fas fa-clock" style="font-size: 2rem; color: var(--info-color); margin-bottom: 1rem;"></i>
                        <h4>24/7 Access</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Access your account anytime, anywhere with our online platform</p>
                    </div>
                    <div style="text-align: center;">
                        <i class="fas fa-mobile-alt" style="font-size: 2rem; color: var(--accent-color); margin-bottom: 1rem;"></i>
                        <h4>Mobile Friendly</h4>
                        <p style="color: var(--gray-600); font-size: 0.9rem;">Fully responsive design that works on all devices</p>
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
    
    <!-- EMERGENCY NAVIGATION FIX - Inline JavaScript -->
    <script>
        console.log('Emergency navigation script loading...');
        
        function forceInitNavigation() {
            const navToggle = document.querySelector('.nav-toggle');
            const navList = document.querySelector('.nav-list');
            
            console.log('Emergency init - Found elements:', { navToggle, navList });
            
            if (navToggle && navList) {
                // Remove any existing onclick handlers
                navToggle.onclick = null;
                
                // Add the click handler
                navToggle.addEventListener('click', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    
                    console.log('EMERGENCY CLICK: Navigation toggle activated!');
                    
                    // Only toggle on mobile
                    if (window.innerWidth <= 768) {
                        const isActive = navList.classList.contains('active');
                        const icon = this.querySelector('i');
                        
                        if (isActive) {
                            navList.classList.remove('active');
                            icon.className = 'fas fa-bars';
                            console.log('EMERGENCY: Navigation closed');
                        } else {
                            navList.classList.add('active');
                            icon.className = 'fas fa-times';
                            console.log('EMERGENCY: Navigation opened');
                        }
                    } else {
                        console.log('EMERGENCY: Desktop mode - button is decorative');
                    }
                });
                
                console.log('Emergency navigation handler attached successfully!');
                return true;
            }
            return false;
        }
        
        // Try multiple times to ensure it works
        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', function() {
                setTimeout(forceInitNavigation, 50);
                setTimeout(forceInitNavigation, 200);
                setTimeout(forceInitNavigation, 500);
            });
        } else {
            forceInitNavigation();
            setTimeout(forceInitNavigation, 50);
            setTimeout(forceInitNavigation, 200);
        }
        
        console.log('Emergency navigation script loaded.');
    </script>
</body>
</html>