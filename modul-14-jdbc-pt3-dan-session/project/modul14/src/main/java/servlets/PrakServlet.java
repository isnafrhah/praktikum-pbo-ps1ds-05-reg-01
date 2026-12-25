import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "PrakServlet", urlPatterns = {"/PrakServlet"})
public class PrakServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nim = request.getParameter("nim");
        String nama = request.getParameter("nama");

        request.setAttribute("nim", nim);
        request.setAttribute("nama", nama);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/index.jsp");

        dispatcher.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/index.jsp");

        dispatcher.forward(request, response);
    }
}
