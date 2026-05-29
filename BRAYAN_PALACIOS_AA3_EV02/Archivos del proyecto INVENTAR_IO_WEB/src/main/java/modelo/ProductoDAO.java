package modelo;

import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {

    private static List<Producto> listaProductos =
            new ArrayList<>();

    private static int contadorId = 1;

    // Registrar producto

    public void insertarProducto(

            String nombre,
            int cantidad,
            double precio

    ) {

        Producto producto =
                new Producto(
                        contadorId++,
                        nombre,
                        cantidad,
                        precio
                );

        listaProductos.add(producto);
    }

    // Obtener productos

    public List<Producto> obtenerProductos() {

        return listaProductos;
    }

    // Eliminar producto

    public void eliminarProducto(int id) {

        for (int i = 0; i < listaProductos.size(); i++) {

            if (listaProductos.get(i).getId() == id) {

                listaProductos.remove(i);

                break;
            }
        }
    }

    // Contar productos

    public int totalProductos() {

        return listaProductos.size();
    }
}