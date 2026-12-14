<%@page import="classes.JDBC"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    JDBC db = new JDBC();

    int jumlah = 0;
    double rataRata = 0;
    double tertinggi = 0;

    ResultSet statistik = db.getData(
        "SELECT COUNT(*) AS jumlah, " +
        "AVG(akurasi) AS rata_rata, " +
        "MAX(akurasi) AS tertinggi " +
        "FROM eksperimen"
    );

    if (statistik.next()) {
        jumlah = statistik.getInt("jumlah");
        rataRata = statistik.getDouble("rata_rata");
        tertinggi = statistik.getDouble("tertinggi");
    }
    statistik.close();

    ResultSet rs = db.getData("SELECT * FROM eksperimen ORDER BY id");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Daftar Eksperimen</title>
</head>
<body>

    <h1>Daftar Eksperimen Model Machine Learning</h1>

    <h3>Ringkasan Statistik</h3>

    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>Jumlah Eksperimen</th>
            <th>Rata-rata Akurasi</th>
            <th>Akurasi Tertinggi</th>
        </tr>
        <tr>
            <td><%=jumlah%></td>
            <td><%=String.format("%.2f", rataRata)%>%</td>
            <td><%=String.format("%.2f", tertinggi)%>%</td>
        </tr>
    </table>

    <br>

    <a href="tambaheksperimen.jsp">+ Tambah Eksperimen</a>

    <br><br>

    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>ID</th>
            <th>Nama Model</th>
            <th>Algoritma</th>
            <th>Akurasi (%)</th>
            <th>Status</th>
            <th>Aksi</th>
        </tr>

        <%
            while (rs.next()) {
                int id = rs.getInt("id");
                String nama = rs.getString("nama_model");
                String algoritma = rs.getString("algoritma");
                double akurasi = rs.getDouble("akurasi");

                String status = akurasi >= 80
                    ? "Baik"
                    : "Perlu Ditingkatkan";
        %>

        <tr>
            <td><%=id%></td>
            <td><%=nama%></td>
            <td><%=algoritma%></td>
            <td><%=akurasi%></td>
            <td><%=status%></td>
            <td>
                <a href="editeksperimen.jsp?id=<%=id%>">
                    Update
                </a>
            </td>
        </tr>

        <%
            }
            rs.close();
            db.disconnect();
        %>

    </table>

</body>
</html>
