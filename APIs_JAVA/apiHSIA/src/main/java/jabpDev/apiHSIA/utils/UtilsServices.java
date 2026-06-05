package jabpDev.apiHSIA.utils;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;
import jabpDev.apiHSIA.entity.Usuario;
import jabpDev.apiHSIA.exception.ErrorException;
import jabpDev.apiHSIA.repository.UsuarioRepository;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.WebSocketSession;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;


@Service
public class UtilsServices {

    @Getter
    @Value("${jwt.secret}")
    private String secretKey;

    private final UsuarioRepository usuarioRepository;

    public UtilsServices(UsuarioRepository usuarioRepository){
        this.usuarioRepository = usuarioRepository;
    }


    public String gerarToken(String usuario){
        Map<String,Object> claims = new HashMap<>();
        claims.put("usuario",usuario);
        return Jwts.builder().setClaims(claims)
                .setIssuedAt(new Date(System.currentTimeMillis()))
                .setExpiration(Date.from(LocalDateTime.now().plusDays(30).atZone(ZoneId.systemDefault()).toInstant()))
                .signWith(Keys.hmacShaKeyFor(secretKey.getBytes()), SignatureAlgorithm.HS256)
                .compact();
    }

    public Claims validarToken(String token){
        try {
            return Jwts.parserBuilder()
                    .setSigningKey(Keys.hmacShaKeyFor(secretKey.getBytes()))
                    .build()
                    .parseClaimsJws(token)
                    .getBody();
        }catch (RuntimeException ignored){
            return Jwts.claims();
        }
    }

    public Usuario getUsuario(){
        String usuario =  SecurityContextHolder.getContext().getAuthentication().getName();
        Optional<Usuario> usuarioOptional = usuarioRepository.findByUsuario(usuario);
        if (usuarioOptional.isEmpty()){
            throw new ErrorException("Realizar cadastro.");
        }
        return usuarioOptional.get();
    }


    public Usuario getToken(WebSocketSession socketSession){
        String query = socketSession.getUri().getQuery();
        if (query == null){
            return null;
        }
        String token = query.replace("token=", "");
        Claims claims = validarToken(token);
        if (claims.isEmpty()){
            throw new RuntimeException("Precisa realizar login");
        }
        String usuario = claims.get("usuario", String.class);
        Optional<Usuario> usuarioOptional = usuarioRepository.findByUsuario(usuario);
        if (usuarioOptional.isEmpty()){
            throw new ErrorException("Realizar cadastro.");
        }
        return usuarioOptional.get();

    }

    public String lerArquivo(Path path) throws IOException {

        Charset[] charsets = {
                StandardCharsets.UTF_8,
                Charset.forName("windows-1252"),
                StandardCharsets.ISO_8859_1,
                Charset.forName("IBM037"), // EBCDIC
                Charset.forName("Cp1047")  // EBCDIC
        };

        byte[] bytes = Files.readAllBytes(path);

        for (Charset charset : charsets) {
            try {
                CharsetDecoder decoder = charset.newDecoder();
                decoder.onMalformedInput(CodingErrorAction.REPORT);
                decoder.onUnmappableCharacter(CodingErrorAction.REPORT);

                return decoder.decode(ByteBuffer.wrap(bytes)).toString();

            } catch (CharacterCodingException ignored) {
            }
        }

        throw new RuntimeException(
                "Não foi possível identificar a codificação do arquivo: "
        );
    }



}
