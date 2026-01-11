<%@ page import="java.sql.*, java.text.SimpleDateFormat, utils.DBConnect" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    int shiftId = Integer.parseInt(request.getParameter("shift_id"));
    int employeeId = 0;
    String shiftDate = "";
    String startTime = "";
    String endTime = "";

    try (Connection con = DBConnect.getConnection();
         PreparedStatement ps = con.prepareStatement("SELECT * FROM shift_schedule WHERE shift_id=?")) {
        ps.setInt(1, shiftId);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            employeeId = rs.getInt("employee_id");
            shiftDate = rs.getDate("shift_date").toString();

            
            String st = rs.getString("start_time");
            if(st != null && st.length() == 5) st = st + ":00";
            startTime = st != null ? st : "00:00:00";

            String et = rs.getString("end_time");
            if(et != null && et.length() == 5) et = et + ":00";
            endTime = et != null ? et : "00:00:00";
        }
    } catch(Exception e){
        e.printStackTrace(response.getWriter());
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Shift</title>
    <style>
        body { font-family: Arial; background:#f4f6f8; margin:0; padding:0; }
        .container { max-width: 500px; margin:50px auto; background:#fff; padding:20px; border-radius:10px; box-shadow:0 4px 10px rgba(0,0,0,0.1); }
        label { display:block; margin:10px 0 5px; font-weight:bold; }
        input[type="number"], input[type="date"], input[type="time"] { width:100%; padding:8px; border-radius:5px; border:1px solid #ccc; }
        button { margin-top:15px; padding:10px 15px; background:#28a745; color:#fff; border:none; border-radius:5px; cursor:pointer; }
        button:hover { background:#218838; }
    </style>
</head>
<body>
<div class="container">
    <h2>Edit Shift</h2>
    <form action="<%=request.getContextPath()%>/EditShiftServlet" method="post">
        <input type="hidden" name="shift_id" value="<%=shiftId%>">

        <label>Employee ID</label>
        <input type="number" name="employeeId" value="<%=employeeId%>" required>

        <label>Shift Date</label>
        <input type="date" name="shiftDate" value="<%=shiftDate%>" required>

        <label>Start Time</label>
        <input type="time" name="startTime" value="<%=startTime.substring(0,5)%>" required>

        <label>End Time</label>
        <input type="time" name="endTime" value="<%=endTime.substring(0,5)%>" required>

        <button type="submit">Update Shift</button>
    </form>
</div>
</body>
</html>
