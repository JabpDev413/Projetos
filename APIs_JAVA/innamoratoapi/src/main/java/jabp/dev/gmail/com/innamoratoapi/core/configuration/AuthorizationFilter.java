package jabp.dev.gmail.com.innamoratoapi.core.configuration;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

@Component
@AllArgsConstructor
public class AuthorizationFilter extends OncePerRequestFilter {

    private final FiltrosLiberados filtrosLiberados;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)throws ServletException, IOException {
        String path = request.getServletPath();
        String header = request.getHeader("Authorization");

        if (path.startsWith("/**")
        ){
            filterChain.doFilter(request,response);
            return;
        }
        try {
            filterChain.doFilter(request,response);
        } catch (Exception e) {
            System.out.println("Exception: "+ e.getMessage());
        }
    }
}
