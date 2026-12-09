<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Modul 12 - Servlet</title>
</head>
<body>
    <h2>Form Input Mahasiswa</h2>
    <form action="PrakServlet" method="POST">
        <label>NIM:</label><br>
        <input type="text" name="nim" required><br><br>

        <label>Nama:</label><br>
        <input type="text" name="nama" required><br><br>

        <button type="submit">Kirim</button>
    </form>

    <%
        String nim = (String) request.getAttribute("nim");
        String nama = (String) request.getAttribute("nama");
        if (nim != null && nama != null) {
    %>
        <hr>
        <h3>Hasil dari Servlet:</h3>
        <p><strong>NIM:</strong> <%= nim %></p>
        <p><strong>Nama:</strong> <%= nama %></p>
    <%
        }
    %>
</body>
</html>