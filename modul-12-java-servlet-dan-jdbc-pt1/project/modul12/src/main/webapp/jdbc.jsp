
<%@page import="classes.JDBC"%>
<%
    JDBC db = null;

    try {
        db = new JDBC();

        out.println("<h2>Database Connected</h2>");

        int result = db.runQuery(
            "INSERT INTO barang (nama) VALUES ('PC')"
        );

        out.println("<p>Info: " + result + " rows affected</p>");

    } catch (Exception e) {
        out.println("<h2>Database Connection Failed</h2>");
        out.println("<p>" + e.getMessage() + "</p>");

    } finally {
        if (db != null) {
            db.disconnect();
            out.println("<p>Database Disconnected</p>");
        }
    }
%>
