<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String id = "";
    String nama = "";

    JDBC db = new JDBC();

    try {
        id = request.getParameter("id");

        if (id != null) {
            ResultSet rs = db.getData(
                "SELECT * FROM barang WHERE id_barang = '" + id + "'"
            );

            if (rs.next()) {
                nama = rs.getString("nama");
            }

            rs.close();
        }
    } finally {
        db.disconnect();
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Edit Barang</title>
    </head>
    <body>
        <h2>Edit Barang</h2>

        <form method="post"
              action="BarangServlet?m=upd&id=<%=id%>">

            Nama Barang:
            <input type="text" name="nama" value="<%=nama%>" />

            <br /><br />

            <input type="submit" value="Edit" />
        </form>

        <br />
        <a href="daftarbarang.jsp">Kembali</a>
    </body>
</html>
