package com.ministore.dao;

import com.ministore.model.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;
import java.sql.*;

public class UserDAO {

    private DataSource dataSource;

    public UserDAO() {
        try {
            Context ctx = new InitialContext();
            dataSource = (DataSource) ctx.lookup("java:/comp/env/jdbc/ministore");
        } catch (Exception e) {
            throw new RuntimeException("Erreur DataSource : " + e.getMessage());
        }
    }

    // ---------- REGISTER ----------
    public boolean register(User user) {
        String sql = "INSERT INTO app_user(username, email, password_hash) VALUES (?, ?, ?)";

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, BCrypt.hashpw(user.getPassword(), BCrypt.gensalt()));

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // ---------- LOGIN ----------
    public User login(String email, String password) {
        String sql = "SELECT * FROM app_user WHERE email = ?";

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String hash = rs.getString("password_hash");

                if (BCrypt.checkpw(password, hash)) {
                    User u = new User();
                    u.setId(rs.getInt("id"));
                    u.setUsername(rs.getString("username"));
                    u.setEmail(rs.getString("email"));
                    u.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                    return u;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null; // login incorrect
    }
}
