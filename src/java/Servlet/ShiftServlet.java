package Servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import utils.DBConnect;

@WebServlet("/ShiftServlet")
public class ShiftServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        try {
            int employeeId = Integer.parseInt(request.getParameter("employeeId"));
            Date shiftDate = Date.valueOf(request.getParameter("shiftDate"));

        
            String startTime = request.getParameter("startTime"); 
            String endTime = request.getParameter("endTime");   

            try (Connection con = DBConnect.getConnection()) {

        
                String employeeName = "";
                try (PreparedStatement ps = con.prepareStatement(
                        "SELECT name FROM employees WHERE employee_id = ?")) {
                    ps.setInt(1, employeeId);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        employeeName = rs.getString("name");
                    }
                }

               
                String sql = "INSERT INTO shift_schedule (employee_id, employee_name, shift_date, start_time, end_time) VALUES (?,?,?,?,?)";
                try (PreparedStatement ps2 = con.prepareStatement(sql)) {
                    ps2.setInt(1, employeeId);
                    ps2.setString(2, employeeName);
                    ps2.setDate(3, shiftDate);
                    ps2.setString(4, startTime); 
                    ps2.setString(5, endTime);   
                    ps2.executeUpdate();
                }

                response.sendRedirect(request.getContextPath() + "/admin/shifts.jsp?message=Shift+Created+Successfully");
            }

        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        }
    }
}
