package com.example;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // ✅ safety
        if(username == null || password == null){
            response.getWriter().println("Form Error");
            return;
        }

        username = username.trim();
        password = password.trim();

        System.out.println("USER: " + username + " PASS: " + password);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/myprojectdb",
                "root",
                "Hashini@06"
            );

            String sql = "SELECT * FROM users WHERE username=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // ✅ create session
                HttpSession session = request.getSession();
                session.setAttribute("user", username);

                response.sendRedirect("viewEmployees.jsp");

            } else {
                response.getWriter().println("<h3>Invalid Login</h3>");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}