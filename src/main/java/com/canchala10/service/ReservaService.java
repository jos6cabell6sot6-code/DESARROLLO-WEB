
package com.canchala10.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Isolation;
import org.springframework.transaction.annotation.Transactional;

import com.canchala10.dto.ReservaDTO;
import com.canchala10.model.Cancha;
import com.canchala10.model.HorarioCancha;
import com.canchala10.model.Reserva;
import com.canchala10.model.ReservaHistorial;
import com.canchala10.model.Usuario;
import com.canchala10.repository.HorarioCanchaRepository;
import com.canchala10.repository.ReservaHistorialRepository;
import com.canchala10.repository.ReservaRepository;

@Service
public class ReservaService {

    private final ReservaRepository reservaRepository;
    private final ReservaHistorialRepository historialRepository;
    private final HorarioCanchaRepository horarioRepository;
    private final CanchaService canchaService;
    private final UsuarioService usuarioService;

    public ReservaService(
            ReservaRepository reservaRepository,
            ReservaHistorialRepository historialRepository,
            HorarioCanchaRepository horarioRepository,
            CanchaService canchaService,
            UsuarioService usuarioService) {

        this.reservaRepository = reservaRepository;
        this.historialRepository = historialRepository;
        this.horarioRepository = horarioRepository;
        this.canchaService = canchaService;
        this.usuarioService = usuarioService;
    }

    // ==========================================
    // REGISTRAR MOVIMIENTO EN EL HISTORIAL
    // ==========================================

    private void registrarHistorial(
            Reserva reserva,
            Usuario responsable,
            Reserva.EstadoReserva estadoAnterior,
            Reserva.EstadoReserva estadoNuevo,
            String operacion,
            String observacion) {

        ReservaHistorial historial = new ReservaHistorial();

        historial.setReserva(reserva);
        historial.setUsuarioResponsable(responsable);
        historial.setEstadoAnterior(estadoAnterior);
        historial.setEstadoNuevo(estadoNuevo);
        historial.setOperacion(operacion);
        historial.setObservacion(observacion);
        historial.setFechaCambio(LocalDateTime.now());

        historialRepository.save(historial);
    }

    // ==========================================
    // LISTAR TODAS LAS RESERVAS
    // ==========================================

    @Transactional(readOnly = true)
    public List<Reserva> listarTodas() {
        return reservaRepository.findAll();
    }

    // ==========================================
    // LISTAR RESERVAS POR USUARIO
    // ==========================================

    @Transactional(readOnly = true)
    public List<Reserva> listarPorUsuario(Long usuarioId) {
        return reservaRepository.findByUsuarioId(usuarioId);
    }

    // ==========================================
    // BUSCAR RESERVA POR ID
    // ==========================================

    @Transactional(readOnly = true)
    public Optional<Reserva> buscarPorId(Long id) {
        return reservaRepository.findById(id);
    }

    // ==========================================
    // CONSULTAR RESERVAS POR CANCHA Y FECHA
    // ==========================================

    @Transactional(readOnly = true)
    public List<Reserva> listarPorCanchaYFecha(
            Long canchaId,
            LocalDate fecha) {

        return reservaRepository.findByCanchaIdAndFechaReserva(
                canchaId,
                fecha
        );
    }

    // ==========================================
    // CONSULTAR HISTORIAL DE UNA RESERVA
    // ==========================================

    @Transactional(readOnly = true)
    public List<ReservaHistorial> listarHistorial(Long reservaId) {

        if (!reservaRepository.existsById(reservaId)) {
            throw new RuntimeException("Reserva no encontrada.");
        }

        return historialRepository
                .findByReservaIdOrderByFechaCambioDesc(reservaId);
    }

    // ==========================================
    // VALIDAR HORARIO DE ATENCIÓN
    // ==========================================

    private void validarHorarioAtencion(
            Long canchaId,
            LocalDate fecha,
            LocalTime inicio,
            LocalTime fin) {

        var diaSemana = fecha.getDayOfWeek();

        boolean horarioPermitido =
                horarioRepository.existeHorarioQueCubre(
                        canchaId,
                        diaSemana,
                        inicio,
                        fin,
                        HorarioCancha.TipoHorario.REGULAR
                );

        if (!horarioPermitido) {
            throw new RuntimeException(
                    "La cancha no tiene atención en ese horario. "
                    + "Selecciona un horario dentro de su disponibilidad."
            );
        }

        boolean horarioBloqueado =
                horarioRepository.existeCruceBloqueo(
                        canchaId,
                        fecha,
                        inicio,
                        fin,
                        HorarioCancha.TipoHorario.BLOQUEO
                );

        if (horarioBloqueado) {
            throw new RuntimeException(
                    "El horario seleccionado está bloqueado por mantenimiento "
                    + "u otro motivo. Selecciona otro horario."
            );
        }
    }

    // ==========================================
    // CREAR RESERVA
    // ==========================================

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva crearReserva(
            Long usuarioId,
            ReservaDTO reservaDTO) {

        if (reservaDTO == null
                || reservaDTO.getCanchaId() == null
                || reservaDTO.getFechaReserva() == null
                || reservaDTO.getHoraInicio() == null
                || reservaDTO.getHoraFin() == null) {

            throw new RuntimeException(
                    "Debes completar la cancha, fecha y horario."
            );
        }

        LocalDate fecha = reservaDTO.getFechaReserva();
        LocalTime inicio = reservaDTO.getHoraInicio();
        LocalTime fin = reservaDTO.getHoraFin();

        LocalDateTime ahora = LocalDateTime.now();
        LocalDate fechaActual = ahora.toLocalDate();
        LocalTime horaActual = ahora.toLocalTime();

        if (!inicio.isBefore(fin)) {
            throw new RuntimeException(
                    "La hora de inicio debe ser anterior a la hora de fin."
            );
        }

        if (fecha.isBefore(fechaActual)) {
            throw new RuntimeException(
                    "No puedes reservar en una fecha pasada."
            );
        }

        if (fecha.equals(fechaActual)
                && !inicio.isAfter(horaActual)) {

            throw new RuntimeException(
                    "No puedes reservar un horario que ya ha comenzado. "
                    + "Selecciona una hora posterior a la hora actual."
            );
        }

        Cancha cancha = canchaService.buscarPorId(
                reservaDTO.getCanchaId()
        ).orElseThrow(() ->
                new RuntimeException("Cancha no encontrada.")
        );

        validarHorarioAtencion(
                cancha.getId(),
                fecha,
                inicio,
                fin
        );

        boolean existe = reservaRepository.existsOverlappingReserva(
                cancha.getId(),
                fecha,
                inicio,
                fin,
                Reserva.EstadoReserva.ANULADA
        );

        if (existe) {
            throw new RuntimeException(
                    "¡Horario no disponible! Otro usuario ya reservó "
                    + "este horario. Selecciona otro."
            );
        }

        Usuario usuario = usuarioService.buscarPorId(usuarioId)
                .orElseThrow(() ->
                        new RuntimeException("Usuario no encontrado.")
                );

        long minutos = ChronoUnit.MINUTES.between(inicio, fin);

        BigDecimal horas = BigDecimal.valueOf(minutos)
                .divide(
                        BigDecimal.valueOf(60),
                        2,
                        RoundingMode.HALF_UP
                );

        if (cancha.getPrecioHora() == null) {
            throw new RuntimeException(
                    "La cancha no tiene un precio por hora configurado."
            );
        }

        BigDecimal montoTotal = cancha.getPrecioHora()
                .multiply(horas)
                .setScale(2, RoundingMode.HALF_UP);

        Reserva reserva = new Reserva();

        reserva.setUsuario(usuario);
        reserva.setCancha(cancha);
        reserva.setFechaReserva(fecha);
        reserva.setHoraInicio(inicio);
        reserva.setHoraFin(fin);
        reserva.setMontoTotal(montoTotal);
        reserva.setEstado(Reserva.EstadoReserva.PENDIENTE);

        Reserva reservaGuardada = reservaRepository.save(reserva);

        registrarHistorial(
                reservaGuardada,
                usuario,
                null,
                Reserva.EstadoReserva.PENDIENTE,
                "CREACION",
                "Reserva creada por el cliente."
        );

        return reservaGuardada;
    }

    // ==========================================
    // LISTAR RESERVAS CON FILTROS ADMINISTRATIVOS
    // ==========================================

    @Transactional(readOnly = true)
    public List<Reserva> listarReservasGestion(
            Reserva.EstadoReserva estado,
            LocalDate fechaDesde,
            LocalDate fechaHasta,
            Long sedeId,
            Long canchaId,
            String busqueda) {

        if (fechaDesde != null
                && fechaHasta != null
                && fechaDesde.isAfter(fechaHasta)) {

            throw new RuntimeException(
                    "La fecha inicial no puede ser posterior "
                    + "a la fecha final."
            );
        }

        String texto = (busqueda == null || busqueda.isBlank())
                ? null
                : busqueda.trim();

        return reservaRepository.buscarReservasGestion(
                estado,
                fechaDesde,
                fechaHasta,
                sedeId,
                canchaId,
                texto
        );
    }

    // ==========================================
    // CONFIRMAR RESERVA - SOLO ADMINISTRADOR
    // ==========================================

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva confirmarReserva(
            Long reservaId,
            Long administradorId) {

        if (administradorId == null) {
            throw new RuntimeException(
                    "No se pudo identificar al administrador."
            );
        }

        Usuario administrador = usuarioService
                .buscarPorId(administradorId)
                .orElseThrow(() ->
                        new RuntimeException("Administrador no encontrado.")
                );

        if (administrador.getRol() != Usuario.RolUsuario.ADMIN
                || !Boolean.TRUE.equals(administrador.getActivo())) {

            throw new RuntimeException(
                    "Solo un administrador activo puede confirmar reservas."
            );
        }

        Reserva reserva = reservaRepository.findById(reservaId)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada.")
                );

        if (reserva.getEstado() != Reserva.EstadoReserva.PENDIENTE) {
            throw new RuntimeException(
                    "Solo se pueden confirmar reservas pendientes."
            );
        }

        boolean existe = reservaRepository
                .existsOverlappingReservaExcludingId(
                        reserva.getCancha().getId(),
                        reserva.getFechaReserva(),
                        reserva.getHoraInicio(),
                        reserva.getHoraFin(),
                        reserva.getId(),
                        Reserva.EstadoReserva.ANULADA
                );

        if (existe) {
            throw new RuntimeException(
                    "No se puede confirmar la reserva porque "
                    + "el horario ya está ocupado."
            );
        }

        Reserva.EstadoReserva estadoAnterior = reserva.getEstado();

        reserva.setEstado(Reserva.EstadoReserva.CONFIRMADA);
        reserva.setAdministradorConfirmacion(administrador);
        reserva.setFechaConfirmacion(LocalDateTime.now());

        Reserva reservaGuardada = reservaRepository.save(reserva);

        registrarHistorial(
                reservaGuardada,
                administrador,
                estadoAnterior,
                Reserva.EstadoReserva.CONFIRMADA,
                "CONFIRMACION",
                "Reserva confirmada por el administrador."
        );

        return reservaGuardada;
    }

    // ==========================================
    // ACTUALIZAR ESTADO DE UNA RESERVA
    // ==========================================

    // Mantiene compatibilidad con llamadas anteriores.
    // Para registrar al responsable, utiliza la versión de tres parámetros.

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva actualizarEstado(
            Long id,
            Reserva.EstadoReserva nuevoEstado) {

        return actualizarEstado(id, nuevoEstado, null);
    }

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva actualizarEstado(
            Long id,
            Reserva.EstadoReserva nuevoEstado,
            Long responsableId) {

        if (nuevoEstado == null) {
            throw new RuntimeException("Estado no válido.");
        }

        if (nuevoEstado == Reserva.EstadoReserva.CONFIRMADA) {
            throw new RuntimeException(
                    "Utiliza el proceso de confirmación administrativa."
            );
        }

        Reserva reserva = reservaRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada.")
                );

        Reserva.EstadoReserva estadoAnterior = reserva.getEstado();

        if (estadoAnterior == nuevoEstado) {
            return reserva;
        }

        if (nuevoEstado != Reserva.EstadoReserva.ANULADA) {

            boolean existe = reservaRepository
                    .existsOverlappingReservaExcludingId(
                            reserva.getCancha().getId(),
                            reserva.getFechaReserva(),
                            reserva.getHoraInicio(),
                            reserva.getHoraFin(),
                            reserva.getId(),
                            Reserva.EstadoReserva.ANULADA
                    );

            if (existe) {
                throw new RuntimeException(
                        "No se puede activar esta reserva porque "
                        + "el horario ya está ocupado."
                );
            }
        }

        Usuario responsable = null;

        if (responsableId != null) {
            responsable = usuarioService.buscarPorId(responsableId)
                    .orElseThrow(() ->
                            new RuntimeException(
                                    "Usuario responsable no encontrado."
                            )
                    );
        }

        reserva.setEstado(nuevoEstado);

        Reserva reservaGuardada = reservaRepository.save(reserva);

        String operacion = nuevoEstado == Reserva.EstadoReserva.ANULADA
                ? "ANULACION"
                : nuevoEstado == Reserva.EstadoReserva.FINALIZADA
                    ? "FINALIZACION"
                    : "CAMBIO_ESTADO";

        String observacion = "Estado cambiado de "
                + estadoAnterior
                + " a "
                + nuevoEstado
                + ".";

        registrarHistorial(
                reservaGuardada,
                responsable,
                estadoAnterior,
                nuevoEstado,
                operacion,
                observacion
        );

        return reservaGuardada;
    }

    // ==========================================
    // ANULAR RESERVA
    // ==========================================

    @Transactional
    public void anularReserva(Long id) {

        Reserva reserva = reservaRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada.")
                );

        Reserva.EstadoReserva estadoAnterior = reserva.getEstado();

        if (estadoAnterior == Reserva.EstadoReserva.ANULADA) {
            throw new RuntimeException(
                    "Esta reserva ya se encuentra anulada."
            );
        }

        reserva.setEstado(Reserva.EstadoReserva.ANULADA);

        Reserva reservaGuardada = reservaRepository.save(reserva);

        registrarHistorial(
                reservaGuardada,
                null,
                estadoAnterior,
                Reserva.EstadoReserva.ANULADA,
                "ANULACION",
                "Reserva anulada."
        );
    }

    // ==========================================
    // ANULAR RESERVA DEL USUARIO AUTENTICADO
    // ==========================================

    @Transactional
    public void anularReservaDeUsuario(
            Long reservaId,
            Long usuarioId) {

        Reserva reserva = reservaRepository.findById(reservaId)
                .orElseThrow(() ->
                        new RuntimeException("Reserva no encontrada.")
                );

        if (reserva.getUsuario() == null
                || !reserva.getUsuario().getId().equals(usuarioId)) {

            throw new RuntimeException(
                    "No tienes permiso para anular esta reserva."
            );
        }

        if (reserva.getEstado() == Reserva.EstadoReserva.ANULADA) {
            throw new RuntimeException(
                    "Esta reserva ya se encuentra anulada."
            );
        }

        Usuario usuario = usuarioService.buscarPorId(usuarioId)
                .orElseThrow(() ->
                        new RuntimeException("Usuario no encontrado.")
                );

        Reserva.EstadoReserva estadoAnterior = reserva.getEstado();

        reserva.setEstado(Reserva.EstadoReserva.ANULADA);

        Reserva reservaGuardada = reservaRepository.save(reserva);

        registrarHistorial(
                reservaGuardada,
                usuario,
                estadoAnterior,
                Reserva.EstadoReserva.ANULADA,
                "ANULACION",
                "Reserva anulada por el cliente."
        );
    }
}
