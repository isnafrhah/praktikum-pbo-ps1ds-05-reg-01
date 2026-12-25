package servlets;

import classes.JDBC;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String menu = request.getParameter("m");
        String id = request.getParameter("id");
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String nilaiAkurasi = request.getParameter("akurasi");

        try {
            if (namaModel == null || namaModel.trim().isEmpty()
                    || algoritma == null || algoritma.trim().isEmpty()
                    || nilaiAkurasi == null) {
                throw new IllegalArgumentException();
            }

            double akurasi = Double.parseDouble(nilaiAkurasi);

            if (!Double.isFinite(akurasi) || akurasi < 0 || akurasi > 100) {
                throw new IllegalArgumentException();
            }

            String nama = namaModel.trim().replace("'", "''");
            String algo = algoritma.trim().replace("'", "''");

            JDBC db = new JDBC();

            try {
                if ("upd".equals(menu)) {
                    db.runQuery("UPDATE eksperimen SET nama_model = '"
                            + nama + "', algoritma = '" + algo
                            + "', akurasi = " + akurasi
                            + " WHERE id = " + Integer.parseInt(id));
                } else {
                    db.runQuery("INSERT INTO eksperimen "
                            + "(nama_model, algoritma, akurasi) VALUES ('"
                            + nama + "', '" + algo + "', " + akurasi + ")");
                }
            } finally {
                db.disconnect();
            }

            response.sendRedirect("daftareksperimen.jsp");

        } catch (IllegalArgumentException e) {
            if ("upd".equals(menu)) {
                response.sendRedirect("editeksperimen.jsp?id="
                        + id + "&error=invalid");
            } else {
                response.sendRedirect("tambaheksperimen.jsp?error=invalid");
            }
        }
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
