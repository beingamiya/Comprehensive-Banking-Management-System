<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OTP Verification - Abibo Banking</title>
    <link rel="stylesheet" href="/static/css/banking-style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <header class="header">
        <div class="header-content">
            <h1><i class="fas fa-university"></i> Abibo Banking</h1>
            <p class="header-subtitle">Verify OTP to continue</p>
        </div>
    </header>

    <main class="main-content">
        <div class="container">
            <div class="card fade-in">
                <div class="card-header">
                    <h2 class="card-title"><i class="fas fa-shield-alt"></i> OTP Verification</h2>
                </div>
                <div class="card-body">
                    <div class="message message-info" style="margin-bottom: 1rem;">
                        <i class="fas fa-info-circle"></i>
                        Enter the 6-digit OTP shown below.
                    </div>
                    <!-- Visible OTP display for on-page flow -->
                    <div class="message message-warning" style="margin-bottom: 1rem; display: flex; align-items: center; justify-content: space-between;">
                        <div style="display:flex; align-items:center; gap:.75rem;">
                            <i class="fas fa-key"></i>
                            <strong>OTP:</strong>
                            <span id="otpValue" style="font-size:1.25rem; letter-spacing: .25rem; font-weight:700; color: var(--text-primary);">${otpDemo}</span>
                        </div>
                        <button type="button" class="btn btn-secondary" onclick="copyOtp()"><i class="fas fa-copy"></i> Copy</button>
                    </div>
                    <form action="/otp/verify" method="post">
                        <input type="hidden" name="action" value="${action}">
                        <input type="hidden" name="payload" value="${payload}">
                        <div class="form-group">
                            <label class="form-label" for="otp"><i class="fas fa-key"></i> One Time Password</label>
                            <input id="otp" name="otp" class="form-input" placeholder="Enter 6-digit OTP" pattern="\d{6}" required>
                        </div>
                        <div class="form-group">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-check"></i> Verify & Continue
                            </button>
                        </div>
                    </form>
                    <form action="/otp/resend" method="post" style="margin-top: .5rem;">
                        <input type="hidden" name="action" value="${action}">
                        <input type="hidden" name="payload" value="${payload}">
                        <button type="submit" class="btn btn-secondary">
                            <i class="fas fa-paper-plane"></i> Resend OTP
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </main>
    <script src="/static/js/banking-script.js"></script>
    <script>
        function copyOtp(){
            var el = document.getElementById('otpValue');
            if(!el) return;
            var text = el.textContent || '';
            navigator.clipboard && navigator.clipboard.writeText(text).then(function(){}).catch(function(){});
            var input = document.getElementById('otp');
            if(input && text){ input.value = text; }
        }
    </script>
</body>
</html>


