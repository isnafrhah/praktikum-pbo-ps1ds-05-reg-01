<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Daftar Barang</title>
    </head>
    <body>
        <h2>Daftar Barang</h2>

        <p>
            <a href="tambahbarang.jsp">+ Tambah Barang Baru</a>
        </p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama</th>
                <th>Aksi</th>
            </tr>

            <%
                JDBC db = null;
                ResultSet rs = null;

                try {
                    db = new JDBC();
                    rs = db.getData("SELECT * FROM barang");

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id_barang") %></td>
                <td><%= rs.getString("nama") %></td>
                <td>
                    <a href="BarangServlet?m=del&id=<%= rs.getInt("id_barang") %>">
                        Delete
                    </a>

                    &nbsp;

                    <a href="editbarang.jsp?id=<%= rs.getInt("id_barang") %>">
                        Update
                    </a>
                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
            %>
                    <tr>
                        <td colspan="3">
                            Terjadi kesalahan: <%= e.getMessage() %>
                        </td>
                    </tr>
            <%
                } finally {
                    try {
                        if (rs != null) {
                            rs.close();
                        }
                    } catch (Exception e) {
                        // Menangani kesalahan penutupan ResultSet
                    }

                    if (db != null) {
                        db.disconnect();
                    }
                }
            %>
        </table>
    </body>
</html>
