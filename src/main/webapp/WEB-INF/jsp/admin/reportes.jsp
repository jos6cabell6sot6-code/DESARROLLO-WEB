
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reporte General | Cancha La 10</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f3f5f9;
            color: #202938;
        }

        .container {
            max-width: 1450px;
            margin: auto;
            padding: 35px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 30px;
        }

        .header h1 {
            font-size: 27px;
            color: #172033;
            margin-bottom: 7px;
        }

        .header p {
            color: #7b8494;
            font-size: 14px;
        }

        .back-button {
            background: #202b3f;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
        }

        .back-button:hover {
            background: #34445f;
        }

        .section-title {
            font-size: 18px;
            margin: 28px 0 16px;
            color: #202b3f;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 18px;
        }

        .card {
            background: white;
            border-radius: 13px;
            padding: 23px;
            box-shadow: 0 3px 15px rgba(20, 35, 60, .05);
            border: 1px solid #e9edf3;
        }

        .card .label {
            color: #7b8494;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 13px;
        }

        .card .number {
            font-size: 30px;
            font-weight: 700;
            color: #202b3f;
        }

        .card .description {
            color: #9aa2af;
            font-size: 12px;
            margin-top: 9px;
        }

        .card.primary {
            border-left: 4px solid #2476d2;
        }

        .card.green {
            border-left: 4px solid #20a779;
        }

        .card.orange {
            border-left: 4px solid #ed9b32;
        }

        .card.red {
            border-left: 4px solid #dc5260;
        }

        .card.purple {
            border-left: 4px solid #8765d5;
        }

        .income {
            background: linear-gradient(120deg, #202b3f, #344b6d);
            color: white;
            border: none;
        }

        .income .label,
        .income .number,
        .income .description {
            color: white;
        }

        .income .number {
            font-size: 32px;
        }

        .report-footer {
            margin-top: 30px;
            text-align: center;
            color: #929baa;
            font-size: 12px;
        }

        @media (max-width: 600px) {
            .container {
                padding: 20px 14px;
            }

            .header h1 {
                font-size: 22px;
            }

            .cards {
                grid-template-columns: 1fr 1fr;
                gap: 10px;
            }

            .card {
                padding: 16px;
            }

            .card .number {
                font-size: 24px;
            }
        }

        @media (max-width: 380px) {
            .cards {
                grid-template-columns: 1fr;
            }
        }
        /* =========================================
   GRÁFICOS ESTADÍSTICOS
========================================= */

.charts-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 22px;
    margin-top: 25px;
}

.chart-card {
    background: white;
    padding: 25px;
    border-radius: 15px;
    border: 1px solid #e9edf3;
    box-shadow: 0 3px 15px rgba(20, 35, 60, .05);
}

.chart-card h3 {
    color: #202b3f;
    font-size: 17px;
    margin-bottom: 20px;
}

.chart-container {
    position: relative;
    width: 100%;
    height: 300px;
}

@media (max-width: 850px) {
    .charts-grid {
        grid-template-columns: 1fr;
    }
}
/* =========================================
   BOTÓN EXPORTAR PDF
========================================= */

.header-actions {
    display: flex;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
}

.pdf-button {
    background: #dc3545;
    color: white;
    border: none;
    padding: 12px 20px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

.pdf-button:hover {
    background: #b92332;
    transform: translateY(-2px);
}

.pdf-button i {
    margin-right: 7px;
}

/* =========================================
   CONFIGURACIÓN DE IMPRESIÓN Y PDF
========================================= */

@media print {

    body {
        background: white !important;
        -webkit-print-color-adjust: exact;
        print-color-adjust: exact;
    }

    .container {
        max-width: 100%;
        padding: 10px;
    }

    .header-actions,
    .report-footer {
        display: none !important;
    }

    .card,
    .chart-card {
        box-shadow: none;
        break-inside: avoid;
    }

    .charts-grid {
        grid-template-columns: 1fr 1fr;
    }

    .section-title {
        break-after: avoid;
    }

    .chart-container {
        height: 260px;
    }

    @page {
        size: A4 landscape;
        margin: 12mm;
    }
}
    </style>
</head>

<body>

<div class="container">

   <header class="header">

    <div>
        <h1>Reporte General</h1>
        <p>Resumen estadístico y financiero de Cancha La 10</p>
    </div>

    <div class="header-actions">

        <button type="button" class="pdf-button" onclick="exportarPDF()">
            <i class="fas fa-file-pdf"></i>
            Exportar PDF
        </button>

        <a href="${pageContext.request.contextPath}/admin/dashboard"
           class="back-button">
            <i class="fas fa-arrow-left"></i>
            Volver al panel
        </a>

    </div>

</header>

        <a href="${pageContext.request.contextPath}/admin/dashboard"
           class="back-button">
            ← Volver al panel
        </a>
    </header>

    <!-- RESERVAS -->
    <h2 class="section-title">Resumen de reservas</h2>

    <section class="cards">

        <div class="card primary">
            <div class="label">Total de reservas</div>
            <div class="number">${totalReservas}</div>
            <div class="description">Reservas registradas</div>
        </div>

        <div class="card orange">
            <div class="label">Pendientes</div>
            <div class="number">${reservasPendientes}</div>
            <div class="description">Por atender</div>
        </div>

        <div class="card green">
            <div class="label">Confirmadas</div>
            <div class="number">${reservasConfirmadas}</div>
            <div class="description">Reservas aprobadas</div>
        </div>

        <div class="card purple">
            <div class="label">Finalizadas</div>
            <div class="number">${reservasFinalizadas}</div>
            <div class="description">Servicios completados</div>
        </div>

        <div class="card red">
            <div class="label">Anuladas</div>
            <div class="number">${reservasAnuladas}</div>
            <div class="description">Reservas canceladas</div>
        </div>

    </section>

    <!-- USUARIOS Y CANCHAS -->
    <h2 class="section-title">Recursos del sistema</h2>

    <section class="cards">

        <div class="card primary">
            <div class="label">Total de usuarios</div>
            <div class="number">${totalUsuarios}</div>
            <div class="description">Usuarios registrados</div>
        </div>

        <div class="card purple">
            <div class="label">Total de canchas</div>
            <div class="number">${totalCanchas}</div>
            <div class="description">Canchas registradas</div>
        </div>

    </section>

    <!-- PAGOS -->
    <h2 class="section-title">Resumen de pagos</h2>

    <section class="cards">

        <div class="card green">
            <div class="label">Pagos completados</div>
            <div class="number">${pagosCompletados}</div>
            <div class="description">Transacciones exitosas</div>
        </div>

        <div class="card orange">
            <div class="label">Pagos pendientes</div>
            <div class="number">${pagosPendientes}</div>
            <div class="description">Transacciones por completar</div>
        </div>

        <div class="card red">
            <div class="label">Pagos fallidos</div>
            <div class="number">${pagosFallidos}</div>
            <div class="description">Transacciones no realizadas</div>
        </div>

        <div class="card income">
            <div class="label">Ingresos totales</div>
            <div class="number">
                S/ ${ingresosTotales}
            </div>
            <div class="description">Importe de pagos completados</div>
        </div>

    </section>
    <!-- =========================================
     GRÁFICOS ESTADÍSTICOS
========================================= -->

<h2 class="section-title">Análisis estadístico</h2>

<section class="charts-grid">

    <!-- GRÁFICO DE RESERVAS -->

    <div class="chart-card">

        <h3>
            <i class="fas fa-calendar-check"></i>
            Reservas por estado
        </h3>

        <div class="chart-container">
            <canvas id="graficoReservas"></canvas>
        </div>

    </div>

    <!-- GRÁFICO DE PAGOS -->

    <div class="chart-card">

        <h3>
            <i class="fas fa-credit-card"></i>
            Estado de los pagos
        </h3>

        <div class="chart-container">
            <canvas id="graficoPagos"></canvas>
        </div>

    </div>

</section>

    <footer class="report-footer">
        CANCHA LA 10 | Panel administrativo - Reporte general
    </footer>

</div>
<!-- LIBRERÍA CHART.JS -->

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>

    // =========================================
    // GRÁFICO DE RESERVAS
    // =========================================

    const reservasPendientes = Number("${reservasPendientes}") || 0;
    const reservasConfirmadas = Number("${reservasConfirmadas}") || 0;
    const reservasFinalizadas = Number("${reservasFinalizadas}") || 0;
    const reservasAnuladas = Number("${reservasAnuladas}") || 0;

    new Chart(document.getElementById('graficoReservas'), {

        type: 'bar',

        data: {
            labels: [
                'Pendientes',
                'Confirmadas',
                'Finalizadas',
                'Anuladas'
            ],

            datasets: [{
                label: 'Cantidad de reservas',

                data: [
                    reservasPendientes,
                    reservasConfirmadas,
                    reservasFinalizadas,
                    reservasAnuladas
                ],

                backgroundColor: [
                    '#ed9b32',
                    '#20a779',
                    '#8765d5',
                    '#dc5260'
                ],

                borderRadius: 7
            }]
        },

        options: {
            responsive: true,
            maintainAspectRatio: false,

            plugins: {
                legend: {
                    display: false
                }
            },

            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        precision: 0
                    }
                }
            }
        }

    });


    // =========================================
    // GRÁFICO DE PAGOS
    // =========================================

    const pagosCompletados = Number("${pagosCompletados}") || 0;
    const pagosPendientes = Number("${pagosPendientes}") || 0;
    const pagosFallidos = Number("${pagosFallidos}") || 0;

    new Chart(document.getElementById('graficoPagos'), {

        type: 'doughnut',

        data: {
            labels: [
                'Completados',
                'Pendientes',
                'Fallidos'
            ],

            datasets: [{

                data: [
                    pagosCompletados,
                    pagosPendientes,
                    pagosFallidos
                ],

                backgroundColor: [
                    '#20a779',
                    '#ed9b32',
                    '#dc5260'
                ],

                borderWidth: 2,
                borderColor: '#ffffff'
            }]
        },

        options: {
            responsive: true,
            maintainAspectRatio: false,

            plugins: {
                legend: {
                    position: 'bottom'
                }
            }
        }

    });

</script>
<script>
    function exportarPDF() {

        const tituloOriginal = document.title;

        document.title = "Reporte_General_Cancha_La_10";

        window.print();

        document.title = tituloOriginal;
    }
</script>
</body>
</html>
