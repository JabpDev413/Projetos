package jabp.dev.gmail.com.innamoratoapi.core.configuration;

import io.jsonwebtoken.Claims;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import jabp.dev.gmail.com.innamoratoapi.core.services.ServicosGeral;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.AllArgsConstructor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.List;

@Component
@AllArgsConstructor
public class AuthorizationFilter extends OncePerRequestFilter {

    private final FiltrosLiberados filtrosLiberados;
    private ServicosGeral servicosGeral;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)throws ServletException, IOException {
        String path = request.getServletPath();
        String header = request.getHeader("Authorization");

        System.out.println("Path de requisição: " + path);

        if (path.equals("/cliente/buscar/nrPedido") || path.equals("/payment/teste")){
            if (header == null || !header.startsWith("Bearer ")){
                throw new CustomException("Mesa não informada");
            }
            try {
                String token = header.substring(7);
                Claims claims = servicosGeral.validarTokenRequesicao(token,response);
                if (claims.isEmpty()){
                    throw new CustomException("Token invalido");
                }
                String mesa = claims.get("mesa", String.class);


                UsernamePasswordAuthenticationToken auth = new UsernamePasswordAuthenticationToken(mesa, null, List.of());

                auth.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                SecurityContextHolder.getContext().setAuthentication(auth);

                filterChain.doFilter(request,response);
            } catch (Exception e) {
                System.out.println("Exception: "+ e.getMessage());
            }
        }else{
            filterChain.doFilter(request,response);
//            return;
        }
    }
}
