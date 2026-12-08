
package com.canchala10.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.canchala10.model.Reserva;
import com.canchala10.service.CanchaService;
import com.canchala10.service.ReservaService;
import com.canchala10.service.SedeService;
import com.canchala10.service.UsuarioService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final UsuarioService usuarioService;
    private final ReservaService reservaService;
    private final SedeService sedeService;
    private final CanchaService canchaService;

    public AdminController(
            UsuarioService usuarioService,
            ReservaService reservaService,
            SedeService sedeService,
            CanchaService canchaService) {

        this.usuarioService = usuarioService;
        this.reservaService = reservaService;
        this.sedeService = sedeService;
        this.canchaService = canchaService;
    }

    // ==========================================
    // DASHBOARD ADMINISTRATIVO
    // ==========================================

    @GetMapping("/dashboard")
    public String dashboard(
            Model model,
            HttpSession session) {

        if (!esAdministrador(session)) {
            return "redirect:/login";
        }

        List<Reserva> reservas = reservaService.listarTodas();

        model.addAttribute(
                "totalUsuarios",
                usuarioService.listarTodos().size()
        );

        model.addAttribute(
                "totalReservas",
                reservas.size()
        );

        model.addAttribute(
                "reservasPendientes",
                reservas.stream()
                        .filter(r -> r.getEstado()
                                == Reserva.EstadoReserva.PENDIENTE)
                        .count()
        );

        return "admin/dashboard";
    }

    // ==========================================
    // LISTAR USUARIOS
    // ==========================================

    @GetMapping("/usuarios")
    public String listarUsuarios(
            Model model,
            HttpSession session) {

        if (!esAdministrador(session)) {
            return "redirect:/login";
        }

        model.addAttribute(
                "usuarios",
                usuarioService.listarTodos()
        );

        return "admin/usuarios";
    }

    // ==========================================
    // DESACTIVAR USUARIO
    // ==========================================

    @GetMapping("/usuarios/desactivar/{id}")
    public String desactivarUsuario(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!esAdministrador(session)) {
            return "redirect:/login";
        }

        try {

            usuarioService.desactivarUsuario(id);

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Usuario desactivado exitosamente."
            );

        } catch (Exception e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Error al desactivar el usuario: " + e.getMessage()
            );
        }

        return "redirect:/admin/usuarios";
    }

    // ==========================================
    // CONTROL Y FILTROS DE RESERVAS
    // ==========================================

    @GetMapping("/reservas")
    public String listarReservas(

            @RequestParam(required = false)
            Reserva.EstadoReserva estado,

            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate fechaDesde,

            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate fechaHasta,

            @RequestParam(required = false)
            Long sedeId,

            @RequestParam(required = false)
            Long canchaId,

            @RequestParam(required = false)
            String busqueda,

            Model model,
            HttpSession session) {

        if (!esAdministrador(session)) {
            return "redirect:/login";
        }

        try {

            List<Reserva> reservas =
                    reservaService.listarReservasGestion(
                            estado,
                            fechaDesde,
                            fechaHasta,
                            sedeId,
                            canchaId,
                            busqueda
                    );

            model.addAttribute("reservas", reservas);

        } catch (RuntimeException e) {

            model.addAttribute("reservas", List.of());
            model.addAttribute("error", e.getMessage());
        }

        model.addAttribute(
                "estados",
                Reserva.EstadoReserva.values()
        );

        model.addAttribute(
                "sedes",
                sedeService.listarTodas()
        );

        model.addAttribute(
                "canchas",
                canchaService.listarTodas()
        );

        model.addAttribute("estadoSeleccionado", estado);
        model.addAttribute("fechaDesde", fechaDesde);
        model.addAttribute("fechaHasta", fechaHasta);
        model.addAttribute("sedeSeleccionada", sedeId);
        model.addAttribute("canchaSeleccionada", canchaId);
        model.addAttribute("busqueda", busqueda);

        model.addAttribute(
                "usuarioRol",
                session.getAttribute("usuarioRol")
        );

        return "admin/reservas";
    }

    // ==========================================
    // CONFIRMAR RESERVA - SOLO ADMIN
    // ==========================================

    @PostMapping("/reservas/confirmar/{id}")
    public String confirmarReserva(

            @PathVariable Long id,

            HttpSession session,

            RedirectAttributes redirectAttributes) {

        if (!esAdministrador(session)) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "No tienes permiso para confirmar reservas."
            );

            return "redirect:/admin/reservas";
        }

        Long administradorId =
                (Long) session.getAttribute("usuarioId");

        if (administradorId == null) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "No se pudo identificar al administrador. "
                    + "Vuelve a iniciar sesión."
            );

            return "redirect:/login";
        }

        try {

            reservaService.confirmarReserva(
                    id,
                    administradorId
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "La reserva fue confirmada correctamente."
            );

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );
        }

        return "redirect:/admin/reservas";
    }

    // ==========================================
    // ACTUALIZAR ESTADOS - SOLO ADMIN
    // ==========================================

    @PostMapping("/reservas/estado/{id}")
    public String actualizarEstadoReserva(

            @PathVariable Long id,

            @RequestParam
            Reserva.EstadoReserva estado,

            HttpSession session,

            RedirectAttributes redirectAttributes) {

        if (!esAdministrador(session)) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Solo el administrador puede modificar "
                    + "el estado de las reservas."
            );

            return "redirect:/admin/reservas";
        }

        Long administradorId =
                (Long) session.getAttribute("usuarioId");

        if (administradorId == null) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "No se pudo identificar al administrador."
            );

            return "redirect:/login";
        }

        try {

            reservaService.actualizarEstado(
                    id,
                    estado,
                    administradorId
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Estado actualizado correctamente."
            );

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );
        }

        return "redirect:/admin/reservas";
    }

    // ==========================================
    // CONSULTAR HISTORIAL DE UNA RESERVA
    // ==========================================

    @GetMapping("/reservas/historial/{id}")
    public String consultarHistorial(

            @PathVariable Long id,

            Model model,

            HttpSession session,

            RedirectAttributes redirectAttributes) {

        if (!esAdministrador(session)) {
            return "redirect:/login";
        }

        try {

            Reserva reserva = reservaService.buscarPorId(id)
                    .orElseThrow(() ->
                            new RuntimeException(
                                    "No se encontró la reserva solicitada."
                            )
                    );

            model.addAttribute("reserva", reserva);

            model.addAttribute(
                    "historial",
                    reservaService.listarHistorial(id)
            );

            return "admin/reserva-historial";

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );

            return "redirect:/admin/reservas";
        }
    }

    // ==========================================
    // COMPROBAR SI ES ADMINISTRADOR
    // ==========================================

    private boolean esAdministrador(HttpSession session) {

        return session != null
                && "ADMIN".equals(
                        session.getAttribute("usuarioRol")
                );
    }
}
