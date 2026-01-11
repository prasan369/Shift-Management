package Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import utils.DBConnect;

@WebServlet("/AttendanceServlet")
public class AttendanceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String employeeIdStr = request.getParameter("employeeId");
        if (employeeIdStr == null) {
            response.getWriter().println("Please provide employeeId as parameter.");
            return;
        }

        int employeeId = Integer.parseInt(employeeIdStr);

        try (Connection con = DBConnect.getConnection()) {

           
            PreparedStatement ps = con.prepareStatement(
                    "SELECT attendance_id, clock_in, clock_out FROM attendance WHERE employee_id=? ORDER BY clock_in DESC");
            ps.setInt(1, employeeId);
            ResultSet rs = ps.executeQuery();

            StringBuilder html = new StringBuilder();
            html.append("<h2>Attendance for Employee ID: ").append(employeeId).append("</h2>");
            html.append("<table border='1' cellpadding='5'><tr><th>ID</th><th>Clock In</th><th>Clock Out</th><th>Actions</th></tr>");

            while (rs.next()) {
                int attendanceId = rs.getInt("attendance_id");
                String clockIn = rs.getString("clock_in");
                String clockOut = rs.getString("clock_out");

                html.append("<tr>");
                html.append("<td>").append(attendanceId).append("</td>");
                html.append("<td>").append(clockIn).append("</td>");
                html.append("<td>").append(clockOut != null ? clockOut : "N/A").append("</td>");
                html.append("<td>")
                    .append("<a href='EditAttendanceServlet?attendanceId=").append(attendanceId).append("'>Edit</a>")
                    .append("</td>");
                html.append("</tr>");
            }
            html.append("</table>");

            response.getWriter().println(html.toString());

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
