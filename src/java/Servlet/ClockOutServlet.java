package Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import utils.DBConnect;

@WebServlet("/ClockOutServlet")
public class ClockOutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("employeeId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int employeeId = (Integer) session.getAttribute("employeeId");

        try (Connection con = DBConnect.getConnection()) {

           
            Timestamp now = Timestamp.valueOf(LocalDateTime.now());

            
            PreparedStatement ps = con.prepareStatement(
                    "UPDATE attendance SET clock_out=? " +
                    "WHERE employee_id=? " +
                    "AND DATE(clock_in)=CURDATE() " +
                    "AND clock_out IS NULL");
            ps.setTimestamp(1, now);
            ps.setInt(2, employeeId);
            int updated = ps.executeUpdate();

            if (updated > 0) {

                
                PreparedStatement ss = con.prepareStatement(
                        "UPDATE shift_schedule " +
                        "SET clock_out_time=? " +
                        "WHERE employee_id=? " +
                        "AND shift_date = CURDATE()");
                ss.setTimestamp(1, now);
                ss.setInt(2, employeeId);
                ss.executeUpdate();

                response.sendRedirect(request.getContextPath() + "/employee/dashboard.jsp?msg=Clock+Out+successful");
            } else {
                response.sendRedirect(request.getContextPath() + "/employee/dashboard.jsp?error=No+active+clock+in+found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/employee/dashboard.jsp?error=Clock+Out+failed");
        }
    }
}
