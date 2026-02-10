package jabp.dev.gmail.com.innamoratoapi.core.services;


import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Mesa;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.MesaRepository;
import jakarta.servlet.http.HttpServletResponse;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.WebSocketSession;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Service
@AllArgsConstructor
public class ServicosGeral {

    private MesaRepository mesaRepository;

    public Mesa getUsuario(){
        String mesa =  SecurityContextHolder.getContext().getAuthentication().getName();
        System.out.println("mesa: "+ mesa);
        Optional<Mesa> mesaOptional = mesaRepository.findByMesa(mesa);
        if (mesa.isEmpty()){
            throw new CustomException("Mesa não cadastrada");
        }
        return mesaOptional.get();
    }

    public Long getTokenFromHeaders(WebSocketSession socketSession){
        String header = socketSession.getHandshakeHeaders().getFirst("Authorization");
        if(header == null || !header.startsWith("Bearer ")){
            throw new CustomException("Sem conexáo");
        }
        Long token = Long.valueOf(header.substring(7));
        try {
            if (token == 0){
                throw new CustomException("Sem conexáo");
            }else{
                return token;
            }

        }catch (ExpiredJwtException e) {
            throw new CustomException("Sem conexão");

        } catch (JwtException e) {
            throw new CustomException("Sem conexão");
        }
    }


    public Claims validarTokenRequesicao(String token, HttpServletResponse response){
        String secretKey = "20a15725-24a2-4c39-94f4-7dbd5bbdfd42-72df871d-0d87-46cb-89ff-964a740d8653-4834a0fd-f1a8-4eeb-a0e9-a1cb3f35da5d-9c007f53-0ccc-4765-b9a0-56c0afd34aa0-b09ec25b-1bfc-4eb3-b621-d4d6a0252957";
        try{
            return Jwts.parserBuilder()
                    .setSigningKey(Keys.hmacShaKeyFor(secretKey.getBytes()))
                    .build()
                    .parseClaimsJws(token)
                    .getBody();
        }catch (CustomException e){
            return  Jwts.claims();
        }
    }

    public String gerarTokenCliente(String mesa) {

        Map<String, Object> claims = new HashMap<>();
        String secretKey = "20a15725-24a2-4c39-94f4-7dbd5bbdfd42-72df871d-0d87-46cb-89ff-964a740d8653-4834a0fd-f1a8-4eeb-a0e9-a1cb3f35da5d-9c007f53-0ccc-4765-b9a0-56c0afd34aa0-b09ec25b-1bfc-4eb3-b621-d4d6a0252957";

        claims.put("mesa", mesa);

        return Jwts.builder()
                .setClaims(claims)
                .setIssuedAt(new Date(System.currentTimeMillis()))
                // ❌ sem setExpiration
                .signWith(
                        Keys.hmacShaKeyFor(secretKey.getBytes()),
                        SignatureAlgorithm.HS256
                )
                .compact();
    }

}
