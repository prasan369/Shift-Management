package Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Date;
import java.sql.Time;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import utils.DBConnect;

@WebServlet("/EditShiftServlet")
public class EditShiftServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        try {
            int shiftId = Integer.parseInt(request.getParameter("shift_id"));
            int employeeId = Integer.parseInt(request.getParameter("employeeId"));
            Date shiftDate = Date.valueOf(request.getParameter("shiftDate"));
            Time startTime = Time.valueOf(request.getParameter("startTime") + ":00");
            Time endTime = Time.valueOf(request.getParameter("endTime") + ":00");

            try (Connection con = DBConnect.getConnection()) {
                String sql = "UPDATE shift_schedule SET employee_id=?, shift_date=?, start_time=?, end_time=? WHERE shift_id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, employeeId);
                ps.setDate(2, shiftDate);
                ps.setTime(3, startTime);
                ps.setTime(4, endTime);
                ps.setInt(5, shiftId);
                ps.executeUpdate();

                response.sendRedirect(request.getContextPath() + "/admin/shifts.jsp?message=Shift+Updated+Successfully");
            }
        } catch (Exception e) {
            e.printStackTrace(response.getWriter());  
            response.sendRedirect(request.getContextPath() + "/admin/shifts.jsp?error=Database+Error");
        }
    }
}
