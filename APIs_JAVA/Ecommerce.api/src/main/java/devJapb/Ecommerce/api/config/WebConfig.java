package devJapb.Ecommerce.api.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.http.CacheControl;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.nio.file.Paths;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    // 1. ENSINA O SPRING ONDE ESTÃO AS FOTOS (O que estava faltando/errado)
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        String uploadDir = "C:/Users/jorge.prado/Downloads/pessoais/Projetos/E-commerce-fotos/products/";
        String uploadDirUser = "C:/Users/jorge.prado/Downloads/pessoais/Projetos/E-commerce-fotos/user/";

        registry.addResourceHandler("/uploads/**")
                .addResourceLocations("file:///" + uploadDir)
                .addResourceLocations("file:///" + uploadDirUser)
                .setCachePeriod(0)
                .setCacheControl(CacheControl.noCache())
                .resourceChain(true); // Adiciona uma cadeia de recursos para facilitar o processamento
    }

    @Override
    public void addCorsMappings(CorsRegistry registry){

        registry.addMapping("/**")
                .allowedOrigins("*")
                .allowedMethods("GET","POST","PUT","DELETE","OPTIONS")
                .allowedHeaders("*")
                .allowCredentials(false);
    }
}
