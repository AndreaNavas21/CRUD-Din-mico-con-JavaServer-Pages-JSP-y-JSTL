<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@include file="WEB-INF/jspf/conexion.jspf" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Sistema Universitario - Eliminar Profesor</title>
    <!-- Bootstrap 4 CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <script src="https://kit.fontawesome.com/a076d05399.js"></script>
    <style>
        body {
            background-color: #f4f7fa;
            color: #333;
            font-family: 'Arial', sans-serif;
        }
        .container {
            margin-top: 50px;
            max-width: 800px;
        }
        .header-title {
            background: linear-gradient(45deg, #4facfe, #00f2fe);
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            color: #fff;
            margin-bottom: 30px;
        }
        .alert {
            border-radius: 10px;
            padding: 20px;
            margin-top: 20px;
            text-align: center;
        }
        .btn-custom {
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
        }
        .btn-regresar {
            background: linear-gradient(45deg, #ada0e5, #62a5f1);
            border: none;
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Encabezado -->
        <div class="header-title">
            <h1>Sistema Universitario</h1>
            <h2>Eliminar Profesor</h2>
        </div>

        <!-- Procesar eliminación -->
        <c:if test="${param.id != null}">
            <sql:update var="result" dataSource="${universidad}">
                DELETE FROM PROFESOR
                WHERE id = ?
                <sql:param value="${param.id}"/>
            </sql:update>

            <c:if test="${result == 1}">
                <div class="alert alert-success">
                    <h4><i class="fas fa-check-circle"></i> ¡Éxito!</h4>
                    <p>El registro ha sido eliminado satisfactoriamente.</p>
                    <a href="index.jsp" class="btn btn-regresar btn-custom">
                        <i class="fas fa-arrow-left"></i> Regresar al Listado
                    </a>
                </div>
            </c:if>
            <c:if test="${result != 1}">
                <div class="alert alert-danger">
                    <h4><i class="fas fa-times-circle"></i> Error</h4>
                    <p>No se pudo eliminar el registro. Intenta nuevamente.</p>
                    <a href="index.jsp" class="btn btn-regresar btn-custom">
                        <i class="fas fa-arrow-left"></i> Regresar al Listado
                    </a>
                </div>
            </c:if>
        </c:if>
    </div>

    <!-- Bootstrap 4 JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>