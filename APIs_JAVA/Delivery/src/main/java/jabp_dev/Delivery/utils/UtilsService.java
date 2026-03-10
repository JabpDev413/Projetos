package jabp_dev.Delivery.utils;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import jabp_dev.Delivery.api.entity.Logs;
import jabp_dev.Delivery.api.entity.LogsError;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.LogsErrorRepository;
import jabp_dev.Delivery.api.repositorios.LogsRepository;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import jabp_dev.Delivery.api.repositorios.UsuarioRepository;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.transaction.Transactional;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.WebSocketSession;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class UtilsService {

    private final LogsErrorRepository logsErrorRepository;
    private final LogsRepository logsRepository;
    private final UsuarioRepository usuarioRepository;
    private final PedidoRepository pedidoRepository;



    @Getter
    @Value("${app.remote-url}")
    private String remoteUrl;

    @Getter
    @Value("${jwt.secret}")
    private String secretKey;

    @Getter
    @Value(("{mercadopago.access.token}"))
    private String mpToken;

    public UtilsService(LogsErrorRepository logsErrorRepository, LogsRepository logsRepository, UsuarioRepository usuarioRepository, PedidoRepository pedidoRepository){
        this.logsErrorRepository = logsErrorRepository;
        this.logsRepository = logsRepository;
        this.usuarioRepository = usuarioRepository;
        this.pedidoRepository = pedidoRepository;
    }

    @Transactional
    public void gravarLogsError(LogsError request){
        LogsError logsError = LogsError.builder()
                .timestamp(request.getTimestamp())
                .status(request.getStatus())
                .error(request.getError())
                .fileName(request.getFileName())
                .lineNumber(request.getLineNumber())
                .methodName(request.getMethodName())
                .build();
        logsErrorRepository.save(logsError);
    }

    @Transactional
    public void gravarLogs(Map<String,Object> map){
        Logs logs = Logs.builder()
                .timestamp(LocalDateTime.now())
                .methodName((String) map.get("methodName"))
                .fileName((String) map.get("fileName"))
                .parametros((String) map.get("parametros"))
                .usuario((Usuario) map.get("usuario"))
                .build();
        logsRepository.save(logs);
    }

    public String gerarToken(String email){
        Map<String,Object> claims = new HashMap<>();
        claims.put("email",email);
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

    public String accessTokenMp(){
        return mpToken;
    }

    public Usuario getUsuario(){
        String email =  SecurityContextHolder.getContext().getAuthentication().getName();
        System.out.println("Email: "+email);
        Optional<Usuario> usuario = usuarioRepository.findByEmail(email);
        if (usuario.isEmpty()){
            throw new ErrorException("Realizar cadastro.");
        }
        return usuario.get();
    }

    public Long gerarCodigoUnico() {
        Long codigo;
        do {
            codigo = gerarCodigoPedido();
        } while (pedidoRepository.existsByCodigo(codigo));

        return codigo;
    }

    public Long gerarCodigoPedido() {
        Random random = new Random();
        Long numero = (long) (random.nextInt((90000000) + 10000000));
        return numero;
    }

    public String getTokenForHeaders(WebSocketSession socketSession){
        System.out.println("entrou token: ");
        String query = socketSession.getUri().getQuery();
        System.out.println("pegou query: " + query);
        Map<String, String> param =   Arrays.stream(query.split("&"))
                .map(p -> p.split("="))
                .collect(Collectors.toMap(p -> p[0], p -> p[1]));
        System.out.println("pegou param: " + param);
        String header = param.get("token");
        System.out.println("pegou token: " + header);
        if (header.isEmpty()){
            throw new ErrorException("Sem permissão para enviar notficações");
        }
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(Keys.hmacShaKeyFor(secretKey.getBytes()))
                .build()
                .parseClaimsJws(header)
                .getBody();
        if (claims.isEmpty()){
            throw new ErrorException("Realizar login");
        }else{
            return claims.get("email", String.class);
        }

    }


}
