
package com.canchala10.repository;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.canchala10.model.Pago;

@Repository
public interface PagoRepository extends JpaRepository<Pago, Long> {

    // ==========================================
    // BUSCAR PAGOS POR RESERVA
    // ==========================================

    List<Pago> findByReservaId(Long reservaId);

    // ==========================================
    // CONTAR PAGOS SEGUN SU ESTADO
    // ==========================================

    long countByEstado(Pago.EstadoPago estado);

    // ==========================================
    // SUMAR MONTOS DE PAGOS SEGUN SU ESTADO
    // ==========================================

    @Query("""
        SELECT COALESCE(SUM(p.monto), 0)
        FROM Pago p
        WHERE p.estado = :estado
    """)
    BigDecimal sumarMontoPorEstado(
            @Param("estado") Pago.EstadoPago estado
    );

}
