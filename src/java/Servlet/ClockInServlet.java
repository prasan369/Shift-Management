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

@WebServlet("/ClockInServlet")
public class ClockInServlet extends HttpServlet {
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

           
            PreparedStatement check = con.prepareStatement(
                    "SELECT attendance_id FROM attendance WHERE employee_id=? AND DATE(clock_in)=CURDATE() AND clock_out IS NULL");
            check.setInt(1, employeeId);
            var rs = check.executeQuery();
            if (rs.next()) {
                response.sendRedirect(request.getContextPath() + "/employee/dashboard.jsp?msg=Already+clocked+in");
                return;
            }

          
            Timestamp now = Timestamp.valueOf(LocalDateTime.now());

           
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO attendance(employee_id, clock_in) VALUES(?, ?)");
            ps.setInt(1, employeeId);
            ps.setTimestamp(2, now);
            ps.executeUpdate();

      
            PreparedStatement ss = con.prepareStatement(
                    "UPDATE shift_schedule " +
                    "SET clock_in_time = ? " +
                    "WHERE employee_id = ? " +
                    "AND shift_date = CURDATE()");
            ss.setTimestamp(1, now);
            ss.setInt(2, employeeId);
            ss.executeUpdate();

            response.sendRedirect(request.getContextPath() + "/employee/dashboard.jsp?msg=Clock+In+successful");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/employee/dashboard.jsp?error=Clock+In+failed");
        }
    }
}
