<%@page import="classes.JDBC"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String id = request.getParameter("id");
    String namaModel = "";
    String algoritma = "";
    String akurasi = "";

    JDBC db = new JDBC();

    try {
        if (id != null && id.matches("\\d+")) {
            ResultSet rs = db.getData(
                "SELECT * FROM eksperimen WHERE id = " + id
            );

            if (rs.next()) {
                namaModel = rs.getString("nama_model");
                algoritma = rs.getString("algoritma");
                akurasi = rs.getString("akurasi");
            } else {
                response.sendRedirect("daftareksperimen.jsp");
                return;
            }

            rs.close();
        } else {
            response.sendRedirect("daftareksperimen.jsp");
            return;
        }
    } finally {
        db.disconnect();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Eksperimen</title>
</head>
<body>

    <h1>Edit Eksperimen</h1>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <p style="color:red;">
            Akurasi harus berupa angka antara 0 sampai 100.
        </p>
    <% } %>

    <form action="EksperimenServlet?m=upd&id=<%=id%>" method="post">

        <p>
            Nama Model:
            <input type="text" name="nama_model"
                   value="<%=namaModel%>" required>
        </p>

        <p>
            Algoritma:
            <input type="text" name="algoritma"
                   value="<%=algoritma%>" required>
        </p>

        <p>
            Akurasi (%):
            <input type="number" name="akurasi"
                   min="0" max="100" step="any"
                   value="<%=akurasi%>" required>
        </p>

        <input type="submit" value="Edit">

    </form>

    <br>
    <a href="daftareksperimen.jsp">Kembali</a>

</body>
</html>
