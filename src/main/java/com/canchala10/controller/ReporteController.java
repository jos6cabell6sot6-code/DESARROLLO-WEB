
package com.canchala10.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.canchala10.service.ReporteService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin/reportes")
public class ReporteController {

    private final ReporteService reporteService;

    public ReporteController(ReporteService reporteService) {
        this.reporteService = reporteService;
    }

    @GetMapping
    public String mostrarReporte(
            Model model,
            HttpSession session) {

        if (session == null ||
                !"ADMIN".equals(session.getAttribute("usuarioRol"))) {
            return "redirect:/login";
        }

        model.addAllAttributes(
                reporteService.obtenerReporteGeneral());

        return "admin/reportes";
    }
}
