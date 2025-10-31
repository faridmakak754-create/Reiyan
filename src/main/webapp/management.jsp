<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*, java.util.*, p1.StudentInfo" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fee Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f5f7fb;
            color: #333;
            line-height: 1.6;
        }

        .container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background: linear-gradient(180deg, #4e73df 0%, #224abe 100%);
            color: white;
            padding: 20px 0;
            height: 100vh;
            position: fixed;
            overflow-y: auto;
        }

        .sidebar-header {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        }

        .sidebar-header h2 {
            font-size: 1.5rem;
            margin-bottom: 5px;
        }

        .sidebar-header p {
            font-size: 0.85rem;
            opacity: 0.8;
        }

        .sidebar-menu {
            list-style: none;
            padding: 20px 0;
        }

        .sidebar-menu li {
            padding: 12px 20px;
            border-left: 4px solid transparent;
            transition: all 0.3s;
        }

        .sidebar-menu li:hover {
            background: rgba(255, 255, 255, 0.1);
            border-left: 4px solid #fff;
        }

        .sidebar-menu li.active {
            background: rgba(255, 255, 255, 0.15);
            border-left: 4px solid #fff;
        }

        .sidebar-menu a {
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
        }

        .sidebar-menu i {
            margin-right: 10px;
            font-size: 1.1rem;
        }

        /* Main Content Styles */
        .main-content {
            flex: 1;
            margin-left: 250px;
            padding: 20px;
        }

        .header {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .welcome h1 {
            color: #4e73df;
            margin-bottom: 5px;
        }

        .welcome p {
            color: #858796;
        }

        .user-info {
            display: flex;
            align-items: center;
        }

        .user-info img {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            margin-right: 10px;
            object-fit: cover;
        }

        /* Card Styles */
        .card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
            padding: 20px;
        }

        .card-title {
            font-size: 1.2rem;
            color: #4e73df;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #e3e6f0;
        }

        /* Form Styles */
        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: #4e73df;
        }

        .search-input, select, input[type="text"], input[type="number"] {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #d1d3e2;
            border-radius: 4px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .search-input:focus, select:focus, input[type="text"]:focus, input[type="number"]:focus {
            border-color: #4e73df;
            outline: none;
        }

        .btn {
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            transition: background-color 0.3s;
        }

        .btn-primary {
            background: #4e73df;
            color: white;
        }

        .btn-primary:hover {
            background: #2e59d9;
        }

        .btn-success {
            background: #1cc88a;
            color: white;
        }

        .btn-success:hover {
            background: #17a673;
        }

        .btn-info {
            background: #36b9cc;
            color: white;
        }

        .btn-info:hover {
            background: #2c9faf;
        }

        .btn-secondary {
            background: #858796;
            color: white;
        }

        .btn-secondary:hover {
            background: #6c6e7e;
        }

        .btn-sm {
            padding: 6px 10px;
            font-size: 0.85rem;
        }

        /* Details Grid */
        .details-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 15px;
        }

        .detail-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #e3e6f0;
        }

        .detail-label {
            font-weight: 600;
            color: #5a5c69;
        }

        .detail-value {
            color: #858796;
        }

        /* Table Styles */
        .table-container {
            overflow-x: auto;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
        }

        .table th, .table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #e3e6f0;
        }

        .table th {
            background-color: #f8f9fc;
            color: #4e73df;
            font-weight: 600;
        }

        .table tr:hover {
            background-color: #f8f9fc;
        }

        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .status.paid {
            background: #e6f4ee;
            color: #1cc88a;
        }

        .status.unpaid {
            background: #fde8e8;
            color: #e74a3b;
        }

        /* Form Grid */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 15px;
        }

        /* Invoice Styles */
        .invoice-container {
            display: none;
            padding: 20px;
            border: 1px solid #ddd;
            margin: 20px 0;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .invoice-header {
            text-align: center;
            margin-bottom: 20px;
            border-bottom: 2px solid #4e73df;
            padding-bottom: 10px;
        }
        
        .invoice-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .invoice-items {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        
        .invoice-items th, .invoice-items td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }
        
        .invoice-items th {
            background-color: #f8f9fc;
        }
        
        .invoice-total {
            text-align: right;
            font-weight: bold;
            font-size: 18px;
            margin-top: 20px;
        }
        
        .payment-form {
            background: #f8f9fc;
            padding: 15px;
            border-radius: 5px;
            margin: 15px 0;
        }
        
        .payment-success {
            color: #1cc88a;
            font-weight: bold;
            margin: 10px 0;
            padding: 10px;
            background: #e6f4ee;
            border-radius: 4px;
        }

        .alert {
            padding: 12px 15px;
            border-radius: 4px;
            margin-bottom: 15px;
        }

        .alert-danger {
            background: #fde8e8;
            color: #e74a3b;
            border-left: 4px solid #e74a3b;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="sidebar-header">
                <h2>REIYAN INSTITUTE</h2>
                <p>Fee Management System</p>
            </div>
            <ul class="sidebar-menu">
                <li class="active"><a href="#"><i class="fas fa-home"></i> Dashboard</a></li>
                <li><a href="#"><i class="fas fa-user-graduate"></i> Students</a></li>
                <li><a href="#"><i class="fas fa-money-bill-wave"></i> Fees</a></li>
                <li><a href="#"><i class="fas fa-chart-bar"></i> Reports</a></li>
                <li><a href="#"><i class="fas fa-cog"></i> Settings</a></li>
                <li><a href="#"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <div class="header">
                <div class="welcome">
                    <h1>Fee Management</h1>
                    <p>Process payments and view transaction history</p>
                </div>
                <div class="user-info">
                    <img src="https://ui-avatars.com/api/?name=Admin+User&background=4e73df&color=fff" alt="Admin User">
                    <div>
                        <div>Admin User</div>
                        <small>Administrator</small>
                    </div>
                </div>
            </div>

            <!-- Search student -->
            <div class="card">
                <h3 class="card-title">Find Student</h3>
                <form method="get" action="fees.jsp">
                    <div class="form-group">
                        <input type="text" name="studentId" placeholder="Enter Student ID" required class="search-input">
                        <button type="submit" class="btn btn-primary" style="margin-top: 10px;"><i class="fas fa-search"></i> Search</button>
                    </div>
                </form>
            </div>

            <!-- Student Information -->
            <div class="card">
                <h3 class="card-title">Student Information</h3>
                <div class="details-grid">
                    <div class="detail-item">
                        <span class="detail-label">Student ID:</span>
                        <span class="detail-value">STU2023001</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Name:</span>
                        <span class="detail-value">John Smith</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Father's Name:</span>
                        <span class="detail-value">Robert Smith</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Course:</span>
                        <span class="detail-value">Computer Science</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Contact:</span>
                        <span class="detail-value">+1 555-1234</span>
                    </div>
                </div>
            </div>
            
            <!-- Fee Records -->
            <div class="card">
                <h3 class="card-title">Fee Records</h3>
                <div class="table-container">
                    <table class="table">
                        <tr>
                            <th>Month</th>
                            <th>Year</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Payment Date</th>
                            <th>Action</th>
                        </tr>
                        <tr>
                            <td>January</td>
                            <td>2023</td>
                            <td>₹12,500</td>
                            <td><span class="status paid">Paid</span></td>
                            <td>2023-01-15</td>
                            <td>
                                <button class="btn btn-sm btn-info view-receipt-btn" 
                                    data-month="January" 
                                    data-year="2023"
                                    data-amount="12500"
                                    data-date="2023-01-15">
                                    <i class="fas fa-receipt"></i> View Receipt
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>February</td>
                            <td>2023</td>
                            <td>₹12,500</td>
                            <td><span class="status paid">Paid</span></td>
                            <td>2023-02-12</td>
                            <td>
                                <button class="btn btn-sm btn-info view-receipt-btn" 
                                    data-month="February" 
                                    data-year="2023"
                                    data-amount="12500"
                                    data-date="2023-02-12">
                                    <i class="fas fa-receipt"></i> View Receipt
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>March</td>
                            <td>2023</td>
                            <td>₹12,500</td>
                            <td><span class="status unpaid">Unpaid</span></td>
                            <td>N/A</td>
                            <td>
                                <button class="btn btn-sm btn-success pay-fee-btn" 
                                    data-month="March" 
                                    data-year="2023"
                                    data-amount="12500">
                                    <i class="fas fa-money-bill-wave"></i> Pay Now
                                </button>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
            
            <!-- Payment Form (initially hidden) -->
            <div class="card payment-form" id="payment-form" style="display: none;">
                <h3 class="card-title">Process Payment</h3>
                <form method="post" action="fees.jsp">
                    <input type="hidden" name="studentId" value="STU2023001">
                    <input type="hidden" id="pay-month" name="payMonth">
                    <input type="hidden" id="pay-year" name="payYear">
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label>Month/Year</label>
                            <input type="text" id="display-period" readonly>
                        </div>
                        <div class="form-group">
                            <label>Amount</label>
                            <input type="text" id="display-amount" name="paymentAmount" readonly>
                        </div>
                        <div class="form-group">
                            <label for="paymentMethod">Payment Method *</label>
                            <select id="paymentMethod" name="paymentMethod" required>
                                <option value="">Select Method</option>
                                <option value="Cash">Cash</option>
                                <option value="Card">Card</option>
                                <option value="Bank Transfer">Bank Transfer</option>
                                <option value="UPI">UPI</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-success"><i class="fas fa-check"></i> Confirm Payment</button>
                        <button type="button" id="cancel-payment" class="btn btn-secondary">Cancel</button>
                    </div>
                </form>
            </div>
            
            <!-- Invoice Template (hidden until generated) -->
            <div class="invoice-container" id="invoice-container">
                <div class="invoice-header">
                    <h2>REIYAN EDUCATIONAL INSTITUTE</h2>
                    <p>123 Education Street, Knowledge City</p>
                    <p>Phone: +91 9876543210 | Email: info@reiyan.edu</p>
                </div>
                
                <div class="invoice-details">
                    <div>
                        <h3>Student Details</h3>
                        <p><strong>ID:</strong> <span id="inv-student-id">STU2023001</span></p>
                        <p><strong>Name:</strong> <span id="inv-student-name">John Smith</span></p>
                        <p><strong>Course:</strong> <span id="inv-student-course">Computer Science</span></p>
                    </div>
                    <div>
                        <h3>Invoice Details</h3>
                        <p><strong>Invoice #:</strong> <span id="inv-number">INV-2023-Jan-STU2023001</span></p>
                        <p><strong>Date:</strong> <span id="inv-date">15-Jan-2023</span></p>
                        <p><strong>Period:</strong> <span id="inv-period">January 2023</span></p>
                    </div>
                </div>
                
                <table class="invoice-items">
                    <tr>
                        <th>Description</th>
                        <th>Amount</th>
                    </tr>
                    <tr>
                        <td>Tuition Fee for <span id="inv-desc-period">January 2023</span></td>
                        <td>₹<span id="inv-amount">12,500.00</span></td>
                    </tr>
                    <tr>
                        <td><strong>Total</strong></td>
                        <td><strong>₹<span id="inv-total">12,500.00</span></strong></td>
                    </tr>
                </table>
                
                <div class="invoice-total">
                    Amount in Words: <span id="inv-amount-words">Twelve Thousand Five Hundred Rupees Only</span>
                </div>
                
                <div style="margin-top: 40px; text-align: right;">
                    <p>_________________________</p>
                    <p>Authorized Signature</p>
                </div>
                
                <div class="form-group" style="margin-top: 20px;">
                    <button class="btn btn-primary" onclick="window.print()"><i class="fas fa-print"></i> Print Invoice</button>
                    <button class="btn btn-secondary" onclick="document.getElementById('invoice-container').style.display='none'">Close</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Handle Pay Fee button clicks
            document.querySelectorAll('.pay-fee-btn').forEach(button => {
                button.addEventListener('click', function() {
                    const month = this.getAttribute('data-month');
                    const year = this.getAttribute('data-year');
                    const amount = this.getAttribute('data-amount');
                    
                    document.getElementById('pay-month').value = month;
                    document.getElementById('pay-year').value = year;
                    document.getElementById('display-amount').value = amount;
                    document.getElementById('display-period').value = month + ' ' + year;
                    
                    document.getElementById('payment-form').style.display = 'block';
                    
                    // Scroll to payment form
                    document.getElementById('payment-form').scrollIntoView({ behavior: 'smooth' });
                });
            });
            
            // Handle View Receipt button clicks
            document.querySelectorAll('.view-receipt-btn').forEach(button => {
                button.addEventListener('click', function() {
                    const month = this.getAttribute('data-month');
                    const year = this.getAttribute('data-year');
                    const amount = this.getAttribute('data-amount');
                    const date = this.getAttribute('data-date');
                    
                    // Generate a simple invoice number
                    const invoiceNumber = 'INV-' + year + month + '-' + 'STU2023001';
                    
                    // Populate invoice details
                    document.getElementById('inv-student-id').textContent = 'STU2023001';
                    document.getElementById('inv-student-name').textContent = 'John Smith';
                    document.getElementById('inv-student-course').textContent = 'Computer Science';
                    document.getElementById('inv-number').textContent = invoiceNumber;
                    document.getElementById('inv-date').textContent = new Date().toLocaleDateString();
                    document.getElementById('inv-period').textContent = month + ' ' + year;
                    document.getElementById('inv-desc-period').textContent = month + ' ' + year;
                    document.getElementById('inv-amount').textContent = amount;
                    document.getElementById('inv-total').textContent = amount;
                    document.getElementById('inv-amount-words').textContent = convertToWords(amount);
                    
                    // Show invoice
                    document.getElementById('invoice-container').style.display = 'block';
                    
                    // Scroll to invoice
                    document.getElementById('invoice-container').scrollIntoView({ behavior: 'smooth' });
                });
            });
            
            // Cancel payment button
            document.getElementById('cancel-payment')?.addEventListener('click', function() {
                document.getElementById('payment-form').style.display = 'none';
            });
            
            // Function to convert numbers to words for invoice
            function convertToWords(num) {
                // Simple implementation - you might want to use a more robust solution
                const units = ['', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine'];
                const teens = ['Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen', 'Nineteen'];
                const tens = ['', 'Ten', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety'];
                
                let n = parseFloat(num);
                if (n === 0) return 'Zero';
                
                let result = '';
                
                // Handle rupees part
                const rupees = Math.floor(n);
                if (rupees > 0) {
                    result += convertNumber(rupees) + ' Rupees';
                }
                
                // Handle paise part
                const paise = Math.round((n - rupees) * 100);
                if (paise > 0) {
                    if (result !== '') result += ' and ';
                    result += convertNumber(paise) + ' Paise';
                }
                
                return result + ' Only';
                
                function convertNumber(n) {
                    if (n < 10) return units[n];
                    if (n < 20) return teens[n - 10];
                    if (n < 100) return tens[Math.floor(n / 10)] + (n % 10 !== 0 ? ' ' + units[n % 10] : '');
                    if (n < 1000) return units[Math.floor(n / 100)] + ' Hundred' + (n % 100 !== 0 ? ' ' + convertNumber(n % 100) : '');
                    
                    // For larger numbers, you would continue with thousands, lakhs, etc.
                    return n.toString(); // Simplified for this example
                }
            }
        });
    </script>
</body>
</html>