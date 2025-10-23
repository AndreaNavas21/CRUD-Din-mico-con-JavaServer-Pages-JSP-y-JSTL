<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="WEB-INF/jspf/conexion.jspf" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Sistema Universitario</title>
    <!-- Bootstrap 4 CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f4f7fa;
            color: #333;
            font-family: 'Arial', sans-serif;
        }
        .container {
            margin-top: 50px;
            max-width: 1200px;
        }
        .header-title {
            background: linear-gradient(45deg, #4facfe, #00f2fe);
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            color: #fff;
        }
        .table {
            background-color: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        .table th {
            background-color: #4facfe;
            color: #fff;
            text-align: center;
        }
        .table td {
            vertical-align: middle;
            transition: background-color 0.3s;
        }
        .table tr:hover {
            background-color: #e9f5ff;
        }
        .btn-custom {
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
        }
        .btn-nuevo {
            background: linear-gradient(45deg, #64e281, #34d058);
            border: none;
            color: #fff;
        }
        .btn-editar {
            background: linear-gradient(45deg, #ffc107, #ffca2c);
            border: none;
            color: #333;
        }
        .btn-eliminar {
            background: linear-gradient(45deg, #dc3545, #ff4c61);
            border: none;
            color: #fff;
        }
    </style>
</head>

<body>
    <div class="container">
        <!-- Encabezado -->
        <div class="header-title mb-4">
            <h1>Sistema Universitario</h1>
            <h2>Datos de Profesores</h2>
        </div>

        <!-- Consulta SQL usando JSTL -->
        <sql:query var="result" scope="request" dataSource="${universidad}"> 
            SELECT 
                P.ID, 
                P.CEDULA AS cedula,
                P.NOMBRE AS nombre, 
                P.AREA AS area, 
                C.DESCRIPCION AS descripcion
            FROM PROFESOR P
            LEFT JOIN CATEGORIA C
            ON P.ID_CATEGORIA = C.ID
        </sql:query>

        <!-- Tabla de resultados -->
        <div class="table-responsive">
            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>Cédula</th>
                        <th>Nombre</th>
                        <th>Área</th>
                        <th>Categoría</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="fila" items="${result.rows}">
                        <tr>
                            <td><c:out value="${fila.cedula}" /></td>
                            <td><c:out value="${fila.nombre}" /></td>
                            <td><c:out value="${fila.area}" /></td>
                            <td><c:out value="${fila.descripcion}" /></td>
                            <td>
                                <a href="eliminarProfesor.jsp?id=${fila.id}" class="btn btn-eliminar btn-custom btn-sm mr-2">
                                    <i class="fas fa-trash-alt"></i> Eliminar
                                </a>
                                <a href="actualizarProfesor.jsp?id=${fila.id}" class="btn btn-editar btn-custom btn-sm">
                                    <i class="fas fa-edit"></i> Editar
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- Botón para agregar nuevo profesor -->
        <div class="text-center mt-4">
            <a href="agregarProfesor.jsp" class="btn btn-nuevo btn-custom btn-lg">
                <i class="fas fa-plus-circle"></i> Nuevo Profesor
            </a>
        </div>
    </div>

    <!-- Bootstrap 4 JS y dependencias -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <!-- Font Awesome para íconos -->
    <script src="https://kit.fontawesome.com/a076d05399.js"></script>
</body>
</html>