
package com.canchala10.repository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.canchala10.model.Reserva;
import com.canchala10.model.Usuario;

@Repository
public interface ReservaRepository
        extends JpaRepository<Reserva, Long> {

    // ==========================================
    // CONSULTAS BÁSICAS
    // ==========================================

    List<Reserva> findByUsuario(Usuario usuario);

    List<Reserva> findByUsuarioId(Long usuarioId);

    List<Reserva> findByCanchaId(Long canchaId);

    List<Reserva> findByFechaReserva(LocalDate fecha);

    List<Reserva> findByCanchaIdAndFechaReserva(
            Long canchaId,
            LocalDate fecha
    );

    // ==========================================
    // COMPROBAR CRUCE DE HORARIOS
    // ==========================================

    @Query("""
        SELECT CASE WHEN COUNT(r) > 0 THEN true ELSE false END
        FROM Reserva r
        WHERE r.cancha.id = :canchaId
        AND r.fechaReserva = :fecha
        AND r.estado <> :estadoAnulada
        AND r.horaInicio < :horaFin
        AND r.horaFin > :horaInicio
    """)
    boolean existsOverlappingReserva(
            @Param("canchaId") Long canchaId,
            @Param("fecha") LocalDate fecha,
            @Param("horaInicio") LocalTime horaInicio,
            @Param("horaFin") LocalTime horaFin,
            @Param("estadoAnulada") Reserva.EstadoReserva estadoAnulada
    );

    // ==========================================
    // COMPROBAR CRUCES EXCLUYENDO UNA RESERVA
    // ==========================================

    @Query("""
        SELECT CASE WHEN COUNT(r) > 0 THEN true ELSE false END
        FROM Reserva r
        WHERE r.cancha.id = :canchaId
        AND r.fechaReserva = :fecha
        AND r.id <> :reservaId
        AND r.estado <> :estadoAnulada
        AND r.horaInicio < :horaFin
        AND r.horaFin > :horaInicio
    """)
    boolean existsOverlappingReservaExcludingId(
            @Param("canchaId") Long canchaId,
            @Param("fecha") LocalDate fecha,
            @Param("horaInicio") LocalTime horaInicio,
            @Param("horaFin") LocalTime horaFin,
            @Param("reservaId") Long reservaId,
            @Param("estadoAnulada") Reserva.EstadoReserva estadoAnulada
    );

    // ==========================================
    // FILTROS DE GESTIÓN ADMINISTRATIVA
    // ==========================================

    @EntityGraph(attributePaths = {
        "usuario",
        "cancha",
        "cancha.sede",
        "administradorConfirmacion"
    })
    @Query("""
        SELECT r
        FROM Reserva r
        WHERE (:estado IS NULL OR r.estado = :estado)

        AND (
            :fechaDesde IS NULL
            OR r.fechaReserva >= :fechaDesde
        )

        AND (
            :fechaHasta IS NULL
            OR r.fechaReserva <= :fechaHasta
        )

        AND (
            :sedeId IS NULL
            OR r.cancha.sede.id = :sedeId
        )

        AND (
            :canchaId IS NULL
            OR r.cancha.id = :canchaId
        )

        AND (
            :busqueda IS NULL
            OR LOWER(r.usuario.dni)
                LIKE LOWER(CONCAT('%', :busqueda, '%'))
            OR LOWER(r.usuario.nombres)
                LIKE LOWER(CONCAT('%', :busqueda, '%'))
            OR LOWER(r.usuario.apellidos)
                LIKE LOWER(CONCAT('%', :busqueda, '%'))
            OR LOWER(r.usuario.email)
                LIKE LOWER(CONCAT('%', :busqueda, '%'))
        )

        ORDER BY r.fechaCreacion DESC
    """)
    List<Reserva> buscarReservasGestion(
            @Param("estado") Reserva.EstadoReserva estado,
            @Param("fechaDesde") LocalDate fechaDesde,
            @Param("fechaHasta") LocalDate fechaHasta,
            @Param("sedeId") Long sedeId,
            @Param("canchaId") Long canchaId,
            @Param("busqueda") String busqueda
    );
    // ==========================================
// CONTADORES PARA REPORTE GENERAL
// ==========================================

long countByEstado(Reserva.EstadoReserva estado);
}
