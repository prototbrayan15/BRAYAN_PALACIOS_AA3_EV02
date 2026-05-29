package controlador;

import modelo.ProductoDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/EliminarProductoServlet")
public class EliminarProductoServlet extends HttpServlet {

    ProductoDAO productoDAO =
            new ProductoDAO();

    @Override
    protected void doGet(

            HttpServletRequest request,
            HttpServletResponse response

    ) throws ServletException, IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id")
                );

        productoDAO.eliminarProducto(id);

        response.sendRedirect(
                "ProductoServlet"
        );
    }
}