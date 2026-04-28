package devJapb.Ecommerce.api.utils;

import devJapb.Ecommerce.api.entity.PasswordReset;
import devJapb.Ecommerce.api.entity.Usuario;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.PasswordResetRepository;
import devJapb.Ecommerce.api.repository.UsuarioRepository;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.security.authentication.AnonymousAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.Base64;
import java.util.List;
import java.util.Objects;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Slf4j
public class Utils {

    private static final SecureRandom secureRandom = new SecureRandom();
    private final PasswordResetRepository passwordResetRepository;
    private final JavaMailSender javaMailSender;

    private final UsuarioRepository usuarioRepository;

    public static String generateVerificationCode() {
        // Gera um número de 6 dígitos (de 1000 a 9999)
        int code = 1000 + secureRandom.nextInt(9000);
        return String.valueOf(code);
    }

    // Cron expression ou fixedDelay. 600000ms = 10 minutos
    @Scheduled(fixedDelay = 600000)
    @Transactional
    public void verificarCodigoExpiracao(){
        try{
            LocalDateTime limite = LocalDateTime.now().minusMinutes(10);

            List<PasswordReset> pendentes = passwordResetRepository.buscarCodigosPendentes(limite);

            if (!pendentes.isEmpty()) {
                pendentes.forEach(reset -> {
                    reset.setExpirado(true);
                    reset.setDataExpiracao(LocalDateTime.now());
                });

                passwordResetRepository.saveAll(pendentes);
            }
        } catch (Exception e) {
            System.err.println();
        }
    }

    public void enviarEmailRedefinirSenha(String destinatario, int codigo, String nome) {
        StringBuilder texto = new StringBuilder();

        texto.append("Olá, ").append(nome).append("!\n\n")
                .append("Recebemos uma solicitação para redefinir sua senha.\n\n")
                .append("Para continuar com o processo, utilize o código abaixo:\n\n")
                .append("🔑 Código de verificação: ").append(codigo).append("\n\n")
                .append("Este código é válido por 10 minutos e deve ser inserido na tela de redefinição de senha.\n\n")
                .append("Se você não solicitou esta redefinição, por favor ignore este e-mail — sua conta continuará segura.\n\n")
                .append("Atenciosamente,\n")
                .append("Equipe de Suporte. 🦷\n\n");
//                .append("📧 suporte@dente.com.br");

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(destinatario);
        message.setSubject("Redefinição de senha.");
        message.setText(texto.toString());

        javaMailSender.send(message);
    }

    public Usuario getUsuario(){
        String email =  Objects.requireNonNull(SecurityContextHolder.getContext().getAuthentication()).getName();
        System.err.println("Email: "+email);
        Optional<Usuario> usuario = usuarioRepository.findByEmail(email);
        if (usuario.isEmpty()){
            throw new CustomException("Realizar login.");
        }
        System.err.println("usuario: " + usuario.get().getEmail());
        if (usuario.isPresent()){
            return usuario.get();
        }else{
            System.err.println("usuario else: " + usuario.get().getEmail());
            return Usuario.builder().build();
        }

    }

    public String formatarNome(String nome) {
        if (nome == null || nome.isBlank()) return nome;
        String texto = nome.trim().toLowerCase();
        return texto.substring(0, 1).toUpperCase() + texto.substring(1);
    }

    public String salvarFotoBase64(String base64Image, String uploadDir, Long productId, Long storeId) {
        // 1. Define o nome do arquivo: IDProduto + IDStore + .png
        String fileName = productId + "_" + storeId + ".png";

        try {
            // 2. Limpa a String Base64 (remove o prefixo 'data:image/png;base64,' se existir)
            String base64Data = base64Image.contains(",") ? base64Image.split(",")[1] : base64Image;

            // 3. Decodifica para array de bytes
            byte[] imageBytes = Base64.getDecoder().decode(base64Data);

            // 4. Garante que o diretório existe, se não, cria
            Path directory = Paths.get(uploadDir);
            if (!Files.exists(directory)) {
                Files.createDirectories(directory);
            }

            // 5. Define o caminho completo do arquivo
            Path filePath = directory.resolve(fileName);

            // 6. Escreve os bytes no arquivo (salva no disco)
            try (FileOutputStream fos = new FileOutputStream(filePath.toFile())) {
                fos.write(imageBytes);
            }

            return fileName;

        } catch (IOException e) {
            throw new CustomException("Erro ao processar ou salvar a imagem");
        } catch (IllegalArgumentException e) {
            throw new CustomException("Imagem vazia");
        }
    }


    public String salvarFotoUserBase64(String base64Image, String uploadDir, Long userId,String name) {
        // 1. Define o nome do arquivo: IDProduto + IDStore + .png
        String fileName = userId + "_" + name.trim().replaceAll("\\s+", "_") + ".png";

        try {
            // 2. Limpa a String Base64 (remove o prefixo 'data:image/png;base64,' se existir)
            String base64Data = base64Image.contains(",") ? base64Image.split(",")[1] : base64Image;

            // 3. Decodifica para array de bytes
            byte[] imageBytes = Base64.getDecoder().decode(base64Data);

            // 4. Garante que o diretório existe, se não, cria
            Path directory = Paths.get(uploadDir);
            if (!Files.exists(directory)) {
                Files.createDirectories(directory);
            }

            // 5. Define o caminho completo do arquivo
            Path filePath = directory.resolve(fileName);

            // 6. Escreve os bytes no arquivo (salva no disco)
            try (FileOutputStream fos = new FileOutputStream(filePath.toFile())) {
                fos.write(imageBytes);
            }

            return fileName;

        } catch (IOException e) {
            throw new CustomException("Erro ao processar ou salvar a imagem");
        } catch (IllegalArgumentException e) {
            throw new CustomException("Imagem vazia");
        }
    }
}
