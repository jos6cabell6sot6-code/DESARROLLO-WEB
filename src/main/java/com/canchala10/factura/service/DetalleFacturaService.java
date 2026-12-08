package com.canchala10.factura.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.canchala10.factura.model.DetalleFactura;
import com.canchala10.factura.repository.DetalleFacturaRepository;

@Service
public class DetalleFacturaService {

    private final DetalleFacturaRepository repository;

    public DetalleFacturaService(DetalleFacturaRepository repository) {
        this.repository = repository;
    }

    public DetalleFactura guardar(DetalleFactura detalle) {
        return repository.save(detalle);
    }

    public List<DetalleFactura> listar() {
        return repository.findAll();
    }

}