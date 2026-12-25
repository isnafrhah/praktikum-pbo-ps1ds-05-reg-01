<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tambah Eksperimen</title>
</head>
<body>

    <h1>Tambah Eksperimen</h1>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <p style="color:red;">
            Data tidak valid. Akurasi harus berupa angka antara 0 sampai 100.
        </p>
    <% } %>

    <form action="EksperimenServlet" method="post">

        <p>
            Nama Model:
            <input type="text" name="nama_model" required>
        </p>

        <p>
            Algoritma:
            <input type="text" name="algoritma" required>
        </p>

        <p>
            Akurasi (%):
            <input type="number" name="akurasi"
                   min="0" max="100" step="any" required>
        </p>

        <input type="submit" value="Simpan">

    </form>

    <br>
    <a href="daftareksperimen.jsp">Kembali</a>

</body>
</html>
