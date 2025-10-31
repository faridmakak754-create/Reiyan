<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>REIYAN INSTITUTE OF TECHNOLOGY - Excellence in IT Education</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    } 

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5f5f5;
      color: #333;
      line-height: 1.6;
      overflow-x: hidden;
    }

    /* Notification Panel */
    .notification-panel {
      background-color: #2c3e50;
      color: white;
      padding: 10px 20px;
      position: fixed;
      top: 0;
      left: 0;
      right: 0;
      z-index: 1000;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 2px 10px rgba(0,0,0,0.2);
      transform: translateY(-100%);
      transition: transform 0.4s ease;
    }
    
    .notification-panel.active {
      transform: translateY(0);
    }
    
    .notification-content {
      flex: 1;
    }
    
    .notification-close {
      background: none;
      border: none;
      color: white;
      font-size: 20px;
      cursor: pointer;
    }

    /* Navigation Bar - Tech Institute Theme */
    nav {
      background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
      padding: 15px 50px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      position: sticky;
      top: 0;
      z-index: 100;
      margin-top: 38px;
    }

    .logo-container {
      display: flex;
      align-items: center;
      gap: 15px;
    }
    
    .logo-img {
      height: 50px;
      width: auto;
    }

    .logo {
      color: white;
      font-size: 24px;
      font-weight: bold;
      text-transform: uppercase;
      letter-spacing: 1.5px;
      font-family: 'Playfair Display', serif;
      text-shadow: 1px 1px 3px rgba(0,0,0,0.3);
    }

    .nav-links {
      list-style: none;
      display: flex;
      gap: 30px;
      align-items: center;
    }

    .nav-links li a {
      color: white;
      text-decoration: none;
      font-size: 16px;
      transition: all 0.3s ease;
      padding: 8px 16px;
      border-radius: 5px;
      font-weight: 500;
    }

    .nav-links li a:hover {
      background-color: rgba(255, 255, 255, 0.2);
      transform: translateY(-2px);
    }

    .login-btn {
      background-color: #3498db;
      color: white;
      padding: 10px 20px;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      text-decoration: none;
      font-weight: 600;
    }

    .login-btn:hover {
      background-color: #2980b9;
      transform: translateY(-2px);
      box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    /* Institute Hero Section */
    .hero {
      background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), 
                  url('https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2071&q=80');
      background-size: cover;
      background-position: center;
      height: 80vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      color: white;
      padding: 0 20px;
      position: relative;
      animation: fadeIn 1.5s ease-in-out;
    }

    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

    .hero h1 {
      font-size: 3.5rem;
      margin-bottom: 20px;
      font-family: 'Playfair Display', serif;
      text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
      animation: slideUp 1s ease-out;
    }

    .hero p {
      font-size: 1.2rem;
      max-width: 800px;
      margin-bottom: 30px;
      animation: slideUp 1.2s ease-out;
    }

    @keyframes slideUp {
      from { 
        transform: translateY(50px);
        opacity: 0;
      }
      to { 
        transform: translateY(0);
        opacity: 1;
      }
    }

    .btn {
      background-color: #3498db;
      color: white;
      padding: 12px 30px;
      border: none;
      border-radius: 6px;
      font-size: 18px;
      cursor: pointer;
      transition: all 0.3s ease;
      text-decoration: none;
      font-weight: 600;
      animation: slideUp 1.4s ease-out;
    }

    .btn:hover {
      background-color: #2980b9;
      transform: translateY(-3px);
      box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    /* About Section */
    .about {
      padding: 80px 50px;
      max-width: 1200px;
      margin: 0 auto;
      text-align: center;
    }

    .about h2 {
      font-size: 2.5rem;
      margin-bottom: 30px;
      color: #2c3e50;
      font-family: 'Playfair Display', serif;
      position: relative;
      display: inline-block;
    }

    .about h2::after {
      content: '';
      position: absolute;
      width: 50%;
      height: 3px;
      background: linear-gradient(to right, #3498db, #2c3e50);
      bottom: -10px;
      left: 25%;
      border-radius: 3px;
    }

    .about p {
      font-size: 1.1rem;
      margin-bottom: 20px;
    }
    
    .director-message {
      background-color: white;
      border-radius: 10px;
      padding: 30px;
      margin: 40px 0;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      text-align: left;
      display: flex;
      gap: 30px;
      align-items: center;
    }
    
    .director-img {
      width: 150px;
      height: 150px;
      border-radius: 50%;
      overflow: hidden;
      flex-shrink: 0;
    }
    
    .director-img img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    
    .director-info h3 {
      color: #2c3e50;
      margin-bottom: 10px;
      font-size: 1.5rem;
    }
    
    .director-info p {
      font-style: italic;
      color: #666;
    }

    .features {
      display: flex;
      justify-content: space-around;
      flex-wrap: wrap;
      margin-top: 50px;
      gap: 30px;
    }

    .feature {
      flex: 1;
      min-width: 250px;
      padding: 30px;
      background-color: white;
      border-radius: 10px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.1);
      transition: all 0.3s ease;
    }

    .feature:hover {
      transform: translateY(-10px);
      box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    }

    .feature i {
      font-size: 2.5rem;
      color: #3498db;
      margin-bottom: 20px;
    }

    .feature h3 {
      font-size: 1.5rem;
      margin-bottom: 15px;
      color: #2c3e50;
    }

    /* Courses Section */
    .courses {
      padding: 80px 50px;
      background-color: #f9f9f9;
      text-align: center;
    }

    .courses h2 {
      font-size: 2.5rem;
      margin-bottom: 50px;
      color: #2c3e50;
      font-family: 'Playfair Display', serif;
      position: relative;
      display: inline-block;
    }

    .courses h2::after {
      content: '';
      position: absolute;
      width: 50%;
      height: 3px;
      background: linear-gradient(to right, #3498db, #2c3e50);
      bottom: -10px;
      left: 25%;
      border-radius: 3px;
    }

    .course-cards {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 30px;
      max-width: 1200px;
      margin: 0 auto;
    }

    .course-card {
      width: 350px;
      background-color: white;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      transition: all 0.3s ease;
    }

    .course-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 15px 30px rgba(0,0,0,0.15);
    }

    .course-img {
      height: 220px;
      overflow: hidden;
    }

    .course-img img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.5s ease;
    }

    .course-card:hover .course-img img {
      transform: scale(1.05);
    }

    .course-info {
      padding: 25px;
      text-align: left;
    }

    .course-info h3 {
      font-size: 1.5rem;
      margin-bottom: 10px;
      color: #2c3e50;
    }

    .course-info p {
      margin-bottom: 15px;
      color: #666;
    }

    .course-duration {
      font-size: 1.1rem;
      font-weight: bold;
      color: #3498db;
      margin-bottom: 20px;
      display: block;
    }

    .course-btn {
      background-color: #2c3e50;
      color: white;
      padding: 10px 20px;
      border: none;
      border-radius: 5px;
      font-size: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      text-decoration: none;
      display: inline-block;
    }

    .course-btn:hover {
      background-color: #1a2530;
      transform: translateY(-2px);
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    /* Testimonials Section */
    .testimonials {
      padding: 80px 50px;
      text-align: center;
      background: linear-gradient(rgba(0, 0, 0, 0.8), rgba(0, 0, 0, 0.8)), 
                  url('https://images.unsplash.com/photo-1522542550221-31fd19575a2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80');
      background-size: cover;
      background-attachment: fixed;
      color: white;
    }

    .testimonials h2 {
      font-size: 2.5rem;
      margin-bottom: 50px;
      font-family: 'Playfair Display', serif;
      position: relative;
      display: inline-block;
    }

    .testimonials h2::after {
      content: '';
      position: absolute;
      width: 50%;
      height: 3px;
      background: linear-gradient(to right, #3498db, white);
      bottom: -10px;
      left: 25%;
      border-radius: 3px;
    }

    .testimonial-cards {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 30px;
      max-width: 1200px;
      margin: 0 auto;
    }

    .testimonial-card {
      width: 350px;
      background-color: rgba(255, 255, 255, 0.1);
      border-radius: 10px;
      padding: 30px;
      backdrop-filter: blur(5px);
      border: 1px solid rgba(255, 255, 255, 0.2);
      transition: all 0.3s ease;
    }

    .testimonial-card:hover {
      transform: translateY(-10px);
      background-color: rgba(255, 255, 255, 0.15);
    }

    .testimonial-text {
      font-style: italic;
      margin-bottom: 20px;
      position: relative;
    }

    .testimonial-text::before,
    .testimonial-text::after {
      content: '"';
      font-size: 2rem;
      color: #3498db;
      opacity: 0.5;
    }

    .testimonial-text::before {
      position: absolute;
      left: -15px;
      top: -10px;
    }

    .testimonial-text::after {
      position: absolute;
      right: -15px;
      bottom: -20px;
    }

    .testimonial-author {
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .author-img {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      overflow: hidden;
      margin-right: 15px;
    }

    .author-img img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .author-info h4 {
      margin-bottom: 5px;
    }

    .author-info p {
      font-size: 0.9rem;
      opacity: 0.8;
    }

    /* Downloads Section */
    .downloads {
      padding: 80px 50px;
      background-color: white;
      text-align: center;
    }
    
    .downloads h2 {
      font-size: 2.5rem;
      margin-bottom: 50px;
      color: #2c3e50;
      font-family: 'Playfair Display', serif;
      position: relative;
      display: inline-block;
    }
    
    .downloads h2::after {
      content: '';
      position: absolute;
      width: 50%;
      height: 3px;
      background: linear-gradient(to right, #3498db, #2c3e50);
      bottom: -10px;
      left: 25%;
      border-radius: 3px;
    }
    
    .download-items {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 30px;
      max-width: 1200px;
      margin: 0 auto;
    }
    
    .download-item {
      width: 250px;
      background-color: #f9f9f9;
      border-radius: 10px;
      padding: 25px;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      transition: all 0.3s ease;
    }
    
    .download-item:hover {
      transform: translateY(-10px);
      box-shadow: 0 15px 30px rgba(0,0,0,0.15);
    }
    
    .download-item i {
      font-size: 3rem;
      color: #3498db;
      margin-bottom: 20px;
    }
    
    .download-item h3 {
      font-size: 1.3rem;
      margin-bottom: 15px;
      color: #2c3e50;
    }
    
    .download-btn {
      background-color: #2c3e50;
      color: white;
      padding: 8px 16px;
      border: none;
      border-radius: 5px;
      font-size: 14px;
      cursor: pointer;
      transition: all 0.3s ease;
      text-decoration: none;
      display: inline-block;
    }
    
    .download-btn:hover {
      background-color: #3498db;
      transform: translateY(-2px);
    }

    /* Footer */
    footer {
      background-color: #1a1a1a;
      color: white;
      padding: 60px 50px 30px;
    }

    .footer-content {
      display: flex;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 40px;
      max-width: 1200px;
      margin: 0 auto;
    }

    .footer-column {
      flex: 1;
      min-width: 250px;
    }

    .footer-column h3 {
      font-size: 1.3rem;
      margin-bottom: 20px;
      color: #3498db;
      font-family: 'Playfair Display', serif;
      position: relative;
      padding-bottom: 10px;
    }

    .footer-column h3::after {
      content: '';
      position: absolute;
      width: 40px;
      height: 2px;
      background-color: #3498db;
      bottom: 0;
      left: 0;
    }

    .footer-column p {
      margin-bottom: 15px;
      opacity: 0.8;
    }

    .footer-links {
      list-style: none;
    }

    .footer-links li {
      margin-bottom: 10px;
    }

    .footer-links a {
      color: white;
      text-decoration: none;
      opacity: 0.8;
      transition: all 0.3s ease;
      display: block;
    }

    .footer-links a:hover {
      opacity: 1;
      transform: translateX(5px);
      color: #3498db;
    }

    .social-links {
      display: flex;
      gap: 15px;
      margin-top: 20px;
    }

    .social-links a {
      color: white;
      background-color: rgba(255, 255, 255, 0.1);
      width: 40px;
      height: 40px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      jusfy-content: center;
      transition: all 0.3s ease;
    }

    .social-links a:hover {
      background-color: #3498db;
      transform: translateY(-3px);
    }

    /* Newsletter */
    .newsletter {
      margin-top: 20px;
    }

    .newsletter input {
      width: 100%;
      padding: 10px;
      margin-bottom: 10px;
      background-color: rgba(255, 255, 255, 0.1);
      border: 1px solid rgba(255, 255, 255, 0.2);
      border-radius: 5px;
      color: white;
    }

    .newsletter input::placeholder {
      color: rgba(255, 255, 255, 0.7);
    }

    .newsletter button {
      background-color: #3498db;
      color: white;
      border: none;
      padding: 10px 20px;
      border-radius: 5px;
      cursor: pointer;
      transition: all 0.3s ease;
      width: 100%;
    }

    .newsletter button:hover {
      background-color: #2980b9;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
      nav {
        flex-direction: column;
        align-items: flex-start;
        padding: 15px 30px;
        margin-top: 0;
      }

      .nav-links {
        flex-direction: column;
        width: 100%;
        gap: 10px;
        margin-top: 15px;
      }

      .hero h1 {
        font-size: 2.5rem;
      }

      .hero p {
        font-size: 1rem;
      }

      .about, .courses, .testimonials, .downloads {
        padding: 50px 20px;
      }
      
      .director-message {
        flex-direction: column;
        text-align: center;
      }

      .footer-content {
        flex-direction: column;
      }
      
      .notification-panel {
        position: relative;
        transform: translateY(0);
        margin-bottom: 0;
      }
    }

    /* Scroll to Top Button */
    .scroll-top {
      position: fixed;
      bottom: 30px;
      right: 30px;
      width: 50px;
      height: 50px;
      background-color: #3498db;
      color: white;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      transition: all 0.3s ease;
      opacity: 0;
      visibility: hidden;
      z-index: 99;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    .scroll-top.active {
      opacity: 1;
      visibility: visible;
    }

    .scroll-top:hover {
      background-color: #2980b9;
      transform: translateY(-3px);
    }
  </style>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>

  <div class="notification-panel" id="notificationPanel">
    <div class="notification-content">
      <strong>New Batch Starting Soon!</strong> - Enroll now for ADCA course with 20% discount. Limited seats available!
    </div>
    <button class="notification-close" id="notificationClose">
      <i class="fas fa-times"></i>
    </button>
  </div>

  <nav>
    <div class="logo-container">
      <img src="logo.jpeg" alt="Institute Logo" class="logo-img">
      <div class="logo">REIYAN INSTITUTE</div>
    </div>
    <ul class="nav-links">
      <li><a href="index.html">Home</a></li>
      <li><a href="#">Gallery</a></li>
      <li><a href="#">Academic</a></li>
      <li><a href="#">Admission</a></li>
      <li><a href="contact.html">Contact</a></li>
      <li><a class="login-btn" href="login.html">Login</a></li>
    </ul>
  </nav>

  <section class="hero">
    <h1>Empowering Future IT Professionals</h1>
    <p>REIYAN INSTITUTE OF TECHNOLOGY offers industry-relevant computer courses with hands-on training and certification to launch your IT career.</p>
    <a href="login.html" class="btn">Enroll Now</a>
  </section>

  <section class="about">
    <h2>Welcome to REIYAN INSTITUTE OF TECHNOLOGY</h2>
    <p>Established in 2023, Reiyan Institute of Technology has been a pioneer in computer education, offering cutting-edge courses in software development, data entry, accounting, and more. Our industry-experienced faculty and state-of-the-art labs provide the perfect environment for learning.</p>
    <p>With over 1 year of excellence in IT training, we take pride in shaping the next generation of technology professionals.</p>
    
    <div class="director-message">
      <div class="director-img">
        <img src="https://images.unsplash.com/photo-1560250097-0b93528c311a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Institute Director">
      </div>
      <div class="director-info">
        <h3>Message from Our Director</h3>
        <p>"At Reiyan Institute of Technology, our mission is to provide students with not only technical knowledge but also the confidence, creativity, and problem-solving mindset to thrive in today's fast-paced IT industry. We focus on practical, hands-on training and project-based learning so that every student becomes truly industry-ready."</p>
        <p>We believe education should be more than just theory. That's why our programs are designed to give students real-world exposure, career guidance, and professional development. Our goal is simple — to shape passionate learners into skilled IT professionals who can build a successful career or even become future entrepreneurs.</p>
        <p><strong>— Sir. Md Mujibur Rahman, Director</strong></p>
      </div>
    </div>
    
    <div class="features">
      <div class="feature">
        <i class="fas fa-laptop-code"></i>
        <h3>Industry-Relevant Curriculum</h3>
        <p>Courses designed in collaboration with industry experts to ensure you learn the most in-demand skills.</p>
      </div>
      <div class="feature">
        <i class="fas fa-chalkboard-teacher"></i>
        <h3>Expert Instructors</h3>
        <p>Learn from professionals with years of experience in the IT industry and passion for teaching.</p>
      </div>
      <div class="feature">
        <i class="fas fa-briefcase"></i>
        <h3>Placement Assistance</h3>
        <p>100% placement assistance with connections to top companies and organizations.</p>
      </div>
    </div>
  </section>

  <section class="courses">
    <h2>Our Courses</h2>
    <div class="course-cards">
      <div class="course-card">
        <div class="course-img">
          <img src="https://images.unsplash.com/photo-1542744173-8e7e53415bb0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="ADCA Course">
        </div>
        <div class="course-info">
          <h3>ADCA (Advanced Diploma in Computer Applications)</h3>
          <p>Comprehensive course covering advanced computer applications, programming, and software tools.</p>
          <span class="course-duration">12 Months | Practical Training</span>
          <a href="#" class="course-btn">Course Details</a>
        </div>
      </div>
      <div class="course-card">
        <div class="course-img">
          <img src="https://images.unsplash.com/photo-1551650975-87deedd944c3?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1974&q=80" alt="DCA Course">
        </div>
        <div class="course-info">
          <h3>DCA (Diploma in Computer Applications)</h3>
          <p>Foundation course covering basic to intermediate computer applications and office tools.</p>
          <span class="course-duration">6 Months | Hands-on Practice</span>
          <a href="#" class="course-btn">Course Details</a>
        </div>
      </div>
      <div class="course-card">
        <div class="course-img">
          <img src="https://images.unsplash.com/photo-1581094794329-c8112a89af12?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="CCC Course">
        </div>
        <div class="course-info">
          <h3>CCC (Course on Computer Concepts)</h3>
          <p>Basic computer literacy course covering fundamental concepts and applications.</p>
          <span class="course-duration">3 Months | Certification Program</span>
          <a href="#" class="course-btn">Course Details</a>
        </div>
      </div>
      <div class="course-card">
        <div class="course-img">
          <img src="https://images.unsplash.com/photo-1581092580497-e0d23cbdf1dc?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Tally Course">
        </div>
        <div class="course-info">
          <h3>Tally with GST</h3>
          <p>Specialized course in accounting software Tally with GST implementation and management.</p>
          <span class="course-duration">4 Months | Industry-focused</span>
          <a href="#" class="course-btn">Course Details</a>
        </div>
      </div>
    </div>
  </section>

  <section class="downloads">
    <h2>Download Resources</h2>
    <div class="download-items">
      <div class="download-item">
        <i class="fas fa-file-pdf"></i>
        <h3>Course Brochure</h3>
        <a href="#" class="download-btn">Download PDF</a>
      </div>
      <div class="download-item">
        <i class="fas fa-calendar-alt"></i>
        <h3>Academic Calendar</h3>
        <a href="#" class="download-btn">Download</a>
      </div>
      <div class="download-item">
        <i class="fas fa-tasks"></i>
        <h3>Syllabus</h3>
        <a href="#" class="download-btn">Download</a>
      </div>
      <div class="download-item">
        <i class="fas fa-clipboard-list"></i>
        <h3>Placement Report</h3>
        <a href="#" class="download-btn">Download</a>
      </div>
    </div>
  </section>

  <section class="testimonials">
    <h2>Student Success Stories</h2>
    <div class="testimonial-cards">
      <div class="testimonial-card">
        <div class="testimonial-text">
          The ADCA course at Reiyan Institute completely transformed my career. Within months of completing the course, I landed a job as a computer operator with a good salary.
        </div>
        <div class="testimonial-author">
          <div class="author-img">
            <img src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1974&q=80" alt="Priya Sharma">
          </div>
          <div class="author-info">
            <h4>Priya Sharma</h4>
            <p>Computer Operator at Tech Solutions</p>
          </div>
        </div>
      </div>
      <div class="testimonial-card">
        <div class="testimonial-text">
          The Tally course had the perfect balance of theory and practical application. The instructors were always available to help, and the projects were challenging yet rewarding.
        </div>
        <div class="testimonial-author">
          <div class="author-img">
            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1974&q=80" alt="Rahul Verma">
          </div>
          <div class="author-info">
            <h4>Rahul Verma</h4>
            <p>Accountant at Finance Firm</p>
          </div>
        </div>
      </div>
      <div class="testimonial-card">
        <div class="testimonial-text">
          As a career switcher, I was nervous about entering the IT field. Reiyan Institute's supportive environment and comprehensive curriculum gave me the confidence and skills to succeed.
        </div>
        <div class="testimonial-author">
          <div class="author-img">
            <img src="https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1976&q=80" alt="Neha Gupta">
          </div>
          <div class="author-info">
            <h4>Neha Gupta</h4>
            <p>Data Entry Operator at Corporation</p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <footer>
    <div class="footer-content">
      <div class="footer-column">
        <h3>About Reiyan Institute</h3>
        <p>Reiyan Institute of Technology is a premier computer training institute offering industry-relevant IT education with placement assistance.</p>
        <div class="social-links">
          <a href="#"><i class="fab fa-facebook-f"></i></a>
          <a href="#"><i class="fab fa-twitter"></i></a>
          <a href="#"><i class="fab fa-instagram"></i></a>
          <a href="#"><i class="fab fa-linkedin-in"></i></a>
        </div>
      </div>
      <div class="footer-column">
        <h3>Quick Links</h3>
        <ul class="footer-links">
          <li><a href="#">Home</a></li>
          <li><a href="#">Courses</a></li>
          <li><a href="#">Faculty</a></li>
          <li><a href="#">Placements</a></li>
          <li><a href="#">Download Brochure</a></li>
          <li><a href="#">Gallery</a></li>
        </ul>
      </div>
      <div class="footer-column">
        <h3>Contact Us</h3>
        <p><i class="fas fa-map-marker-alt"></i> Lilong Turel Ahanbi, Thoubal District- Manipur -795130</p>
        <p><i class="fas fa-phone"></i> +91 8119934105</p>
        <p><i class="fas fa-envelope"></i> info@reiyaninstitute.com</p>
        <div class="newsletter">
          <h3>Institute Newsletter</h3>
          <input type="email" placeholder="Your Email Address">
          <button type="submit">Subscribe</button>
        </div>
      </div>
    </div>
    <div class="footer-bottom">
      <p>&copy; 2023 REIYAN INSTITUTE OF TECHNOLOGY. All Rights Reserved. | Crafted with <i class="fas fa-heart"></i> by Reiyan Team</p>
    </div>
  </footer>

  <div class="scroll-top" id="scrollTop">
    <i class="fas fa-arrow-up"></i>
  </div>

  <script>
    // Notification Panel
    const notificationPanel = document.getElementById('notificationPanel');
    const notificationClose = document.getElementById('notificationClose');
    
    // Show notification after page loads
    window.addEventListener('load', () => {
      setTimeout(() => {
        notificationPanel.classList.add('active');
      }, 2000);
    });
    
    // Close notification
    notificationClose.addEventListener('click', () => {
      notificationPanel.classList.remove('active');
    });
    
    // Scroll to Top Functionality
    const scrollTop = document.getElementById('scrollTop');
    
    window.addEventListener('scroll', () => {
      if (window.pageYOffset > 300) {
        scrollTop.classList.add('active');
      } else {
        scrollTop.classList.remove('active');
      }
    });
    
    scrollTop.addEventListener('click', () => {
      window.scrollTo({
        top: 0,
        behavior: 'smooth'
      });
    });
  </script>
</body>
</html>