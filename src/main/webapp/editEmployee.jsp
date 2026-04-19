<%@ page import="java.sql.*" %>

<%
    // 🔐 protect page
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));

    String name = "";
    double salary = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/myprojectdb",
            "root",
            "Hashini@06"
        );

        PreparedStatement ps = conn.prepareStatement(
            "SELECT * FROM employee WHERE id=?"
        );
        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            name = rs.getString("name");
            salary = rs.getDouble("salary");
        }

        conn.close();

    } catch(Exception e){
        out.println(e);
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Employee</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
    background: linear-gradient(135deg, #ff758c, #ff7eb3);
    height: 100vh;
    display: flex;
}

.sidebar {
    width: 220px;
    background: #343a40;
    color: white;
    padding: 20px;
}

.sidebar h4 {
    text-align: center;
    margin-bottom: 30px;
}

.sidebar a {
    display: block;
    color: white;
    padding: 10px;
    margin: 5px 0;
    text-decoration: none;
    border-radius: 8px;
}

.sidebar a:hover {
    background: #495057;
}

.content {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;
}

.form-card {
    background: rgba(255,255,255,0.2);
    backdrop-filter: blur(10px);
    padding: 40px;
    border-radius: 15px;
    width: 400px;
    color: white;
    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
}

.form-control {
    border-radius: 10px;
}

.btn-custom {
    border-radius: 10px;
    transition: 0.3s;
}

.btn-custom:hover {
    transform: scale(1.05);
}
</style>

</head>

<body>

<!-- 🔷 SIDEBAR -->
<div class="sidebar">
    <h4>Admin Panel</h4>
    <a href="viewEmployees.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="index.jsp"><i class="fa fa-plus"></i> Add Employee</a>
    <a href="logout"><i class="fa fa-sign-out"></i> Logout</a>
</div>

<!-- 🔷 CONTENT -->
<div class="content">

<div class="form-card text-center">

    <h2 class="mb-4"> Edit Employee</h2>

    <form action="updateEmployee" method="post">

        <input type="hidden" name="id" value="<%= id %>">

        <input type="text" name="name"
               class="form-control mb-3"
               value="<%= name %>" required>

        <input type="number" name="salary"
               class="form-control mb-3"
               value="<%= salary %>" required>

        <button class="btn btn-warning w-100 btn-custom">
            <i class="fa fa-save"></i> Update
        </button>

    </form>

    <div class="mt-3">
        <a href="viewEmployees.jsp" class="btn btn-light w-100 btn-custom">
            <i class="fa fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>

</div>

</div>

</body>
</html>