<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("user") == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
    background: #f4f6f9;
}

.sidebar {
    height: 100vh;
    background: #343a40;
    color: white;
    padding: 20px;
    position: fixed;
    width: 220px;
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
    margin-left: 240px;
    padding: 20px;
}

.card-box {
    border-radius: 12px;
    padding: 20px;
    color: white;
}

</style>

</head>

<body>

<!-- 🔷 SIDEBAR -->
<div class="sidebar">
    <h4>Admin Panel</h4>
    <a href="#"><i class="fa fa-home"></i> Dashboard</a>
    <a href="index.jsp"><i class="fa fa-plus"></i> Add Employee</a>
    <a href="logout"><i class="fa fa-sign-out"></i> Logout</a>
</div>

<!-- 🔷 MAIN CONTENT -->
<div class="content">

<h2 class="mb-4">Dashboard</h2>

<!-- 🔥 STATS -->
<div class="row mb-4">

    <div class="col-md-4">
        <div class="card-box bg-primary">
            <h5>Total Employees</h5>
<%
int count = 0;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/myprojectdb",
        "root",
        "Hashini@06"
    );
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM employee");

    if(rs.next()){
        count = rs.getInt(1);
    }
    conn.close();
} catch(Exception e){}
%>
            <h2><%= count %></h2>
        </div>
    </div>

</div>

<!-- 📊 TABLE -->
<table class="table table-bordered table-hover bg-white text-center">

<tr class="table-dark">
    <th>ID</th>
    <th>Name</th>
    <th>Salary</th>
    <th>Action</th>
</tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/myprojectdb",
        "root",
        "Hashini@06"
    );

    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM employee");

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td> <%= rs.getDouble("salary") %></td>

    <td>
        <a href="editEmployee.jsp?id=<%= rs.getInt("id") %>"
           class="btn btn-success btn-sm"><i class="fa fa-edit"></i></a>

        <a href="deleteEmployee?id=<%= rs.getInt("id") %>"
           class="btn btn-danger btn-sm"
           onclick="return confirm('Delete?')"><i class="fa fa-trash"></i></a>
    </td>
</tr>

<%
    }
    conn.close();
} catch(Exception e){
    out.println(e);
}
%>

</table>

</div>

</body>
</html>