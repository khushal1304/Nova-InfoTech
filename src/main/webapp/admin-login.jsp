<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Login</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(135deg, #6a64f1, #857ff9);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 40px;
      transition: opacity 0.6s ease;
    }

    body.fade-out {
      opacity: 0;
    }

    .form-wrapper {
      width: 100%;
      max-width: 400px;
      background-color: #fff;
      padding: 40px;
      border-radius: 20px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
      animation: fadeIn 0.6s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: scale(0.95); }
      to { opacity: 1; transform: scale(1); }
    }

    h2 {
      text-align: center;
      margin-bottom: 30px;
      color: #07074D;
      font-size: 24px;
    }

    label {
      display: block;
      margin-bottom: 8px;
      font-size: 14px;
      font-weight: 500;
      color: #07074D;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 13px 22px;
      margin-bottom: 20px;
      border-radius: 5px;
      border: 1px solid #dde3ec;
      background: #ffffff;
      font-weight: 500;
      font-size: 16px;
      color: #536387;
      outline: none;
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
      border-color: #6a64f1;
      box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.05);
    }

    input[type="submit"] {
      width: 100%;
      font-size: 16px;
      border-radius: 5px;
      padding: 14px 25px;
      border: none;
      font-weight: 500;
      background-color: #6a64f1;
      color: white;
      cursor: pointer;
      margin-top: 10px;
    }

    input[type="submit"]:hover {
      background-color: #574fd6;
    }

    .error {
      color: red;
      text-align: center;
      margin-top: 15px;
    }

    .back-link {
      display: block;
      text-align: center;
      margin-top: 20px;
      color: #4e54c8;
      text-decoration: none;
    }

    .back-link:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="form-wrapper">
    <h2>Admin Login</h2>
    <form method="post" action="AdminLoginServlet">
      <label for="username">Username</label>
      <input type="text" name="username" id="username" placeholder="Admin Username" required>

      <label for="password">Password</label>
      <input type="password" name="password" id="password" placeholder="Admin Password" required>

      <input type="submit" value="Login">
    </form>
    <% if (request.getParameter("error") != null) { %>
      <p class="error">Invalid credentials!</p>
    <% } %>
    <a href="HomePage.html" class="back-link">← Back to Home</a>
  </div>

  <script>
    const form = document.querySelector("form");
    form.addEventListener("submit", function (e) {
      document.body.classList.add("fade-out");
    });
  </script>
</body>
</html>
