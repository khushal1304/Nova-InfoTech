<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Thank You!</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap');

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      height: 100vh;
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #667eea, #764ba2);
      display: flex;
      justify-content: center;
      align-items: center;
      color: white;
    }

    .thankyou-box {
      text-align: center;
      background: rgba(255, 255, 255, 0.1);
      padding: 40px 60px;
      border-radius: 16px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
      backdrop-filter: blur(10px);
    }

    .thankyou-box h1 {
      font-size: 36px;
      margin-bottom: 20px;
    }

    .thankyou-box p {
      font-size: 18px;
      margin-bottom: 30px;
    }

    .thankyou-box a {
      text-decoration: none;
      color: #fff;
      background-color: #5f6df5;
      padding: 12px 25px;
      border-radius: 8px;
      font-weight: bold;
      transition: background 0.3s ease;
    }

    .thankyou-box a:hover {
      background-color: #4e5bd0;
    }
  </style>
</head>
<body>

  <div class="thankyou-box">
    <h1>🎉 Thank You!</h1>
    <p>We’ve received your message and will get back to you shortly.</p>
    <a href="HomePage.html">Return to Home</a>
  </div>

</body>
</html>
