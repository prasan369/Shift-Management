<%@ page import="java.sql.*, java.text.SimpleDateFormat, utils.DBConnect" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equals("admin")){
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Shifts - Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css">

    <style>
        body {
            margin:0;
            padding:0;
            font-family: 'Inter', sans-serif;
            min-height:100vh;

            background:
                radial-gradient(circle at 10% 30%, #00f6ff22, transparent 60%),
                radial-gradient(circle at 90% 70%, #b362ff22, transparent 70%),
                linear-gradient(135deg, #0b1123, #12182a);
            color:#e7ecff;
        }

        .glass-box {
            max-width: 1100px;
            margin: 50px auto;
            padding: 40px 50px;
            border-radius: 18px;
            background: rgba(255,255,255,0.12);
            backdrop-filter: blur(18px);
            border: 1px solid rgba(255,255,255,0.25);
            box-shadow: 0 20px 45px rgba(0,0,0,0.4);
        }

        h2 {
            text-align:center;
            font-weight:700;
            font-size:2rem;
            margin-bottom:35px;
            color:#f0f4ff;
            text-shadow:0 5px 18px rgba(0,0,50,0.5);
        }

        table {
            width:100%;
            border-collapse:separate;
            border-spacing:0 8px;
        }

        thead tr {
            background: linear-gradient(135deg, #6a11cb, #00c6ff);
            color:#fff;
            font-weight:700;
        }

        thead th {
            padding:14px;
            border:none;
            text-align:center;
        }

        tbody tr {
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(8px);
            border-radius: 12px;
            overflow:hidden;
            color:#e7ecff;
            transition: 0.25s ease;
        }

        tbody tr:hover {
            background: rgba(255,255,255,0.16);
            transform: translateY(-3px);
        }

        tbody td {
            padding:14px;
            text-align:center;
            border-top:1px solid rgba(255,255,255,0.08);
        }

        .btn-edit {
            border:none;
            padding:6px 14px;
            font-weight:600;
            color:#fff;
            border-radius:8px;
            background: linear-gradient(135deg, #ffb347, #ff5f6d);
            transition:0.25s ease;
        }

        .btn-edit:hover {
            transform: translateY(-2px);
            box-shadow:0 8px 15px #ff5f6d55;
        }

        .btn-back {
            margin-top:20px;
            padding:10px 18px;
            border-radius:10px;
            color:#fff;
            border:none;
            font-weight:600;
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            transition:0.25s ease;
        }

        .btn-back:hover {
            transform: translateY(-2px);
            box-shadow:0 10px 22px #00f2fe55;
        }

    </style>
</head>

<body>

<div class="glass-box">
    <h2>All Shifts</h2>

    <table>
        <thead>
            <tr>
                <th>Shift ID</th>
                <th>Employee ID</th>
                <th>Date</th>
                <th>Start Time</th>
                <th>End Time</th>
                <th>Clock-In</th>
                <th>Clock-Out</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            try (Connection con = DBConnect.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM shift_schedule ORDER BY shift_date DESC")) {

                while(rs.next()){
                    int shiftId = rs.getInt("shift_id");
                    String startTime = rs.getString("start_time");
                    if(startTime != null && startTime.length() == 5) startTime += ":00";

                    String endTime = rs.getString("end_time");
                    if(endTime != null && endTime.length() == 5) endTime += ":00";

                    String clockIn = rs.getString("clock_in_time");
                    if(clockIn != null && clockIn.length() == 5) clockIn += ":00";
                    if(clockIn == null) clockIn = "-";

                    String clockOut = rs.getString("clock_out_time");
                    if(clockOut != null && clockOut.length() == 5) clockOut += ":00";
                    if(clockOut == null) clockOut = "-";
        %>
            <tr>
                <td><%= shiftId %></td>
                <td><%= rs.getInt("employee_id") %></td>
                <td><%= sdf.format(rs.getDate("shift_date")) %></td>
                <td><%= startTime != null ? startTime : "-" %></td>
                <td><%= endTime != null ? endTime : "-" %></td>
                <td><%= clockIn %></td>
                <td><%= clockOut %></td>
                <td>
                    <a href="editshifts.jsp?shift_id=<%=shiftId%>" class="btn-edit">Edit</a>
                </td>
            </tr>
        <%
                }
            } catch(Exception e){
        %>
            <tr>
                <td colspan="8" class="text-danger text-center">Error fetching shifts</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

    <a href="dashboard.jsp" class="btn-back">← Back to Dashboard</a>
</div>

</body>
</html>
