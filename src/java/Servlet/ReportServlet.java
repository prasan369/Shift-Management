package Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import utils.DBConnect;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        HttpSession session = request.getSession(false);
        if(session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String startDate = request.getParameter("startDate"); 
        String endDate = request.getParameter("endDate");     

        try (Connection con = DBConnect.getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                    "SELECT employee_id, clock_in, clock_out FROM attendance WHERE DATE(clock_in) BETWEEN ? AND ? ORDER BY employee_id, clock_in");
            ps.setString(1, startDate);
            ps.setString(2, endDate);
            ResultSet rs = ps.executeQuery();

            StringBuilder html = new StringBuilder();
            html.append("<h2>Attendance Report from ").append(startDate).append(" to ").append(endDate).append("</h2>");
            html.append("<table border='1' cellpadding='5'><tr><th>Employee ID</th><th>Clock In</th><th>Clock Out</th><th>Hours Worked</th></tr>");

            DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

            while(rs.next()) {
                int employeeId = rs.getInt("employee_id");
                String clockInStr = rs.getString("clock_in");
                String clockOutStr = rs.getString("clock_out");
                String hoursWorked = "N/A";

              
                if(clockInStr != null && clockInStr.length() == 16) clockInStr += ":00";
                if(clockOutStr != null && clockOutStr.length() == 16) clockOutStr += ":00";

                if(clockOutStr != null) {
                    LocalDateTime clockIn = LocalDateTime.parse(clockInStr, dtf);
                    LocalDateTime clockOut = LocalDateTime.parse(clockOutStr, dtf);
                    Duration duration = Duration.between(clockIn, clockOut);
                    long hours = duration.toHours();
                    long minutes = duration.toMinutes() % 60;
                    hoursWorked = hours + "h " + minutes + "m";
                }

                html.append("<tr>");
                html.append("<td>").append(employeeId).append("</td>");
                html.append("<td>").append(clockInStr).append("</td>");
                html.append("<td>").append(clockOutStr != null ? clockOutStr : "N/A").append("</td>");
                html.append("<td>").append(hoursWorked).append("</td>");
                html.append("</tr>");
            }

            html.append("</table>");
            response.getWriter().println(html.toString());

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
