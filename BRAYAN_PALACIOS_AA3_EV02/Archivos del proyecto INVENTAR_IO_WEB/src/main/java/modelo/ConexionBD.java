package modelo;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConexionBD {

    private final String URL =
            "jdbc:mysql://localhost:3306/inventario";

    private final String USUARIO =
            "root";

    private final String CONTRASENA =
            "";

    public Connection conectar() {

        Connection conexion = null;

        try {

            Class.forName(
                    "com.mysql.cj.jdbc.Driver"
            );

            conexion = DriverManager.getConnection(
                    URL,
                    USUARIO,
                    CONTRASENA
            );

            System.out.println(
                    "Conexion exitosa"
            );

        } catch (Exception error) {

            System.out.println(
                    "Error en la conexion: "
                            + error
            );
        }

        return conexion;
    }
}