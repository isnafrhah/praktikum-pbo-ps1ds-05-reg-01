package servlets;

import classes.JDBC;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.ResultSet;

@WebServlet(name = "AuthServlet", urlPatterns = {"/AuthServlet"})
public class AuthServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
            return;
        }

        JDBC db = null;

        try {
            db = new JDBC();

            ResultSet rs = db.getUserByUsername(username);

            if (rs.next()) {
                String passwordDatabase = rs.getString("password");
                String namaLengkap = rs.getString("nama_lengkap");

                if (password.equals(passwordDatabase)) {
                    HttpSession session = request.getSession();

                    session.setAttribute("username", username);
                    session.setAttribute("namaLengkap", namaLengkap);

                    response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
                    return;
                }
            }

            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");

        } catch (Exception e) {
            log("Terjadi kesalahan saat login", e);
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=2");

        } finally {
            if (db != null) {
                try {
                    db.disconnect();
                } catch (Exception e) {
                    log("Gagal menutup koneksi database", e);
                }
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);

            if (session != null) {
                session.invalidate();
            }
        }

        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}
