package com.canchala10;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.security.servlet.SecurityAutoConfiguration;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication(exclude = {SecurityAutoConfiguration.class})
public class CanchaLa10Application extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(CanchaLa10Application.class);
    }

    public static void main(String[] args) {

        SpringApplication.run(CanchaLa10Application.class, args);

        System.out.println("========================================");
        System.out.println("       CANCHA LA 10 INICIADO 🚀");
        System.out.println("       URL: http://localhost:8081");
        System.out.println("========================================");
    }
}