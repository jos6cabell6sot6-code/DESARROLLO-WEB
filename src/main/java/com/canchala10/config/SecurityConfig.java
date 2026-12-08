
package com.canchala10.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;

import com.canchala10.model.Usuario;
import com.canchala10.repository.UsuarioRepository;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    private final UsuarioRepository usuarioRepository;

    public SecurityConfig(UsuarioRepository usuarioRepository) {
        this.usuarioRepository = usuarioRepository;
    }

    // ==========================================
    // CONFIGURACIÓN PRINCIPAL DE SEGURIDAD
    // ==========================================

    @Bean
    public SecurityFilterChain filterChain(
            HttpSecurity http) throws Exception {

        http

            // ==========================================
            // CONFIGURACIÓN CSRF
            // ==========================================

            // Se mantiene deshabilitado temporalmente
            // como en tu configuración original.
            .csrf(csrf -> csrf.disable())

            // ==========================================
            // CONFIGURACIÓN DE ACCESO
            // ==========================================

            .authorizeHttpRequests(auth -> auth

                // Permitir FORWARD y ERROR
                .dispatcherTypeMatchers(
                    jakarta.servlet.DispatcherType.FORWARD,
                    jakarta.servlet.DispatcherType.ERROR
                ).permitAll()

                // ==========================================
                // ARCHIVOS ESTÁTICOS
                // ==========================================

                .requestMatchers(
                    new AntPathRequestMatcher("/css/**"),
                    new AntPathRequestMatcher("/js/**"),
                    new AntPathRequestMatcher("/images/**"),
                    new AntPathRequestMatcher("/img/**"),
                    new AntPathRequestMatcher("/webjars/**")
                ).permitAll()

                // ==========================================
                // PÁGINAS PÚBLICAS
                // ==========================================

                .requestMatchers(
                    new AntPathRequestMatcher("/"),
                    new AntPathRequestMatcher("/login"),
                    new AntPathRequestMatcher("/registro"),
                    new AntPathRequestMatcher("/registrar"),
                    new AntPathRequestMatcher("/recuperar-password"),
                    new AntPathRequestMatcher("/api/consultar-dni"),
                    new AntPathRequestMatcher("/canchas"),
                    new AntPathRequestMatcher("/api/pos/**")
                ).permitAll()

                // ==========================================
                // OPERACIONES EXCLUSIVAS DEL ADMIN
                // ==========================================

                // Confirmar reservas: solamente ADMIN
                .requestMatchers(
                    new AntPathRequestMatcher(
                        "/admin/reservas/confirmar/**"
                    )
                ).hasRole("ADMIN")

                // Cambiar estado de reservas: solamente ADMIN
                .requestMatchers(
                    new AntPathRequestMatcher(
                        "/admin/reservas/estado/**"
                    )
                ).hasRole("ADMIN")

                // ==========================================
                // RESTO DE ADMINISTRACIÓN
                // ==========================================

                // ADMIN y CAJERO pueden ingresar
                // a las demás páginas administrativas.
                .requestMatchers(
                    new AntPathRequestMatcher("/admin/**")
                ).hasAnyRole("ADMIN", "CAJERO")

                // ==========================================
                // DEMÁS PÁGINAS
                // ==========================================

                // Requieren autenticación
                .anyRequest().authenticated()
            )

            // ==========================================
            // CONFIGURACIÓN DEL LOGIN
            // ==========================================

            .formLogin(form -> form

                .loginPage("/login")

                .loginProcessingUrl("/login")

                .successHandler(customSuccessHandler())

                .failureUrl("/login?error=true")

                .permitAll()
            )

            // ==========================================
            // CONFIGURACIÓN DEL LOGOUT
            // ==========================================

            .logout(logout -> logout

                .logoutRequestMatcher(
                    new AntPathRequestMatcher("/logout", "GET")
                )

                .logoutSuccessUrl("/login?logout=true")

                .invalidateHttpSession(true)

                .deleteCookies("JSESSIONID")

                .permitAll()
            );

        return http.build();
    }

    // ==========================================
    // REDIRECCIÓN DESPUÉS DEL LOGIN
    // ==========================================

    @Bean
    public AuthenticationSuccessHandler customSuccessHandler() {

        return (request, response, authentication) -> {

            String username = authentication.getName();

            // Buscar usuario por DNI o correo electrónico
            Usuario usuario = usuarioRepository
                    .findByDni(username)
                    .orElseGet(() ->
                        usuarioRepository
                            .findByEmail(username)
                            .orElse(null)
                    );

            if (usuario != null) {

                // ==========================================
                // GUARDAR INFORMACIÓN EN LA SESIÓN
                // ==========================================

                request.getSession().setAttribute(
                    "usuarioId",
                    usuario.getId()
                );

                request.getSession().setAttribute(
                    "usuarioNombre",
                    usuario.getNombres()
                );

                request.getSession().setAttribute(
                    "usuarioRol",
                    usuario.getRol().name()
                );

                // ==========================================
                // REDIRECCIÓN SEGÚN EL ROL
                // ==========================================

                if (usuario.getRol() == Usuario.RolUsuario.ADMIN) {

                    // Administrador
                    response.sendRedirect("/admin/dashboard");

                } else if (usuario.getRol() == Usuario.RolUsuario.CAJERO) {

                    // Cajero
                    response.sendRedirect("/admin/dashboard");

                } else {

                    // Cliente
                    response.sendRedirect("/");
                }

            } else {

                response.sendRedirect("/login?error=true");
            }
        };
    }
}
