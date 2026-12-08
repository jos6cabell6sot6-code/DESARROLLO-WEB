
package com.canchala10.model;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "reserva_historial")
public class ReservaHistorial {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // Reserva relacionada con el movimiento
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "reserva_id", nullable = false)
    private Reserva reserva;

    // Usuario que realizó la operación
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "usuario_responsable_id")
    private Usuario usuarioResponsable;

    // Estado anterior
    @Enumerated(EnumType.STRING)
    @Column(name = "estado_anterior")
    private Reserva.EstadoReserva estadoAnterior;

    // Estado nuevo
    @Enumerated(EnumType.STRING)
    @Column(name = "estado_nuevo", nullable = false)
    private Reserva.EstadoReserva estadoNuevo;

    // Tipo de operación realizada
    @Column(nullable = false, length = 50)
    private String operacion;

    // Descripción del movimiento
    @Column(length = 500)
    private String observacion;

    // Fecha y hora del movimiento
    @Column(nullable = false)
    private LocalDateTime fechaCambio = LocalDateTime.now();

    // ==========================================
    // GETTERS Y SETTERS
    // ==========================================

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Reserva getReserva() {
        return reserva;
    }

    public void setReserva(Reserva reserva) {
        this.reserva = reserva;
    }

    public Usuario getUsuarioResponsable() {
        return usuarioResponsable;
    }

    public void setUsuarioResponsable(Usuario usuarioResponsable) {
        this.usuarioResponsable = usuarioResponsable;
    }

    public Reserva.EstadoReserva getEstadoAnterior() {
        return estadoAnterior;
    }

    public void setEstadoAnterior(
            Reserva.EstadoReserva estadoAnterior) {
        this.estadoAnterior = estadoAnterior;
    }

    public Reserva.EstadoReserva getEstadoNuevo() {
        return estadoNuevo;
    }

    public void setEstadoNuevo(
            Reserva.EstadoReserva estadoNuevo) {
        this.estadoNuevo = estadoNuevo;
    }

    public String getOperacion() {
        return operacion;
    }

    public void setOperacion(String operacion) {
        this.operacion = operacion;
    }

    public String getObservacion() {
        return observacion;
    }

    public void setObservacion(String observacion) {
        this.observacion = observacion;
    }

    public LocalDateTime getFechaCambio() {
        return fechaCambio;
    }

    public void setFechaCambio(LocalDateTime fechaCambio) {
        this.fechaCambio = fechaCambio;
    }
}
