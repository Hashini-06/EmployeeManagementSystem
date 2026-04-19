package com.example;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/addEmployee")
public class AddEmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String salaryStr = request.getParameter("salary");

        // 🔴 FIX FOR NULL ERROR
        if (salaryStr == null || salaryStr.trim().isEmpty()) {
            response.getWriter().println("Salary is required!");
            return;
        }

        double salary = 0;

        try {
            salary = Double.parseDouble(salaryStr);
        } catch (Exception e) {
            response.getWriter().println("Invalid salary!");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/myprojectdb",
                "root",
                "Hashini@06"
            );

            String sql = "INSERT INTO employee(name, salary) VALUES (?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, name);
            ps.setDouble(2, salary);

            ps.executeUpdate();

            conn.close();

            // Redirect after success
            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}