
package com.canchala10.repository;

import java.util.List;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.canchala10.model.ReservaHistorial;

@Repository
public interface ReservaHistorialRepository
        extends JpaRepository<ReservaHistorial, Long> {

    // Historial de una reserva específica
    @EntityGraph(attributePaths = {"usuarioResponsable"})
    List<ReservaHistorial> findByReservaIdOrderByFechaCambioDesc(
            Long reservaId);

    // Historial general de todas las reservas
    @EntityGraph(attributePaths = {"usuarioResponsable"})
    List<ReservaHistorial> findAllByOrderByFechaCambioDesc();
}
