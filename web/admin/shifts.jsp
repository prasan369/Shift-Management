<%@ page import="java.sql.*, java.text.SimpleDateFormat, utils.DBConnect" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shift Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Inter', sans-serif;
            margin:0;
            padding:0;
            min-height: 100vh;
            background: radial-gradient(circle at 20% 20%, #00eaff33, transparent 60%),
                        radial-gradient(circle at 80% 60%, #a855f733, transparent 70%),
                        linear-gradient(135deg, #0e1630, #141a2f);
            backdrop-filter: blur(3px);
        }

        .container {
            max-width: 1000px;
            margin: 50px auto;
            padding: 35px 40px;
            border-radius: 18px;
            background: rgba(255, 255, 255, 0.13);
            backdrop-filter: blur(16px);
            box-shadow: 0 20px 45px rgba(0,0,0,0.25);
            border: 1px solid rgba(255,255,255,0.25);
        }

        h2 {
            text-align:center;
            color:#e0e8ff;
            margin-bottom:30px;
            font-weight:700;
            text-shadow: 0 3px 10px rgba(0,0,0,0.4);
        }

        form label {
            font-weight:600;
            margin-top:15px;
            color:#f2f4ff;
        }

        form input, form select {
            width:100%;
            padding:12px;
            border-radius:10px;
            border:1px solid rgba(255,255,255,0.35);
            background: rgba(255,255,255,0.18);
            color:#fff;
            font-size:1rem;
            backdrop-filter: blur(8px);
        }

        form input::placeholder {
            color:#ddd;
        }

        form button {
            margin-top:10px;
            padding:14px;
            font-size:1.15rem;
            font-weight:700;
            border:none;
            border-radius:12px;
            width:100%;
            background: linear-gradient(135deg, #00eaff, #6a11cb);
            color:#fff;
            cursor:pointer;
            transition: all 0.3s ease;
            box-shadow:0 10px 25px #00eaff33;
        }

        form button:hover {
            transform: translateY(-3px);
            box-shadow:0 15px 35px #00eaff55;
        }

        .message {
            padding:12px;
            text-align:center;
            margin-bottom:20px;
            border-radius:8px;
            font-weight:600;
        }

        .success { background:#d4edda; color:#155724; border:1px solid #c3e6cb; }
        .error { background:#f8d7da; color:#721c24; border:1px solid #f5c6cb; }

        h3 {
            margin-top:40px;
            color:#e6e9ff;
            font-weight:700;
            text-align:center;
            margin-bottom:20px;
        }

        table {
            width:100%;
            border-collapse: collapse;
            backdrop-filter: blur(4px);
        }

        th {
            background: linear-gradient(135deg, #6a11cb, #00c6ff);
            color: #fff;
            padding:14px;
            font-size:1rem;
            font-weight:700;
        }

        td {
            padding:12px;
            text-align:center;
            color:#f0f4ff;
            background: rgba(255,255,255,0.06);
            border-bottom:1px solid rgba(255,255,255,0.15);
        }

        tr:hover td {
            background: rgba(255,255,255,0.12);
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Create Shift</h2>

   
    <%
        String message = request.getParameter("message");
        String error = request.getParameter("error");
        if(message != null){ %>
            <div class="message success"><%= message %></div>
    <%  } 
        if(error != null){ %>
            <div class="message error"><%= error %></div>
    <% } %>

  
    <form action="<%=request.getContextPath()%>/ShiftServlet" method="post">
        <label>Select Employee</label>
        <select name="employeeId" required>
            <option value="">-- Select Employee --</option>
            <%
                try (Connection con = DBConnect.getConnection();
                     PreparedStatement ps = con.prepareStatement("SELECT employee_id, name FROM employees ORDER BY name ASC");
                     ResultSet rs = ps.executeQuery()) {
                    while(rs.next()) {
            %>
                <option value="<%=rs.getInt("employee_id")%>">
                    <%= rs.getString("name") %> (ID: <%=rs.getInt("employee_id")%>)
                </option>
            <%
                    }
                } catch(Exception e) {
                    out.println("<option>Error loading employees</option>");
                }
            %>
        </select>

        <label>Shift Date</label>
        <input type="date" name="shiftDate" required>

        <label>Start Time</label>
        <input type="time" name="startTime" required>

        <label>End Time</label>
        <input type="time" name="endTime" required>

        <button type="submit">Create Shift</button>
    </form>

 
    <h3>Existing Shifts</h3>

    <table>
        <thead>
        <tr>
            <th>Shift ID</th>
            <th>Employee ID</th>
            <th>Employee Name</th>
            <th>Date</th>
            <th>Start</th>
            <th>End</th>
        </tr>
        </thead>
        <tbody>
        <%
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            try (Connection con = DBConnect.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM shift_schedule ORDER BY shift_date DESC")) {
                while(rs.next()){
        %>
        <tr>
            <td><%= rs.getInt("shift_id") %></td>
            <td><%= rs.getInt("employee_id") %></td>
            <td><%= rs.getString("employee_name") %></td>
            <td><%= sdf.format(rs.getDate("shift_date")) %></td>
            <td><%= rs.getString("start_time") %></td>
            <td><%= rs.getString("end_time") %></td>
        </tr>
        <%
                }
            } catch(Exception e){
                out.println("<tr><td colspan='6'>Error fetching shifts</td></tr>");
            }
        %>
        </tbody>
    </table>

</div>

</body>
</html>
