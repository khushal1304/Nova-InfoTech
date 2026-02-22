<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page import="jakarta.servlet.http.Cookie" %>
<%@ page session="true" %>
<%@ page import="java.net.URLDecoder" %>

<%
    // Format the current date
    SimpleDateFormat formatter = new SimpleDateFormat("MMMM dd, yyyy");
    String currentDate = formatter.format(new Date());

    // Retrieve session attributes
    String fullName = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("email");

    // Retrieve cookie value
    String cookieName = "username";
    String cookieValue = "Not found";
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if (c.getName().equals(cookieName)) {
                cookieValue = URLDecoder.decode(c.getValue(), "UTF-8");
                break;
            }
        }
    }
%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Thank You</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #6a64f1, #857ff9);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
    }

    .thankyou-container {
      background-color: #fff;
      padding: 40px;
      border-radius: 20px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
      text-align: center;
      animation: fadeIn 1s ease-out;
    }

    .thankyou-container h1 {
      font-size: 36px;
      color: #6a64f1;
      margin-bottom: 10px;
      animation: slideInTop 0.8s ease-out;
    }

    .thankyou-container p {
      font-size: 18px;
      color: #444;
      animation: fadeIn 1.2s ease-out;
    }

    .thankyou-container a {
      display: inline-block;
      margin-top: 25px;
      text-decoration: none;
      background-color: #6a64f1;
      color: white;
      padding: 12px 25px;
      border-radius: 8px;
      font-weight: 600;
      transition: background 0.3s ease;
      animation: fadeIn 1.5s ease-out;
    }

    .thankyou-container a:hover {
      background-color: #574fd6;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: scale(0.95); }
      to { opacity: 1; transform: scale(1); }
    }

    @keyframes slideInTop {
      from { opacity: 0; transform: translateY(-30px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .confetti {
      position: absolute;
      width: 10px;
      height: 10px;
      background: #fcd34d;
      top: 0;
      animation: confettiFall 4s linear infinite;
    }

    @keyframes confettiFall {
      0% { transform: translateY(0); opacity: 1; }
      100% { transform: translateY(100vh) rotate(360deg); opacity: 0; }
    }
  </style>
</head>
<body>

  <div class="thankyou-container">
    <h1>🎉 Thank You!</h1>
    <p>Your application was submitted successfully.</p>
    <p>Welcome, <%= cookieValue %>! Your session was successfully created.</p>
    <a href="index.html">Back to Home</a>
  </div>

  <script>
    // Generate confetti animation
    for (let i = 0; i < 30; i++) {
      let confetti = document.createElement("div");
      confetti.classList.add("confetti");
      confetti.style.left = Math.random() * 100 + "vw";
      confetti.style.backgroundColor = "#" + Math.floor(Math.random()*16777215).toString(16);
      confetti.style.animationDuration = (Math.random() * 2 + 3) + "s";
      document.body.appendChild(confetti);
    }
  </script>

</body>
</html>
