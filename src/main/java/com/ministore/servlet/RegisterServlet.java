package com.ministore.servlet;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final String jdbcURL = "jdbc:mysql://localhost:3306/mini_store"; // ton DB
    private final String dbUser = "root";
    private final String dbPassword = "ton_mdp"; // ton mot de passe MySQL

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (username.isEmpty() || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Tous les champs sont obligatoires !");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

            // Vérifier si email existe déjà
            String checkSQL = "SELECT * FROM app_user WHERE email=?";
            PreparedStatement psCheck = connection.prepareStatement(checkSQL);
            psCheck.setString(1, email);
            ResultSet rs = psCheck.executeQuery();

            if (rs.next()) {
                request.setAttribute("error", "Cet email est déjà utilisé !");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                connection.close();
                return;
            }

            // Ajouter l'utilisateur
            String sql = "INSERT INTO app_user (username, email, passwordHash, created_at) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, password); // pour un vrai projet, hache le mot de passe !
            ps.setTimestamp(4, Timestamp.valueOf(LocalDateTime.now()));

            ps.executeUpdate();
            connection.close();

            // Rediriger vers login
            response.sendRedirect("login.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur serveur, veuillez réessayer.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
