package jabp.dev.gmail.com.innamoratoapi.core.services;


import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.JwtException;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.WebSocketSession;

@Service
@AllArgsConstructor
public class ServicosGeral {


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
}
