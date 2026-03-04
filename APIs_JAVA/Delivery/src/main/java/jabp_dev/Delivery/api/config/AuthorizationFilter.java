package jabp_dev.Delivery.api.config;

import io.jsonwebtoken.Claims;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.AllArgsConstructor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.rmi.RemoteException;
import java.util.List;


@Component
@AllArgsConstructor
public class AuthorizationFilter extends OncePerRequestFilter {

    private final Filter filter;
    private UtilsService utilsService;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)throws ServletException, IOException {
        String path = request.getServletPath();
        String header = request.getHeader("Authorization");

        if (path.startsWith(filter.getAuth()) ||
                path.startsWith(filter.getMenu()) ||
                path.startsWith("/public")
        ){
            filterChain.doFilter(request,response);
            return;
        }

        if (header == null || !header.startsWith("Bearer ")){
            throw new RuntimeException("Precisa realizar login");
        }

        try {
            String token = header.substring(7);
            Claims claims = utilsService.validarToken(token);
            if (claims.isEmpty()){
                throw new RuntimeException("Precisa realizar login");
            }
            String email = claims.get("email", String.class);
            UsernamePasswordAuthenticationToken auth = new UsernamePasswordAuthenticationToken(email,null, List.of());
            auth.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
            SecurityContextHolder.getContext().setAuthentication(auth);

            filterChain.doFilter(request,response);
        }catch (Exception e){
            System.out.println(e.getMessage());
            throw new RuntimeException("Você não esta logado");
        }
    }

}
