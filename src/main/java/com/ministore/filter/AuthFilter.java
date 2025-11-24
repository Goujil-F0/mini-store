package com.ministore.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getRequestURI();
        HttpSession session = req.getSession(false);

        // Pages publiques
        boolean publicPath =
                path.contains("login") ||
                        path.contains("css") ||
                        path.contains("js") ||
                        path.contains("images");

        // Vérifier authentification
        boolean loggedIn = (session != null && session.getAttribute("user") != null);

        if (!loggedIn && !publicPath) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        chain.doFilter(request, response);
    }
}
