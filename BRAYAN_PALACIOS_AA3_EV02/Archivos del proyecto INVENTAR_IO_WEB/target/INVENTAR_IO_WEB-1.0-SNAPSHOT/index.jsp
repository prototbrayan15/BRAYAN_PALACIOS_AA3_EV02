<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>

<head>

    <title>INVENTAR-IO</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        .barra-superior{

            width:100%;

            background:
                    linear-gradient(
                            135deg,
                            #1b5e20,
                            #2e7d32
                    );

            color:white;

            padding:15px 40px;

            display:flex;

            justify-content:space-between;

            align-items:center;

            font-size:15px;

            font-weight:bold;

            box-shadow:
                    0px 4px 10px rgba(0,0,0,0.2);
        }

        .modal{

            position:fixed;

            top:0;
            left:0;

            width:100%;
            height:100%;

            background:
                    rgba(0,0,0,0.6);

            display:flex;

            justify-content:center;

            align-items:center;

            z-index:9999;

            animation:fadeIn 0.5s;
        }

        .contenido-modal{

            background:white;

            padding:45px;

            border-radius:25px;

            text-align:center;

            width:450px;

            box-shadow:
                    0px 15px 35px rgba(0,0,0,0.3);

            animation:subir 0.6s ease;
        }

        .contenido-modal h2{

            color:#1b5e20;

            margin-bottom:20px;

            font-size:34px;
        }

        .contenido-modal p{

            color:#555;

            line-height:1.6;

            margin-bottom:30px;

            font-size:17px;
        }

        @keyframes fadeIn{

            from{
                opacity:0;
            }

            to{
                opacity:1;
            }
        }

        @keyframes subir{

            from{

                transform:
                        translateY(40px)
                        scale(0.9);

                opacity:0;
            }

            to{

                transform:
                        translateY(0px)
                        scale(1);

                opacity:1;
            }
        }

        #pantallaCarga{

            position:fixed;

            top:0;
            left:0;

            width:100%;
            height:100%;

            background:
                    linear-gradient(
                            135deg,
                            #1b5e20,
                            #43a047
                    );

            display:flex;

            justify-content:center;

            align-items:center;

            flex-direction:column;

            z-index:10000;

            color:white;

            transition:1s;
        }

        .caja-loader{

            font-size:90px;

            margin-bottom:25px;

            animation:
                    girarCaja 2s infinite ease-in-out;

            filter:
                    drop-shadow(
                            0px 10px 20px rgba(0,0,0,0.35)
                    );
        }

        #pantallaCarga h2{

            font-size:32px;

            letter-spacing:2px;
        }

        @keyframes girarCaja{

            0%{

                transform:
                        rotate(0deg)
                        scale(1);
            }

            25%{

                transform:
                        rotate(10deg)
                        scale(1.1);
            }

            50%{

                transform:
                        rotate(0deg)
                        scale(1);
            }

            75%{

                transform:
                        rotate(-10deg)
                        scale(1.1);
            }

            100%{

                transform:
                        rotate(0deg)
                        scale(1);
            }
        }

        .modal-eliminar{

            position:fixed;

            top:0;
            left:0;

            width:100%;
            height:100%;

            background:
                    rgba(0,0,0,0.6);

            display:none;

            justify-content:center;

            align-items:center;

            z-index:99999;
        }

        .contenido-eliminar{

            background:white;

            width:420px;

            padding:40px;

            border-radius:25px;

            text-align:center;

            animation:subirModal 0.4s ease;

            box-shadow:
                    0px 15px 35px rgba(0,0,0,0.3);
        }

        .contenido-eliminar h2{

            color:#1b5e20;

            margin-bottom:20px;

            font-size:30px;
        }

        .contenido-eliminar p{

            color:#555;

            font-size:17px;

            margin-bottom:30px;
        }

        .botones-modal{

            display:flex;

            justify-content:center;

            gap:20px;
        }

        .btn-si{

            background:#c62828;

            color:white;

            border:none;

            padding:14px 25px;

            border-radius:12px;

            cursor:pointer;

            font-size:15px;

            transition:0.3s;
        }

        .btn-si:hover{

            transform:scale(1.05);

            background:#b71c1c;
        }

        .btn-no{

            background:#2e7d32;

            color:white;

            border:none;

            padding:14px 25px;

            border-radius:12px;

            cursor:pointer;

            font-size:15px;

            transition:0.3s;
        }

        .btn-no:hover{

            transform:scale(1.05);

            background:#1b5e20;
        }

        @keyframes subirModal{

            from{

                transform:
                        translateY(30px)
                        scale(0.9);

                opacity:0;
            }

            to{

                transform:
                        translateY(0px)
                        scale(1);

                opacity:1;
            }
        }

        body{

            font-family:Arial,sans-serif;
            background:
                    linear-gradient(
                            135deg,
                            #e8f5e9,
                            #c8e6c9
                    );

            min-height:100vh;
        }

        .navbar{

            width:100%;
            background:#1b5e20;
            padding:18px 40px;
            display:flex;
            align-items:center;
            justify-content:space-between;

            box-shadow:0px 3px 10px rgba(0,0,0,0.2);
        }

        .navbar h1{

            color:white;
            font-size:30px;
            letter-spacing:2px;
        }

        .contenedor{

            width:90%;
            max-width:1200px;
            margin:40px auto;
        }

        .hero{

            display:flex;
            align-items:center;
            justify-content:space-between;
            gap:40px;
            margin-bottom:50px;
        }

        .texto-hero{

            flex:1;
        }

        .texto-hero h2{

            font-size:48px;
            color:#1b5e20;
            margin-bottom:20px;
        }

        .texto-hero p{

            font-size:20px;
            color:#444;
            line-height:1.6;
        }

        .logo{

            flex:1;
            text-align:center;
        }

        .logo img{

            width:460px;

            background:transparent;

            mix-blend-mode:multiply;

            filter:
                    drop-shadow(0px 10px 25px rgba(0,0,0,0.35));

            animation:flotar 5s infinite ease-in-out;
        }

        @keyframes flotar{

            0%{
                transform:translateY(0px);
            }

            50%{
                transform:translateY(-15px);
            }

            100%{
                transform:translateY(0px);
            }
        }

        .contenedor-formulario{

            background:white;
            padding:40px;
            border-radius:25px;
            box-shadow:0px 10px 25px rgba(0,0,0,0.2);
            margin-bottom:50px;

            transition:0.3s;
        }
        .contenedor-formulario:hover{

            transform:translateY(-5px);

            box-shadow:
                    0px 15px 35px rgba(0,0,0,0.25);
        }
        .contenedor-formulario h2{

            text-align:center;
            color:#1b5e20;
            margin-bottom:30px;
            font-size:35px;
        }

        .grupo{

            margin-bottom:20px;
        }

        label{

            display:block;
            margin-bottom:8px;
            color:#2e7d32;
            font-weight:bold;
            font-size:16px;
        }

        input{

            width:100%;
            padding:15px;
            border-radius:12px;
            border:1px solid #ccc;
            font-size:16px;
            transition:0.3s;
        }

        input:focus{

            border:1px solid #2e7d32;
            outline:none;

            box-shadow:0px 0px 8px rgba(46,125,50,0.4);
        }

        button{

            width:100%;
            padding:16px;
            border:none;
            border-radius:15px;
            background:
                    linear-gradient(
                            135deg,
                            #2e7d32,
                            #43a047
                    );

            color:white;
            font-size:18px;
            cursor:pointer;
            transition:0.3s;
            font-weight:bold;
        }

        button:hover{

            transform:
                    scale(1.03)
                    translateY(-2px);

            box-shadow:
                    0px 10px 20px rgba(46,125,50,0.4);

            background:
                    linear-gradient(
                            135deg,
                            #1b5e20,
                            #2e7d32
                    );
        }

        .tabla-productos{

            background:white;
            padding:35px;
            border-radius:25px;
            box-shadow:0px 10px 25px rgba(0,0,0,0.2);
        }

        .tabla-productos h2{

            text-align:center;
            color:#1b5e20;
            margin-bottom:25px;
            font-size:32px;
        }

        #buscador{

            width:100%;

            padding:18px;

            margin-bottom:25px;

            border:none;

            border-radius:15px;

            font-size:16px;

            box-shadow:
                    0px 5px 15px rgba(0,0,0,0.12);

            outline:none;

            transition:0.3s;
        }

        #buscador:focus{

            transform:scale(1.01);

            box-shadow:
                    0px 8px 20px rgba(46,125,50,0.3);
        }

        table{

            tr{

                transition:0.3s;
            }

            tr:hover{

                background:#f1f8e9;

                transform:scale(1.01);
            }

            width:100%;
            border-collapse:collapse;
        }

        th{

            background:#2e7d32;
            color:white;
            padding:16px;
            font-size:16px;
        }

        td{

            vertical-align:middle;
            
            padding:18px;
            text-align:center;
            border-bottom:1px solid #ddd;
        }

        tr:hover{

            background:#e8f5e9;

            transform:scale(1.01);

            transition:0.2s;
        }

        .estadisticas{

            display:flex;
            gap:25px;
            margin-bottom:40px;
            flex-wrap:wrap;
        }

        .card{

            flex:1;
            min-width:250px;

            background:white;

            padding:30px;

            border-radius:22px;

            box-shadow:
                    0px 10px 25px rgba(0,0,0,0.18);

            transition:0.3s;
        }

        .card:hover{

            transform:
                    translateY(-8px)
                    scale(1.02);

            box-shadow:
                    0px 15px 35px rgba(0,0,0,0.25);
        }

        .card h3{

            color:#1b5e20;

            margin-bottom:15px;

            font-size:28px;
        }

        .card p{

            color:#555;

            font-size:16px;

            line-height:1.5;
        }

        .btn-eliminar{

            background:
                    linear-gradient(
                            135deg,
                            #c62828,
                            #e53935
                    );

            color:white;

            padding:10px 18px;

            border-radius:12px;

            text-decoration:none;

            font-size:14px;

            font-weight:bold;

            transition:0.3s;
        }

        .btn-eliminar:hover{

            transform:scale(1.05);

            box-shadow:
                    0px 8px 18px rgba(198,40,40,0.4);
        }

        .info-proyecto{

            width:90%;

            margin:50px auto;

            background:white;

            padding:35px;

            border-radius:20px;

            box-shadow:
                    0px 10px 25px rgba(0,0,0,0.12);

            text-align:center;
        }

        .info-proyecto h2{

            color:#1b5e20;

            margin-bottom:20px;

            font-size:32px;
        }

        .info-proyecto p{

            color:#555;

            line-height:1.8;

            font-size:16px;

            margin-bottom:25px;
        }

        .tecnologias{

            display:flex;

            justify-content:center;

            gap:12px;

            flex-wrap:wrap;
        }

        .tecnologias span{

            background:#2e7d32;

            color:white;

            padding:10px 18px;

            border-radius:30px;

            font-size:14px;

            font-weight:bold;
        }

        footer{

            margin-top:50px;
            text-align:center;
            padding:25px;
            color:#555;
            font-size:15px;
        }

        footer{

            width:100%;

            margin-top:50px;

            padding:25px;

            text-align:center;

            background:
                    linear-gradient(
                            135deg,
                            #1b5e20,
                            #43a047
                    );

            color:white;

            font-size:15px;

            box-shadow:
                    0px -5px 15px rgba(0,0,0,0.2);
        }

        footer p{

            margin:8px;
        }

        .toast.mostrar{

            visibility:visible;

            opacity:1;

            top:80px;
        }

    </style>

</head>

<body>

<div id="pantallaCarga">

    <div class="loader"></div>

    <div class="caja-loader">

        📦

    </div>

    <h2>

        Cargando INVENTAR-IO...

    </h2>

</div>

<div class="barra-superior">

    <span>

        Sistema INVENTAR-IO activo

    </span>

    <span id="fechaHora"></span>

</div>

<div class="navbar">

    <h1>INVENTAR-IO</h1>

</div>

<div class="estadisticas">

    <div class="card">

        <h3>📦 Productos</h3>

        <p>

            Productos registrados:
            <strong>

                <%= request.getAttribute("total") %>

            </strong>

        </p>

    </div>

    <div class="card">

        <h3>🟢 Sistema</h3>

        <p>Servidor funcionando correctamente</p>

    </div>

    <div class="card">

        <h3>⚡ Gestión</h3>

        <p>Control eficiente de inventario</p>

    </div>

</div>

<div class="contenedor">

    <div class="hero">

        <div class="texto-hero">

            <h2>
                Control Total de tu Inventario
            </h2>

            <p>
                INVENTAR-IO es una plataforma web
                diseñada para optimizar el registro,
                control y visualización de productos,
                permitiendo una administración
                organizada, rápida y eficiente
                del inventario empresarial.
            </p>

        </div>

        <div class="logo">

            <img src="img/logo.png">

        </div>

    </div>

    <div class="contenedor-formulario">

        <h2>Registrar Producto</h2>

        <form action="ProductoServlet" method="post">

            <div class="grupo">

                <label>Nombre del producto</label>

                <input
                        type="text"
                        name="nombre"
                        placeholder="Ingrese el nombre del producto"
                        required
                >

            </div>

            <div class="grupo">

                <label>Cantidad</label>

                <input
                        type="number"
                        name="cantidad"
                        placeholder="Ingrese la cantidad"
                        required
                >

            </div>

            <div class="grupo">

                <label>Precio</label>

                <input
                        type="number"
                        step="0.01"
                        name="precio"
                        placeholder="Ingrese el precio"
                        required
                >

            </div>

            <button type="submit">

                Registrar Producto

            </button>

        </form>

    </div>

    <div class="tabla-productos">

        <h2>Productos Registrados</h2>

        <input

                type="text"

                id="buscador"

                placeholder="Buscar producto..."

                onkeyup="buscarProductos()"

        />

        <table>

            <tr>

                <th>ID</th>
                <th>Producto</th>
                <th>Cantidad</th>
                <th>Precio</th>
                <th>Acciones</th>

            </tr>

            <%

                java.util.List<modelo.Producto> productos =

                        (java.util.List<modelo.Producto>)
                                request.getAttribute("productos");

                if(productos != null && !productos.isEmpty()){

                    for(modelo.Producto producto : productos){

            %>

            <tr>

                <td>
                    <%= producto.getId() %>
                </td>

                <td>
                    <%= producto.getNombre() %>
                </td>

                <td>
                    <%= producto.getCantidad() %>
                </td>

                <td>
                    $ <%= producto.getPrecio() %>
                </td>

                <td>

                    <button

                            class="btn-eliminar"

                            onclick="abrirModalEliminar(

                                <%= producto.getId() %>

                                    )"
                    >

                        Eliminar

                        </button>

                    </button>

                </td>

            </tr>

            <%

                }

            }else{

            %>

            <tr>

                <td colspan="4">

                    No hay productos registrados actualmente.

                </td>

            </tr>

            <%

                }

            %>

        </table>

    </div>

    <div class="info-proyecto">

        <h2>

            Sobre INVENTAR-IO WEB

        </h2>

        <p>

            INVENTAR-IO WEB es un sistema
            desarrollado para la gestión y
            control de inventario en tiendas
            y negocios. Permite registrar,
            visualizar y eliminar productos
            de manera dinámica mediante una
            interfaz moderna e intuitiva.

        </p>

        <div class="tecnologias">

            <span>Java</span>

            <span>JSP</span>

            <span>Servlets</span>

            <span>MVC</span>

            <span>DAO</span>

            <span>HTML</span>

            <span>CSS</span>

        </div>

    </div>

    <footer>

        INVENTAR-IO © 2026 |
        Sistema web desarrollado en Java Web
        utilizando JSP, Servlets y arquitectura MVC.

    </footer>

</div>

<script>

    function buscarProductos(){

        let input =
            document.getElementById("buscador");

        let filtro =
            input.value.toLowerCase();

        let tabla =
            document.querySelector("table");

        let filas =
            tabla.getElementsByTagName("tr");

        for(let i = 1; i < filas.length; i++){

            let texto =
                filas[i].textContent
                    .toLowerCase();

            if(texto.includes(filtro)){

                filas[i].style.display = "";

            }else{

                filas[i].style.display = "none";
            }
        }
    }

</script>
<script>

    function actualizarHora(){

        let fecha = new Date();

        let opciones = {

            weekday:'long',
            year:'numeric',
            month:'long',
            day:'numeric',

            hour:'2-digit',
            minute:'2-digit',
            second:'2-digit'
        };

        document.getElementById(
            "fechaHora"
        ).innerHTML =

            fecha.toLocaleDateString(
                'es-CO',
                opciones
            );
    }

    setInterval(
        actualizarHora,
        1000
    );

    actualizarHora();

</script>

<script>

    function cerrarModal(){

        document.getElementById(
            "modalBienvenida"
        ).style.display = "none";
    }

</script>

<script>

    window.addEventListener("load", function(){

        // Verificar si ya se mostró

        if(sessionStorage.getItem("inicioMostrado")){

            document.getElementById(
                "pantallaCarga"
            ).style.display = "none";

            document.getElementById(
                "modalBienvenida"
            ).style.display = "none";

        }else{

            sessionStorage.setItem(
                "inicioMostrado",
                "true"
            );

            setTimeout(function(){

                document.getElementById(
                    "pantallaCarga"
                ).style.opacity = "0";

                setTimeout(function(){

                    document.getElementById(
                        "pantallaCarga"
                    ).style.display = "none";

                },1000);

            },1800);
        }
    });

</script>

<script>

    function confirmarEliminacion(){

        return confirm(

            "¿Deseas eliminar este producto del inventario?"

        );
    }

</script>

<div id="modalEliminar" class="modal-eliminar">

    <div class="contenido-eliminar">

        <h2>

            ⚠ Confirmar eliminación

        </h2>

        <p>

            ¿Deseas eliminar este producto
            del inventario?

        </p>

        <div class="botones-modal">

            <button
                    class="btn-si"

                    onclick="confirmarEliminar()"
            >

                Sí, eliminar

            </button>

            <button
                    class="btn-no"

                    onclick="cerrarModalEliminar()"
            >

                Cancelar

            </button>

        </div>

    </div>

</div>

<script>

    let idEliminar = 0;

    function abrirModalEliminar(id){

        idEliminar = id;

        document.getElementById(
            "modalEliminar"
        ).style.display = "flex";
    }

    function cerrarModalEliminar(){

        document.getElementById(
            "modalEliminar"
        ).style.display = "none";
    }

    function confirmarEliminar(){

        window.location.href =

            "EliminarProductoServlet?id="

            + idEliminar;
    }

</script>

<footer>

    <p>

        © 2026 INVENTAR-IO WEB |
        Sistema Inteligente de Inventario

    </p>

    <p>

        Desarrollado por Brayan Stiven
        Palacios Reyes,
        Andres Felipe Posada Rodriguez
        y Daniel Santiago Paredes Daza 🚀

    </p>

</footer>

<script>

    function mostrarMensaje(texto){

        alert(texto);
    }

</script>

<div id="toast" class="toast"></div>

</body>

<div id="modalBienvenida" class="modal">

    <div class="contenido-modal">

        <h2>

            Bienvenido a INVENTAR-IO 🚀

        </h2>

        <p>

            Sistema web inteligente para la
            gestión y control de inventario.

        </p>

        <button onclick="cerrarModal()">

            Ingresar al sistema

        </button>

    </div>

</div>

</html>