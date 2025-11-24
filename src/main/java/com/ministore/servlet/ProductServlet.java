package com.ministore.servlet;

import com.ministore.dao.ProductDAO;
import com.ministore.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if ("new".equals(action)) {
            // Formulaire création
            req.getRequestDispatcher("WEB-INF/views/product/form.jsp").forward(req, resp);

        } else if ("edit".equals(action)) {
            // Formulaire édition
            int id = Integer.parseInt(req.getParameter("id"));
            Product p = productDAO.findById(id);
            req.setAttribute("product", p);
            req.getRequestDispatcher("WEB-INF/views/product/form.jsp").forward(req, resp);

        } else {
            // Liste
            List<Product> list = productDAO.findAll();
            req.setAttribute("products", list);
            req.getRequestDispatcher("WEB-INF/views/product/list.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if ("update".equals(action)) {

            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));
            String description = req.getParameter("description");

            Product p = new Product(id, name, price, description, null);
            productDAO.update(p);

        } else if ("delete".equals(action)) {

            int id = Integer.parseInt(req.getParameter("id"));
            productDAO.delete(id);

        } else {
            // CREATE
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));
            String description = req.getParameter("description");

            Product p = new Product(name, price, description);
            productDAO.save(p);
        }

        resp.sendRedirect("products");
    }
}
