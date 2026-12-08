
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Historial de Reserva | CANCHA LA 10</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: #f3f6fb;
            color: #243247;
            padding: 30px;
        }

        .contenedor {
            max-width: 1250px;
            margin: auto;
        }

        .encabezado {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 28px;
        }

        .encabezado h1 {
            font-size: 27px;
            color: #12365a;
        }

        .encabezado p {
            color: #718096;
            margin-top: 5px;
            font-size: 13px;
        }

        .boton-regresar {
            background: #1264a3;
            color: white;
            text-decoration: none;
            padding: 11px 20px;
            border-radius: 9px;
            font-size: 13px;
            font-weight: 600;
            transition: .2s;
        }

        .boton-regresar:hover {
            background: #0d4c7e;
        }

        .tarjeta {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(25, 50, 80, .06);
            margin-bottom: 22px;
        }

        .informacion {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 18px;
        }

        .dato {
            background: #f5f8fc;
            border-radius: 10px;
            padding: 16px;
        }

        .dato span {
            display: block;
            color: #8190a5;
            font-size: 11px;
            margin-bottom: 7px;
        }

        .dato strong {
            font-size: 14px;
            color: #243b53;
        }

        .titulo-seccion {
            font-size: 17px;
            color: #12365a;
            margin-bottom: 20px;
        }

        .tabla-contenedor {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        thead {
            background: #edf3f9;
        }

        th {
            color: #52657c;
            font-size: 11px;
            text-transform: uppercase;
            padding: 15px 12px;
            text-align: left;
        }

        td {
            padding: 15px 12px;
            border-bottom: 1px solid #edf0f5;
            font-size: 12px;
            color: #53657a;
        }

        tbody tr:hover {
            background: #f8fafd;
        }

        .estado {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 600;
        }

        .PENDIENTE {
            background: #fff4d6;
            color: #a56a00;
        }

        .CONFIRMADA {
            background: #dcfce7;
            color: #16803d;
        }

        .ANULADA {
            background: #fee2e2;
            color: #b42318;
        }

        .FINALIZADA {
            background: #dbeafe;
            color: #1d4ed8;
        }

        .operacion {
            font-weight: 600;
            color: #1264a3;
        }

        .observacion {
            max-width: 250px;
        }

        .vacio {
            text-align: center;
            padding: 40px 15px;
            color: #8996a8;
        }

        .vacio strong {
            display: block;
            color: #52657c;
            margin-bottom: 6px;
        }

        @media(max-width: 600px) {
            body {
                padding: 15px;
            }

            .encabezado h1 {
                font-size: 21px;
            }

            .tarjeta {
                padding: 17px;
            }
        }
    </style>
</head>

<body>

<div class="contenedor">

    <!-- ENCABEZADO -->
    <div class="encabezado">

        <div>
            <h1>Historial de Reserva</h1>
            <p>Registro de movimientos y operaciones administrativas</p>
        </div>

        <a href="${pageContext.request.contextPath}/admin/reservas"
           class="boton-regresar">
            ← Regresar a reservas
        </a>

    </div>

    <!-- INFORMACIÓN DE LA RESERVA -->
    <div class="tarjeta">

        <h2 class="titulo-seccion">Información de la reserva</h2>

        <div class="informacion">

            <div class="dato">
                <span>Código de reserva</span>
                <strong>#${reserva.id}</strong>
            </div>

            <div class="dato">
                <span>Cliente</span>
                <strong>
                    <c:out value="${reserva.usuario.nombres}"/>
                    <c:out value="${reserva.usuario.apellidos}"/>
                </strong>
            </div>

            <div class="dato">
                <span>Cancha</span>
                <strong>
                    <c:out value="${reserva.cancha.nombre}"/>
                </strong>
            </div>

            <div class="dato">
                <span>Fecha de reserva</span>
                <strong>${reserva.fechaReserva}</strong>
            </div>

            <div class="dato">
                <span>Horario</span>
                <strong>
                    ${reserva.horaInicio} - ${reserva.horaFin}
                </strong>
            </div>

            <div class="dato">
                <span>Estado actual</span>
                <strong>
                    <span class="estado ${reserva.estado}">
                        ${reserva.estado}
                    </span>
                </strong>
            </div>

        </div>

    </div>

    <!-- TABLA DEL HISTORIAL -->
    <div class="tarjeta">

        <h2 class="titulo-seccion">Movimientos registrados</h2>

        <div class="tabla-contenedor">

            <table>

                <thead>
                    <tr>
                        <th>N.º</th>
                        <th>Operación</th>
                        <th>Estado anterior</th>
                        <th>Estado nuevo</th>
                        <th>Responsable</th>
                        <th>Fecha y hora</th>
                        <th>Observación</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach items="${historial}" var="h" varStatus="contador">

                        <tr>

                            <td>${contador.count}</td>

                            <td>
                                <span class="operacion">
                                    <c:out value="${h.operacion}"/>
                                </span>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${not empty h.estadoAnterior}">
                                        <span class="estado ${h.estadoAnterior}">
                                            ${h.estadoAnterior}
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span>Sin estado anterior</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <span class="estado ${h.estadoNuevo}">
                                    ${h.estadoNuevo}
                                </span>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${not empty h.usuarioResponsable}">
                                        <c:out value="${h.usuarioResponsable.nombres}"/>
                                        <c:out value="${h.usuarioResponsable.apellidos}"/>
                                    </c:when>
                                    <c:otherwise>
                                        Sistema
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
    ${fn:substring(h.fechaCambio, 8, 10)}/${fn:substring(h.fechaCambio, 5, 7)}/${fn:substring(h.fechaCambio, 0, 4)}
    ${fn:substring(h.fechaCambio, 11, 19)}
</td>

                            <td class="observacion">
                                <c:out value="${h.observacion}"/>
                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty historial}">
                        <tr>
                            <td colspan="7" class="vacio">
                                <strong>No hay movimientos registrados</strong>
                                Esta reserva todavía no tiene historial disponible.
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

    </div>

</div>

</body>
</html>
