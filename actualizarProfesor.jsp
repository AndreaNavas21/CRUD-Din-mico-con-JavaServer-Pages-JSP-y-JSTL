<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@include file="/WEB-INF/jspf/conexion.jspf" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Sistema Universitario - Actualizar Profesor</title>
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
        .form-container {
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        .btn-custom {
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
        }
        .btn-actualizar {
            background: linear-gradient(45deg, #64e281, #34d058);
            border: none;
            color: #fff;
        }
        .btn-regresar {
            background: linear-gradient(45deg, #ada0e5, #62a5f1);
            border: none;
            color: #fff;
        }
        .alert {
            border-radius: 10px;
            padding: 15px;
            margin-top: 20px;
        }
        .form-control, .custom-select {
            border-radius: 8px;
        }
        .input-group-text {
            background-color: #e9ecef;
            border-radius: 8px 0 0 8px;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Encabezado -->
        <div class="header-title">
            <h1>Sistema Universitario</h1>
            <h2>Actualizar Profesor</h2>
        </div>

        <!-- Mostrar Formulario si no se ha enviado -->
        <c:if test="${param.modifica == null}">
            <sql:query var="profesores" dataSource="${universidad}">
                SELECT * FROM profesor WHERE id = ?
                <sql:param value="${param.id}"/>
            </sql:query>

            <div class="form-container">
                <form method="post">
                    <c:forEach var="itema" items="${profesores.rows}">
                        <input type="hidden" name="id" value="${itema.id}"/>
                        <div class="form-group">
                            <label for="cedula"><i class="fas fa-id-card"></i> Cédula</label>
                            <input type="text" class="form-control" id="cedula" name="cedula" value="${itema.cedula}" required placeholder="Ej: 12345678">
                        </div>
                        <div class="form-group">
                            <label for="nombre"><i class="fas fa-user"></i> Nombre</label>
                            <input type="text" class="form-control" id="nombre" name="nombre" value="${itema.nombre}" required placeholder="Ej: Juan Pérez">
                        </div>
                        <div class="form-group">
                            <label for="area"><i class="fas fa-chalkboard-teacher"></i> Área</label>
                            <input type="text" class="form-control" id="area" name="area" value="${itema.area}" required placeholder="Ej: Matemáticas">
                        </div>
                        <div class="form-group">
                            <label for="telefono"><i class="fas fa-phone"></i> Teléfono</label>
                            <input type="text" class="form-control" id="telefono" name="telefono" value="${itema.telefono}" placeholder="Ej: 3001234567">
                        </div>
                        <div class="form-group">
                            <label for="id_categoria"><i class="fas fa-tags"></i> Categoría</label>
                            <sql:query var="rsCategoria" dataSource="${universidad}">
                                SELECT * FROM categoria
                            </sql:query>
                            <select class="custom-select" id="id_categoria" name="id_categoria" required>
                                <option value="">-- Seleccione una categoría --</option>
                                <c:forEach var="categoria" items="${rsCategoria.rows}">
                                    <option value="${categoria.id}" <c:if test="${categoria.id == itema.id_categoria}">selected</c:if>>
                                        <c:out value="${categoria.descripcion}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </c:forEach>
                    <div class="text-center">
                        <button type="submit" class="btn btn-actualizar btn-custom btn-lg">
                            <i class="fas fa-save"></i> Actualizar Profesor
                        </button>
                        <input type="hidden" name="modifica" value="S1"/>
                    </div>
                </form>
            </div>
        </c:if>

        <!-- Procesar actualización -->
        <c:if test="${param.modifica != null}">
            <sql:update var="result" dataSource="${universidad}">
                UPDATE profesor
                SET
                    nombre = ?,
                    cedula = ?,
                    area = ?,
                    telefono = ?,
                    id_categoria = ?
                WHERE id = ?
                <sql:param value="${param.nombre}"/>
                <sql:param value="${param.cedula}"/>
                <sql:param value="${param.area}"/>
                <sql:param value="${param.telefono}"/>
                <sql:param value="${param.id_categoria}"/>
                <sql:param value="${param.id}"/>
            </sql:update>

            <c:if test="${result == 1}">
                <div class="alert alert-success text-center">
                    <h4><i class="fas fa-check-circle"></i> ¡Éxito!</h4>
                    <p>El registro ha sido actualizado satisfactoriamente.</p>
                    <a href="index.jsp" class="btn btn-regresar btn-custom">
                        <i class="fas fa-arrow-left"></i> Regresar al Listado
                    </a>
                </div>
            </c:if>
            <c:if test="${result != 1}">
                <div class="alert alert-danger text-center">
                    <h4><i class="fas fa-times-circle"></i> Error</h4>
                    <p>No se pudo actualizar el registro. Intenta nuevamente.</p>
                    <a href="javascript:history.back()" class="btn btn-regresar btn-custom">
                        <i class="fas fa-undo"></i> Volver al Formulario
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