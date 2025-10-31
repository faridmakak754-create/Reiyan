<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Operation Successful - Student Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .success-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.1);
            padding: 50px 40px;
            text-align: center;
            max-width: 550px;
            width: 100%;
            animation: fadeInUp 0.6s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .success-icon {
            font-size: 100px;
            color: #2ecc71;
            margin-bottom: 25px;
            animation: scaleIn 0.8s ease-out, float 3s ease-in-out infinite;
        }

        @keyframes scaleIn {
            from {
                transform: scale(0);
                opacity: 0;
            }
            to {
                transform: scale(1);
                opacity: 1;
            }
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-10px);
            }
        }

        .checkmark {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: block;
            stroke-width: 5;
            stroke: #2ecc71;
            stroke-miterlimit: 10;
            margin: 0 auto;
            box-shadow: inset 0px 0px 0px #2ecc71;
            animation: fill .4s ease-in-out .4s forwards, scale .3s ease-in-out .9s both;
        }

        .checkmark-circle {
            stroke-dasharray: 166;
            stroke-dashoffset: 166;
            stroke-width: 5;
            stroke-miterlimit: 10;
            stroke: #2ecc71;
            fill: none;
            animation: stroke 0.6s cubic-bezier(0.65, 0, 0.45, 1) forwards;
        }

        .checkmark-check {
            transform-origin: 50% 50%;
            stroke-dasharray: 48;
            stroke-dashoffset: 48;
            animation: stroke 0.3s cubic-bezier(0.65, 0, 0.45, 1) 0.8s forwards;
        }

        @keyframes stroke {
            100% {
                stroke-dashoffset: 0;
            }
        }

        @keyframes scale {
            0%, 100% {
                transform: none;
            }
            50% {
                transform: scale3d(1.1, 1.1, 1);
            }
        }

        @keyframes fill {
            100% {
                box-shadow: inset 0px 0px 0px 40px #2ecc71;
            }
        }

        h1 {
            color: #2c3e50;
            margin-bottom: 15px;
            font-size: 32px;
            font-weight: 700;
        }

        .success-message {
            color: #7f8c8d;
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 35px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 12px;
            border-left: 4px solid #2ecc71;
        }

        .operation-details {
            background: #e8f5e8;
            color: #27ae60;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 30px;
            font-size: 14px;
            text-align: center;
        }

        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
            margin-bottom: 25px;
        }

        .btn {
            padding: 14px 30px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
            min-width: 140px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(79, 172, 254, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(46, 204, 113, 0.3);
        }

        .btn-success:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(46, 204, 113, 0.4);
        }

        .btn-secondary {
            background: #f1f2f6;
            color: #2c3e50;
            border: 2px solid #dfe4ea;
        }

        .btn-secondary:hover {
            background: #dfe4ea;
            transform: translateY(-3px);
        }

        .btn-icon {
            margin-right: 8px;
            font-size: 18px;
        }

        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            background: #ff4757;
            opacity: 0;
        }

        .quick-stats {
            display: flex;
            justify-content: space-around;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #ecf0f1;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 24px;
            font-weight: bold;
            color: #4facfe;
        }

        .stat-label {
            font-size: 14px;
            color: #7f8c8d;
        }

        /* Responsive design */
        @media (max-width: 600px) {
            .success-container {
                padding: 30px 20px;
                margin: 10px;
            }
            
            .button-group {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
                margin-bottom: 10px;
            }
            
            .quick-stats {
                flex-direction: column;
                gap: 15px;
            }
        }

        /* Operation-specific colors */
        .success-icon.insert { color: #4facfe; }
        .success-icon.delete { color: #e74c3c; }
        .success-icon.update { color: #f39c12; }
        .success-icon.read { color: #9b59b6; }

        .success-message.insert { border-left-color: #4facfe; background: #f0f8ff; }
        .success-message.delete { border-left-color: #e74c3c; background: #ffefef; }
        .success-message.update { border-left-color: #f39c12; background: #fffaf0; }
        .success-message.read { border-left-color: #9b59b6; background: #f8f0ff; }
    </style>
</head>
<body>
    <div class="success-container">
        <!-- Animated checkmark -->
        <svg class="checkmark" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 52 52">
            <circle class="checkmark-circle" cx="26" cy="26" r="25" fill="none"/>
            <path class="checkmark-check" fill="none" d="M14.1 27.2l7.1 7.2 16.7-16.8"/>
        </svg>

        <h1>Success!</h1>
        
        <div class="success-message ${not empty operation ? operation : ''}">
            <%
                String successMessage = request.getParameter("message");
                if (successMessage != null) {
                    out.println(java.net.URLDecoder.decode(successMessage, "UTF-8"));
                } else {
                    out.println("Operation completed successfully!");
                }
            %>
        </div>

        <div class="operation-details">
            <%
                String operationType = (String) request.getAttribute("operation");
                if (operationType != null) {
                    out.println("Operation: " + operationType.toUpperCase());
                }
                
                String studentId = request.getParameter("id");
                if (studentId != null) {
                    out.println(" | Student ID: " + studentId);
                }
            %>
        </div>

        <div class="button-group">
            <a href="javascript:history.back()" class="btn btn-primary">
                <span class="btn-icon">➕</span>Add Another
            </a>
            <a href="Datafetch" class="btn btn-success">
                <span class="btn-icon">👥</span>View All Students
            </a>
            <a href="index.jsp" class="btn btn-secondary">
                <span class="btn-icon">🏠</span>Home
            </a>
        </div>

        <div class="quick-stats">
            <div class="stat-item">
                <div class="stat-number" id="redirectTimer">30</div>
                <div class="stat-label">Seconds</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">✓</div>
                <div class="stat-label">Completed</div>
            </div>
        </div>
    </div>

    <script>
        // Auto-redirect after 5 seconds
        let timeLeft = 30;
        const redirectTimer = document.getElementById('redirectTimer');
        const timerInterval = setInterval(() => {
            timeLeft--;
            redirectTimer.textContent = timeLeft;
            
            if (timeLeft <= 0) {
                clearInterval(timerInterval);
                window.location.href = 'Datafetch'; // Redirect to student list
            }
        }, 1000);

        // Add confetti effect
        function createConfetti() {
            for (let i = 0; i < 30; i++) {
                setTimeout(() => {
                    const confetti = document.createElement('div');
                    confetti.className = 'confetti';
                    confetti.style.left = Math.random() * 100 + 'vw';
                    confetti.style.background = ['#4facfe', '#00f2fe', '#2ecc71', '#e74c3c', '#f39c12'][Math.floor(Math.random() * 5)];
                    confetti.style.animation = `confettiFall ${1 + Math.random() * 2}s ease-in forwards`;
                    document.body.appendChild(confetti);
                    
                    setTimeout(() => confetti.remove(), 3000);
                }, i * 100);
            }
        }

        // Add confetti animation to CSS
        const style = document.createElement('style');
        style.textContent = `
            @keyframes confettiFall {
                0% {
                    opacity: 1;
                    transform: translateY(-100px) rotate(0deg);
                }
                100% {
                    opacity: 0;
                    transform: translateY(100vh) rotate(360deg);
                }
            }
        `;
        document.head.appendChild(style);

        // Trigger confetti on page load
        window.addEventListener('load', createConfetti);
    </script>
</body>
</html>