// Modern Banking Application JavaScript

// IMMEDIATE NAVIGATION INIT - Runs immediately without waiting
(function() {
    const initNavNow = function() {
        const navToggle = document.querySelector('.nav-toggle');
        const navList = document.querySelector('.nav-list');
        
        if (navToggle && navList) {
            navToggle.onclick = function(e) {
                e.preventDefault();
                console.log('IMMEDIATE: Navigation clicked');
                
                const isActive = navList.classList.contains('active');
                const icon = navToggle.querySelector('i');
                
                if (isActive) {
                    navList.classList.remove('active');
                    icon.className = 'fas fa-bars';
                } else {
                    navList.classList.add('active');
                    icon.className = 'fas fa-times';
                }
            };
            console.log('IMMEDIATE: Navigation initialized');
        } else {
            // Try again in 100ms if elements not found
            setTimeout(initNavNow, 100);
        }
    };
    
    // Try to init immediately
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initNavNow);
    } else {
        initNavNow();
    }
})();

document.addEventListener('DOMContentLoaded', function() {
    // Initialize theme management
    initThemeToggle();
    
    // Initialize mobile navigation
    initMobileNav();
    
    // Initialize form enhancements
    initFormEnhancements();
    
    // Initialize animations
    initAnimations();
    
    // Initialize tooltips and help text
    initTooltips();
    
    // Add simple fallback for mobile nav
    setTimeout(initMobileNavFallback, 100);
    setTimeout(initMobileNavFallback, 500);
    setTimeout(initMobileNavFallback, 1000);
});

// Simple fallback navigation - ALWAYS WORKS
function initMobileNavFallback() {
    console.log('Running fallback navigation init');
    
    // Force find elements
    const navToggle = document.querySelector('.nav-toggle');
    const navList = document.querySelector('.nav-list');
    
    console.log('Found elements:', { navToggle, navList });
    
    if (navToggle && navList) {
        // Remove any existing listeners
        navToggle.removeAttribute('data-initialized');
        
        // Add multiple event types for maximum compatibility
        const toggleNav = function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            console.log('Navigation toggle clicked!');
            
            // Only toggle navigation on mobile (width <= 768px)
            if (window.innerWidth <= 768) {
                const isActive = navList.classList.contains('active');
                const icon = navToggle.querySelector('i');
                
                if (isActive) {
                    navList.classList.remove('active');
                    icon.className = 'fas fa-bars';
                    console.log('Navigation closed');
                } else {
                    navList.classList.add('active');
                    icon.className = 'fas fa-times';
                    console.log('Navigation opened');
                }
            } else {
                console.log('Desktop mode - toggle button is decorative only');
            }
        };
        
        // Add multiple event listeners for compatibility
        navToggle.addEventListener('click', toggleNav);
        navToggle.addEventListener('touchstart', toggleNav);
        navToggle.onclick = toggleNav;
        
        navToggle.setAttribute('data-initialized', 'true');
        console.log('Navigation toggle initialized successfully');
    } else {
        console.error('Navigation elements not found!');
    }
}

// Theme Management
function initThemeToggle() {
    const themeToggle = document.querySelector('.theme-toggle-btn');
    const body = document.body;
    
    // Initialize theme from localStorage or default to light
    const savedTheme = localStorage.getItem('theme') || 'light';
    body.setAttribute('data-theme', savedTheme);
    updateThemeIcon(savedTheme);
    
    // Theme toggle functionality
    if (themeToggle) {
        themeToggle.addEventListener('click', function() {
            const currentTheme = body.getAttribute('data-theme');
            const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
            
            body.setAttribute('data-theme', newTheme);
            localStorage.setItem('theme', newTheme);
            updateThemeIcon(newTheme);
            
            // Add a smooth transition effect
            body.style.transition = 'all 0.3s ease';
            setTimeout(() => {
                body.style.transition = '';
            }, 300);
        });
    }
    
    function updateThemeIcon(theme) {
        if (themeToggle) {
            const icon = themeToggle.querySelector('i');
            if (theme === 'dark') {
                icon.className = 'fas fa-sun sun-icon';
            } else {
                icon.className = 'fas fa-moon moon-icon';
            }
        }
    }
}

// Mobile Navigation
function initMobileNav() {
    const navToggle = document.querySelector('.nav-toggle');
    const navList = document.querySelector('.nav-list');
    
    console.log('Initializing mobile nav:', { navToggle, navList }); // Debug log
    
    if (navToggle && navList) {
        navToggle.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            console.log('Nav toggle clicked'); // Debug log
            navList.classList.toggle('active');
            
            const icon = navToggle.querySelector('i');
            if (navList.classList.contains('active')) {
                icon.className = 'fas fa-times';
                console.log('Nav opened'); // Debug log
            } else {
                icon.className = 'fas fa-bars';
                console.log('Nav closed'); // Debug log
            }
        });
        
        // Close mobile nav when clicking on a link
        const navLinks = document.querySelectorAll('.nav-link');
        navLinks.forEach(link => {
            link.addEventListener('click', function() {
                if (window.innerWidth <= 768) { // Only close on mobile
                    navList.classList.remove('active');
                    const icon = navToggle.querySelector('i');
                    icon.className = 'fas fa-bars';
                    console.log('Nav closed by link click'); // Debug log
                }
            });
        });
        
        // Close mobile nav when clicking outside
        document.addEventListener('click', function(e) {
            if (window.innerWidth <= 768 && 
                navList.classList.contains('active') &&
                !navToggle.contains(e.target) && 
                !navList.contains(e.target)) {
                navList.classList.remove('active');
                const icon = navToggle.querySelector('i');
                icon.className = 'fas fa-bars';
                console.log('Nav closed by outside click'); // Debug log
            }
        });
        
        // Handle window resize
        window.addEventListener('resize', function() {
            if (window.innerWidth > 768) {
                navList.classList.remove('active');
                const icon = navToggle.querySelector('i');
                icon.className = 'fas fa-bars';
            }
        });
    } else {
        console.error('Navigation elements not found:', { navToggle, navList });
    }
}

// Form Enhancements
function initFormEnhancements() {
    // Add floating labels
    const formInputs = document.querySelectorAll('.form-input');
    formInputs.forEach(input => {
        // Add focus/blur effects
        input.addEventListener('focus', function() {
            this.parentElement.classList.add('focused');
        });
        
        input.addEventListener('blur', function() {
            if (!this.value) {
                this.parentElement.classList.remove('focused');
            }
        });
        
        // Add input validation styling
        input.addEventListener('input', function() {
            if (this.checkValidity()) {
                this.classList.remove('invalid');
                this.classList.add('valid');
            } else {
                this.classList.remove('valid');
                this.classList.add('invalid');
            }
        });
    });
    
    // Form submission with loading states
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            const submitBtn = this.querySelector('input[type="submit"], button[type="submit"]');
            if (submitBtn) {
                const originalText = submitBtn.value || submitBtn.textContent;
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<span class="loading"></span> Processing...';
                
                // Re-enable after 3 seconds (in case of slow response)
                setTimeout(() => {
                    submitBtn.disabled = false;
                    submitBtn.value = originalText;
                    submitBtn.innerHTML = originalText;
                }, 3000);
            }
        });
    });
}

// Animations
function initAnimations() {
    // Fade in elements on scroll
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };
    
    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('fade-in');
            }
        });
    }, observerOptions);
    
    // Observe all cards and dashboard items
    const animatedElements = document.querySelectorAll('.card, .dashboard-card, .about-content');
    animatedElements.forEach(el => {
        observer.observe(el);
    });
}

// Tooltips and Help Text
function initTooltips() {
    // Add help text for form fields
    const helpTexts = {
        'accountno': 'Enter your account number (numbers only)',
        'amount': 'Enter the amount (numbers only, no currency symbols)',
        'password': 'Enter your secure password',
        'name': 'Enter your full name as registered',
        'fromaccountno': 'Enter the account number to transfer from',
        'toaccountno': 'Enter the account number to transfer to',
        'mobile_No': 'Enter your 10-digit mobile number',
        'address': 'Enter your complete address'
    };
    
    Object.keys(helpTexts).forEach(fieldName => {
        const input = document.querySelector(`input[name="${fieldName}"]`);
        if (input) {
            const helpDiv = document.createElement('div');
            helpDiv.className = 'help-text';
            helpDiv.textContent = helpTexts[fieldName];
            helpDiv.style.cssText = 'font-size: 0.75rem; color: #6b7280; margin-top: 0.25rem; display: none;';
            
            input.parentElement.appendChild(helpDiv);
            
            input.addEventListener('focus', function() {
                helpDiv.style.display = 'block';
            });
            
            input.addEventListener('blur', function() {
                helpDiv.style.display = 'none';
            });
        }
    });
}

// Utility Functions
function showNotification(message, type = 'info') {
    const notification = document.createElement('div');
    notification.className = `message message-${type}`;
    notification.textContent = message;
    notification.style.cssText = 'position: fixed; top: 20px; right: 20px; z-index: 1000; max-width: 300px;';
    
    document.body.appendChild(notification);
    
    // Auto remove after 5 seconds
    setTimeout(() => {
        notification.remove();
    }, 5000);
}

function formatCurrency(amount) {
    return new Intl.NumberFormat('en-IN', {
        style: 'currency',
        currency: 'INR'
    }).format(amount);
}

function validateForm(form) {
    const inputs = form.querySelectorAll('input[required]');
    let isValid = true;
    
    inputs.forEach(input => {
        if (!input.value.trim()) {
            input.classList.add('invalid');
            isValid = false;
        } else {
            input.classList.remove('invalid');
        }
    });
    
    return isValid;
}

// Smooth scrolling for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Add loading states to buttons
function addLoadingState(button, text = 'Loading...') {
    const originalText = button.textContent;
    button.disabled = true;
    button.innerHTML = `<span class="loading"></span> ${text}`;
    
    return function removeLoadingState() {
        button.disabled = false;
        button.textContent = originalText;
    };
}

// Enhanced form validation
function validateAccountNumber(accountNo) {
    return /^\d{6,12}$/.test(accountNo);
}

function validateAmount(amount) {
    return /^\d+(\.\d{1,2})?$/.test(amount) && parseFloat(amount) > 0;
}

function validateMobileNumber(mobile) {
    return /^\d{10}$/.test(mobile);
}

// Add real-time validation
document.addEventListener('input', function(e) {
    if (e.target.name === 'accountno') {
        if (!validateAccountNumber(e.target.value) && e.target.value.length > 0) {
            e.target.classList.add('invalid');
        } else {
            e.target.classList.remove('invalid');
        }
    }
    
    if (e.target.name === 'amount') {
        if (!validateAmount(e.target.value) && e.target.value.length > 0) {
            e.target.classList.add('invalid');
        } else {
            e.target.classList.remove('invalid');
        }
    }
    
    if (e.target.name === 'mobile_No') {
        if (!validateMobileNumber(e.target.value) && e.target.value.length > 0) {
            e.target.classList.add('invalid');
        } else {
            e.target.classList.remove('invalid');
        }
    }
});
