<%@ page import="java.sql.*, utils.DBConnect" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Shift Report</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #121820, #1b2330 60%, #222b3a);
            min-height: 100vh;
            padding-top: 40px;
            color: #e9eef6;
        }
        .report-card {
            background: rgba(255, 255, 255, 0.06);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 8px 28px rgba(0,0,0,0.35);
            border: 1px solid rgba(255,255,255,0.15);
        }
        h2 {
            font-weight: 600;
            letter-spacing: 1px;
        }
        .form-select, .btn-primary {
            border-radius: 12px;
            height: 45px;
        }
        .btn-primary {
            padding: 0 25px;
            font-weight: 600;
            background: #4d8dff;
            border: none;
            transition: 0.2s;
        }
        .btn-primary:hover {
            background: #6da0ff;
            transform: translateY(-1px);
        }
        table {
            border-radius: 15px;
            overflow: hidden;
        }
        thead {
            background: rgba(255,255,255,0.15);
        }
        tbody tr {
            background: rgba(255,255,255,0.05);
        }
        tbody tr:hover {
            background: rgba(255,255,255,0.12);
        }
    </style>
</head>
<body>
<div class="container" style="max-width: 900px;">
    <div class="report-card mx-auto">
        <h2 class="text-center mb-4">Shift Report</h2>

        <form method="get" class="mb-4">
            <div class="row gy-2 gx-3 justify-content-center align-items-center">
                <div class="col-md-4 text-md-end text-center">
                    <label for="employee_id" class="col-form-label fw-semibold">Select Employee:</label>
                </div>
                <div class="col-md-5">
                    <select name="employee_id" id="employee_id" class="form-select" required>
                        <option value="">-- Select Employee --</option>
                        <% try (Connection con = DBConnect.getConnection(); Statement st = con.createStatement(); ResultSet rs = st.executeQuery("SELECT employee_id, name FROM employees")) {
                               while(rs.next()){ int empId = rs.getInt("employee_id"); String name = rs.getString("name"); %>
                        <option value="<%=empId%>" <%= (request.getParameter("employee_id")!=null && request.getParameter("employee_id").equals(""+empId)) ? "selected" : "" %>><%=name%></option>
                        <%   } } catch(Exception e){ out.println("<option>Error loading employees</option>"); } %>
                    </select>
                </div>
                <div class="col-md-3 text-center text-md-start">
                    <button type="submit" class="btn btn-primary w-100">Generate</button>
                </div>
            </div>
        </form>

        <% String empParam = request.getParameter("employee_id"); if(empParam != null && !empParam.isEmpty()){ int selectedEmp = Integer.parseInt(empParam);
               try (Connection con = DBConnect.getConnection()) {
                   String sql = "SELECT s.shift_date, s.start_time, s.end_time, s.clock_in_time, s.clock_out_time, e.name FROM shift_schedule s JOIN employees e ON s.employee_id = e.employee_id WHERE e.employee_id = ? ORDER BY s.shift_date DESC";
                   PreparedStatement ps = con.prepareStatement(sql);
                   ps.setInt(1, selectedEmp);
                   ResultSet rs = ps.executeQuery(); %>

        <table class="table table-bordered text-light">
            <thead>
                <tr>
                    <th>Date</th>
                    <th>Start</th>
                    <th>End</th>
                    <th>Clock In</th>
                    <th>Clock Out</th>
                </tr>
            </thead>
            <tbody>
                <% boolean hasData = false;
                   while(rs.next()){ hasData = true;
                       String startTime = rs.getString("start_time");
                       String endTime = rs.getString("end_time");
                       String clockIn = rs.getString("clock_in_time");
                       String clockOut = rs.getString("clock_out_time");
                       if(startTime != null && startTime.length() == 5) startTime += ":00";
                       if(endTime != null && endTime.length() == 5) endTime += ":00";
                       if(clockIn != null && clockIn.length() == 16) clockIn += ":00";
                       if(clockOut != null && clockOut.length() == 16) clockOut += ":00";
                %>
                <tr>
                    <td><%= rs.getDate("shift_date") %></td>
                    <td><%= startTime %></td>
                    <td><%= endTime %></td>
                    <td><%= clockIn != null ? clockIn : "-" %></td>
                    <td><%= clockOut != null ? clockOut : "-" %></td>
                </tr>
                <% } if(!hasData){ %>
                <tr><td colspan="5" class="text-center py-3">No shifts found.</td></tr>
                <% } %>
            </tbody>
        </table>

        <% } catch(Exception e){ out.println("<div class='alert alert-danger'>Database error: " + e.getMessage() + "</div>"); }
           } %>

    </div>
</div>
</body>
</html>