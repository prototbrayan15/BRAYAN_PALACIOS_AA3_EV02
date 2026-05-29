package controlador;

import modelo.ProductoDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    ProductoDAO productoDAO =
            new ProductoDAO();

    // Método encargado de procesar
// el registro de productos

    @Override
    protected void doPost(

            HttpServletRequest request,
            HttpServletResponse response

    ) throws ServletException, IOException {

        // Captura de datos enviados desde el formulario

        String nombre =
                request.getParameter("nombre");

        int cantidad =
                Integer.parseInt(
                        request.getParameter("cantidad")
                );

        double precio =
                Double.parseDouble(
                        request.getParameter("precio")
                );

        // Registro del producto en la lista dinámicaresponse.setContentType("text/html");

        productoDAO.insertarProducto(
                nombre,
                cantidad,
                precio
        );

        // Generación de página visual de éxito

        response.setContentType("text/html");

        PrintWriter salida =
                response.getWriter();

        salida.println("" +

                "<html>" +

                "<head>" +

                "<title>Producto Registrado</title>" +

                "<style>" +

                "*{" +
                "margin:0;" +
                "padding:0;" +
                "box-sizing:border-box;" +
                "}" +

                "body{" +

                "font-family:Arial,sans-serif;" +

                "background:" +

                "linear-gradient(135deg,#1b5e20,#4caf50);" +

                "height:100vh;" +

                "display:flex;" +

                "justify-content:center;" +

                "align-items:center;" +

                "overflow:hidden;" +

                "}" +

                ".contenedor{" +

                "background:white;" +

                "width:500px;" +

                "padding:45px;" +

                "border-radius:30px;" +

                "text-align:center;" +

                "box-shadow:0px 10px 30px rgba(0,0,0,0.35);" +

                "animation:entrada 0.8s ease;" +

                "position:relative;" +

                "}" +

                ".icono{" +

                "font-size:90px;" +

                "margin-bottom:25px;" +

                "animation:rebote 2s infinite;" +

                "}" +

                "h1{" +

                "color:#1b5e20;" +

                "font-size:38px;" +

                "margin-bottom:15px;" +

                "}" +

                "p{" +

                "font-size:18px;" +

                "color:#555;" +

                "line-height:1.6;" +

                "margin-bottom:35px;" +

                "}" +

                ".boton{" +

                "display:inline-block;" +

                "padding:16px 35px;" +

                "background:" +

                "linear-gradient(135deg,#2e7d32,#43a047);" +

                "color:white;" +

                "text-decoration:none;" +

                "border-radius:15px;" +

                "font-size:18px;" +

                "font-weight:bold;" +

                "transition:0.3s;" +

                "}" +

                ".boton:hover{" +

                "transform:scale(1.08);" +

                "background:" +

                "linear-gradient(135deg,#1b5e20,#2e7d32);" +

                "}" +

                "@keyframes entrada{" +

                "from{" +

                "opacity:0;" +

                "transform:translateY(40px) scale(0.9);" +

                "}" +

                "to{" +

                "opacity:1;" +

                "transform:translateY(0px) scale(1);" +

                "}" +

                "}" +

                "@keyframes rebote{" +

                "0%{" +
                "transform:translateY(0px);" +
                "}" +

                "50%{" +
                "transform:translateY(-12px);" +
                "}" +

                "100%{" +
                "transform:translateY(0px);" +
                "}" +

                "}" +

                "</style>" +

                "</head>" +

                "<body>" +

                "<div class='contenedor'>" +

                "<div class='icono'>\uD83D\uDCE6</div>" +

                "<h1>Producto Registrado</h1>" +

                "<p>" +

                "El producto fue registrado correctamente " +

                "en el sistema INVENTAR-IO." +

                "</p>" +

                "<a class='boton' href='ProductoServlet'>" +

                "Volver al sistema" +

                "</a>" +

                "</div>" +

                "</body>" +

                "</html>"
        );
    }

    // Método encargado de mostrar
// los productos en index.jsp

    @Override
    protected void doGet(

            HttpServletRequest request,
            HttpServletResponse response

    ) throws ServletException, IOException {

        request.setAttribute(

                "productos",

                productoDAO.obtenerProductos()
        );

        request.setAttribute(

                "total",

                productoDAO.totalProductos()
        );

        request.getRequestDispatcher(
                "index.jsp"
        ).forward(request,response);
    }
}
