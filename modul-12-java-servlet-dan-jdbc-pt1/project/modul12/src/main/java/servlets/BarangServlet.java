package servlets;

import classes.JDBC;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "BarangServlet", urlPatterns = {"/BarangServlet"})
public class BarangServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nama = request.getParameter("nama");

        if (nama == null || nama.trim().isEmpty()) {
            response.sendRedirect("tambahbarang.jsp");
            return;
        }

        JDBC db = null;

        try {
            db = new JDBC();

            String query = "INSERT INTO barang (nama) VALUES ('"
                    + nama.trim().replace("'", "''") + "')";

            db.runQuery(query);

        } finally {
            if (db != null) {
                db.disconnect();
            }
        }

        response.sendRedirect("daftarbarang.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("tambahbarang.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        processRequest(request, response);
    }
}
