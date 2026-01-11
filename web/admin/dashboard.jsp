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
    <title>Admin Dashboard - Shift Management</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard-container {
            width: 100%;
            max-width: 1100px;
            padding: 40px;
            text-align: center;
            background: rgba(255, 255, 255, 0.13);
            backdrop-filter: blur(16px);
            border-radius: 20px;
            border: 1px solid rgba(255,255,255,0.25);
            box-shadow: 0 25px 50px rgba(0,0,0,0.25);
        }

        .dashboard-header h2 {
            color: #e0e8ff;
            font-size: 2.6rem;
            font-weight: 700;
            text-shadow: 0 3px 10px rgba(0,0,0,0.4);
        }

        .dashboard-header p {
            color: #f2f4ff;
            font-size: 1.15rem;
        }

        .dashboard-buttons {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-top: 40px;
        }

        .aurora-btn {
            position: relative;
            overflow: hidden;
            height: 130px;
            border-radius: 18px;
            font-size: 1.25rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            border: none;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
        }

        .aurora-btn::before {
            content:'';
            position:absolute;
            top:-50%;
            left:-50%;
            width:200%;
            height:200%;
            background: rgba(255,255,255,0.1);
            transform: rotate(45deg);
            filter: blur(30px);
            transition: all 0.5s ease;
            pointer-events: none;
        }

        .aurora-btn:hover::before {
            top:-30%;
            left:-30%;
            width:260%;
            height:260%;
        }

        .aurora-btn:hover {
            transform: translateY(-5px);
            box-shadow: 0 18px 40px rgba(0,0,0,0.35);
        }

        
        .aurora-btn:nth-child(1) { background: linear-gradient(135deg, #00eaff, #6a11cb); }
        .aurora-btn:nth-child(2) { background: linear-gradient(135deg, #a855f7, #6a11cb); }
        .aurora-btn:nth-child(3) { background: linear-gradient(135deg, #ff0844, #ffb199); }
        .aurora-btn:nth-child(4) { background: linear-gradient(135deg, #f6d365, #fda085); }

        .welcome-card {
            background: rgba(255,255,255,0.18);
            border-radius: 20px;
            margin-top: 40px;
            padding: 35px 25px;
            border: 1px solid rgba(255,255,255,0.35);
            backdrop-filter: blur(14px);
            transition: 0.3s;
        }

        .welcome-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 18px 40px rgba(0,0,0,0.25);
        }

        .welcome-card h4 {
            color: #e0e8ff;
            font-weight: 700;
        }

        .welcome-card p {
            color: #f2f4ff;
            font-size: 1.1rem;
            line-height: 1.6;
        }
    </style>
</head>
<body>

<div class="dashboard-container">
    <div class="dashboard-header mb-4">
        <h2>Admin Dashboard</h2>
        <p>Manage shifts, attendance, and reports effortlessly</p>
    </div>

    <div class="dashboard-buttons">
        <a href="shifts.jsp" class="aurora-btn">Create Shift</a>
        <a href="viewshifts.jsp" class="aurora-btn">View/Edit Shifts</a>
        <a href="report.jsp" class="aurora-btn">Generate Reports</a>
        <a href="<%=request.getContextPath()%>/LogoutServlet" class="aurora-btn">Logout</a>
    </div>

    <div class="welcome-card mt-5">
        <h4>Welcome, Admin!</h4>
        <p>Everything you need to manage shifts, monitor attendance, and run smooth operations.</p>
    </div>
</div>

</body>
</html>
