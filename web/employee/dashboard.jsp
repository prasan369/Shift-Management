<%@ page import="java.sql.*, utils.DBConnect, java.time.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("employee")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    Integer empIdObj = (Integer) session.getAttribute("employeeId");
    if (empIdObj == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    int empId = empIdObj;

    LocalDate today = LocalDate.now();

    String todayShiftStart = null;
    String todayShiftEnd = null;

    boolean hasClockedIn = false;
    boolean hasClockedOut = false;
    String clockInTimestamp = null;

    try (Connection con = DBConnect.getConnection()) {
        PreparedStatement ps = con.prepareStatement(
            "SELECT shift_date, start_time, end_time FROM shift_schedule WHERE employee_id=? AND shift_date=? LIMIT 1"
        );
        ps.setInt(1, empId);
        ps.setDate(2, java.sql.Date.valueOf(today));
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            todayShiftStart = rs.getString("start_time");
            todayShiftEnd = rs.getString("end_time");
        }

        PreparedStatement ps2 = con.prepareStatement(
            "SELECT attendance_id, clock_in, clock_out FROM attendance WHERE employee_id=? AND DATE(clock_in)=? ORDER BY attendance_id DESC LIMIT 1"
        );
        ps2.setInt(1, empId);
        ps2.setDate(2, java.sql.Date.valueOf(today));
        ResultSet rs2 = ps2.executeQuery();
        if (rs2.next()) {
            Timestamp tin = rs2.getTimestamp("clock_in");
            Timestamp tout = rs2.getTimestamp("clock_out");
            if (tin != null) {
                hasClockedIn = true;
                clockInTimestamp = tin.toString();
            }
            if (tout != null) {
                hasClockedOut = true;
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Aurora Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298, #4facfe, #00f2fe);
            background-size: 300% 300%;
            animation: auroraMove 15s ease infinite;
            color: #e0f7fa;
            min-height: 100vh;
        }

        @keyframes auroraMove {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        h2 {
            text-align: center;
            margin-bottom: 40px;
            text-shadow: 0 0 12px #81d4fa;
        }

        .container {
            max-width: 700px;
        }

        .dashboard-card {
            background: rgba(255,255,255,0.12);
            border-radius: 20px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            backdrop-filter: blur(14px);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.4);
        }

        .shift-header {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 15px;
            color: #81d4fa;
            text-shadow: 0 0 10px #00f2fe;
        }

        .shift-time {
            font-size: 1.2rem;
            margin-bottom: 5px;
            color: #b3e5fc;
        }

        .timer-box {
            font-family: 'monospace';
            font-size: 28px;
            padding: 15px;
            background: rgba(0,255,255,0.15);
            border-radius: 15px;
            text-align: center;
            margin-bottom: 20px;
            box-shadow: 0 0 20px rgba(0,255,255,0.3);
        }

        .btn-clock {
            font-weight: 700;
            padding: 12px;
            font-size: 1.1rem;
            border-radius: 15px;
            transition: all 0.3s ease;
        }

        .btn-clock:hover {
            transform: scale(1.05);
        }

        .btn-success {
            background: linear-gradient(90deg, #43e97b, #38f9d7);
            border: none;
            color: #fff;
        }

        .btn-danger {
            background: linear-gradient(90deg, #667eea, #764ba2);
            border: none;
            color: #fff;
        }

        .btn-secondary {
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.25);
            color: #e0f7fa;
        }

        .progress {
            height: 12px;
            border-radius: 12px;
            background: rgba(255,255,255,0.1);
            margin-top: 10px;
        }

        .progress-bar {
            background: linear-gradient(90deg, #43e97b, #38f9d7);
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <h2>Employee Dashboard</h2>

    <div class="dashboard-card">
        <div class="shift-header">Today's Shift</div>
        <% if (todayShiftStart != null) { %>
            <p class="shift-time"><strong>Start:</strong> <%= todayShiftStart %></p>
            <p class="shift-time"><strong>End:</strong> <%= todayShiftEnd %></p>
        <% } else { %>
            <p class="shift-time">No shift scheduled today.</p>
        <% } %>
    </div>

    <div class="dashboard-card text-center">
        <% if (!hasClockedIn) { %>
            <a href="<%=request.getContextPath()%>/ClockInServlet" class="btn btn-success w-100 btn-clock">Clock In</a>
        <% } else if (hasClockedIn && !hasClockedOut) { %>
            <a href="<%=request.getContextPath()%>/ClockOutServlet" class="btn btn-danger w-100 btn-clock">Clock Out</a>
        <% } else { %>
            <button class="btn btn-secondary w-100 btn-clock" disabled>Shift Completed</button>
        <% } %>
    </div>

    <% if (hasClockedIn && !hasClockedOut && clockInTimestamp != null) {
           String jsStart = clockInTimestamp.replace(" ", "T"); %>
        <div class="timer-box" id="workTimer">Loading...</div>
        <div class="progress">
            <div id="workProgress" class="progress-bar" role="progressbar" style="width: 0%"></div>
        </div>
        <script>
            (function(){
                var start = new Date("<%= jsStart %>");
                var shiftEnd = "<%= todayShiftEnd %>";
                var parts = shiftEnd.split(":");
                var end = new Date(start);
                end.setHours(parts[0], parts[1], 0);

                function pad(n){ return (n<10?"0":"")+n; }
                function update(){
                    var now = new Date();
                    var diff = now - start;
                    if(diff < 0) diff = 0;
                    var hours = Math.floor(diff / (1000*60*60));
                    var minutes = Math.floor((diff / (1000*60)) % 60);
                    var seconds = Math.floor((diff / 1000) % 60);
                    document.getElementById("workTimer").innerText = pad(hours)+":"+pad(minutes)+":"+pad(seconds);

                    var total = end - start;
                    var percent = Math.min(Math.max((now - start)/total*100,0),100);
                    document.getElementById("workProgress").style.width = percent + "%";
                }
                update();
                setInterval(update, 1000);
            })();
        </script>
    <% } %>

    <a href="<%=request.getContextPath()%>/LogoutServlet" class="btn btn-secondary w-100 mt-4 btn-clock">Logout</a>
</div>
</body>
</html>
