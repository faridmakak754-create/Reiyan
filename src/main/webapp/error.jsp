<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Operation Failed - Student Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .error-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 40px;
            text-align: center;
            max-width: 500px;
            width: 100%;
            animation: slideUp 0.5s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .error-icon {
            font-size: 80px;
            color: #ff4757;
            margin-bottom: 20px;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-10px);
            }
            60% {
                transform: translateY(-5px);
            }
        }

        h1 {
            color: #2c3e50;
            margin-bottom: 15px;
            font-size: 28px;
        }

        .error-message {
            color: #7f8c8d;
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 30px;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
            border-left: 4px solid #ff4757;
        }

        .error-details {
            background: #ffeaea;
            color: #ff4757;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
            font-size: 14px;
            text-align: left;
            max-height: 150px;
            overflow-y: auto;
            display: none; /* Hide by default, show for debugging */
        }

        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .btn-secondary {
            background: #f1f2f6;
            color: #2c3e50;
            border: 2px solid #dfe4ea;
        }

        .btn-secondary:hover {
            background: #dfe4ea;
            transform: translateY(-2px);
        }

        .btn-danger {
            background: #ff4757;
            color: white;
        }

        .btn-danger:hover {
            background: #ff3742;
            transform: translateY(-2px);
        }

        .support-text {
            margin-top: 25px;
            color: #7f8c8d;
            font-size: 14px;
        }

        .support-text a {
            color: #667eea;
            text-decoration: none;
        }

        .support-text a:hover {
            text-decoration: underline;
        }

        /* Responsive design */
        @media (max-width: 600px) {
            .error-container {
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
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">⚠️</div>
        <h1>Operation Failed</h1>
        
        <div class="error-message">
            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {
                    out.println(errorMessage);
                } else {
                    out.println("An unexpected error occurred while processing your request.");
                }
            %>
        </div>

        <!-- Optional: Show detailed error for debugging -->
        <% if (exception != null) { %>
        <div class="error-details" id="errorDetails">
            <strong>Technical Details:</strong><br>
            <%= exception.getMessage() %>
        </div>
        <% } %>

        <div class="button-group">
            <a href="javascript:history.back()" class="btn btn-secondary">← Go Back</a>
            <a href="dashboard.jsp" class="btn btn-primary">🏠 Home Page</a>
            <a href="javascript:location.reload()" class="btn btn-danger">🔄 Try Again</a>
        </div>

        <div class="support-text">
            Need help? Contact <a href="mailto:support@studentmanagement.com">support@studentmanagement.com</a>
        </div>

        <!-- Toggle error details visibility -->
        <% if (exception != null) { %>
        <script>
            function toggleErrorDetails() {
                const details = document.getElementById('errorDetails');
                details.style.display = details.style.display === 'none' ? 'block' : 'none';
            }
            
            // Add click to show details
            document.querySelector('.error-message').addEventListener('click', toggleErrorDetails);
        </script>
        <% } %>
    </div>
</body>
</html>