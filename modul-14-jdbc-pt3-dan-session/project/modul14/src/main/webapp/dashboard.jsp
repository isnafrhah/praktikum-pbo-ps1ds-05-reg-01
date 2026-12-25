<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    HttpSession sessionUser = request.getSession(false);

    if (sessionUser == null || sessionUser.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String username = (String) sessionUser.getAttribute("username");
    String namaLengkap = (String) sessionUser.getAttribute("namaLengkap");
    String sessionId = sessionUser.getId();

    SimpleDateFormat formatTanggal = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");

    String waktuDibuat = formatTanggal.format(
        new Date(sessionUser.getCreationTime())
    );

    String aksesTerakhir = formatTanggal.format(
        new Date(sessionUser.getLastAccessedTime())
    );
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Modul 14</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 650px;
            margin: auto;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #2878d0;
        }

        .info {
            background-color: #f4f7fb;
            padding: 15px;
            margin: 15px 0;
            border-radius: 5px;
            overflow-wrap: anywhere;
        }

        .logout {
            display: inline-block;
            padding: 10px 20px;
            background-color: #dc3545;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .logout:hover {
            background-color: #b52a37;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Dashboard</h2>

        <p>Selamat datang, <strong><%= namaLengkap %></strong>!</p>

        <div class="info">
            <p><strong>Username:</strong> <%= username %></p>
            <p><strong>Session ID:</strong> <%= sessionId %></p>
            <p><strong>Waktu Session Dibuat:</strong> <%= waktuDibuat %></p>
            <p><strong>Akses Terakhir:</strong> <%= aksesTerakhir %></p>
        </div>

        <a class="logout"
           href="<%= request.getContextPath() %>/AuthServlet?action=logout">
            Logout
        </a>
    </div>
</body>
</html>
