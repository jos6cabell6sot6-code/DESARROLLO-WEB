
package com.canchala10.service;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.stereotype.Service;

import com.canchala10.model.Pago;
import com.canchala10.model.Reserva;
import com.canchala10.repository.CanchaRepository;
import com.canchala10.repository.PagoRepository;
import com.canchala10.repository.ReservaRepository;
import com.canchala10.repository.UsuarioRepository;

@Service
public class ReporteService {

    private final ReservaRepository reservaRepository;
    private final UsuarioRepository usuarioRepository;
    private final CanchaRepository canchaRepository;
    private final PagoRepository pagoRepository;

    public ReporteService(
            ReservaRepository reservaRepository,
            UsuarioRepository usuarioRepository,
            CanchaRepository canchaRepository,
            PagoRepository pagoRepository) {

        this.reservaRepository = reservaRepository;
        this.usuarioRepository = usuarioRepository;
        this.canchaRepository = canchaRepository;
        this.pagoRepository = pagoRepository;
    }

    // ==========================================
    // OBTENER REPORTE GENERAL
    // ==========================================

    public Map<String, Object> obtenerReporteGeneral() {

        Map<String, Object> reporte = new LinkedHashMap<>();

        // ======================================
        // 1. ESTADÍSTICAS DE RESERVAS
        // ======================================

        reporte.put("totalReservas",
                reservaRepository.count());

        reporte.put("reservasPendientes",
                reservaRepository.countByEstado(
                        Reserva.EstadoReserva.PENDIENTE));

        reporte.put("reservasConfirmadas",
                reservaRepository.countByEstado(
                        Reserva.EstadoReserva.CONFIRMADA));

        reporte.put("reservasFinalizadas",
                reservaRepository.countByEstado(
                        Reserva.EstadoReserva.FINALIZADA));

        reporte.put("reservasAnuladas",
                reservaRepository.countByEstado(
                        Reserva.EstadoReserva.ANULADA));

        // ======================================
        // 2. ESTADÍSTICAS DE USUARIOS Y CANCHAS
        // ======================================

        reporte.put("totalUsuarios",
                usuarioRepository.count());

        reporte.put("totalCanchas",
                canchaRepository.count());

        // ======================================
        // 3. ESTADÍSTICAS DE PAGOS
        // ======================================

        reporte.put("pagosCompletados",
                pagoRepository.countByEstado(
                        Pago.EstadoPago.COMPLETADO));

        reporte.put("pagosPendientes",
                pagoRepository.countByEstado(
                        Pago.EstadoPago.PENDIENTE));

        reporte.put("pagosFallidos",
                pagoRepository.countByEstado(
                        Pago.EstadoPago.FALLIDO));

        // ======================================
        // 4. INGRESOS TOTALES
        // ======================================

      BigDecimal ingresos = pagoRepository.sumarMontoPorEstado(
        Pago.EstadoPago.COMPLETADO);
        
        if (ingresos == null) {
            ingresos = BigDecimal.ZERO;
        }

        reporte.put("ingresosTotales", ingresos);

        return reporte;
    }
}
