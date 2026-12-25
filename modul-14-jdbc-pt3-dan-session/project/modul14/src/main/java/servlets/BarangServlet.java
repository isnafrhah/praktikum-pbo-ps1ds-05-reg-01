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
        response.setContentType("text/html;charset=UTF-8");

        JDBC db = null;

        try {
            db = new JDBC();

            String menu = request.getParameter("m");

            if ("upd".equals(menu)) {

                String id = request.getParameter("id");
                String nama = request.getParameter("nama");

                db.runQuery("UPDATE barang SET nama = '"
                        + nama.trim().replace("'", "''")
                        + "' WHERE id_barang = '" + id + "'");

            } else if ("del".equals(menu)) {

                String id = request.getParameter("id");

                db.runQuery("DELETE FROM barang WHERE id_barang = '"
                        + id + "'");

            } else {

                String nama = request.getParameter("nama");

                if (nama == null || nama.trim().isEmpty()) {
                    response.sendRedirect("tambahbarang.jsp");
                    return;
                }

                db.runQuery("INSERT INTO barang (nama) VALUES ('"
                        + nama.trim().replace("'", "''") + "')");
            }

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

        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        processRequest(request, response);
    }
}
