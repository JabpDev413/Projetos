package com.jabpDev.app_spring_api;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Profile;

@SpringBootApplication
public class AppSpringApiApplication {

	public static void main(String[] args) {
		SpringApplication.run(AppSpringApiApplication.class, args);
		System.out.println("RODANDO");
	}

}
