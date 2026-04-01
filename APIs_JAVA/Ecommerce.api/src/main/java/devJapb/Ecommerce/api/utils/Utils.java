package devJapb.Ecommerce.api.utils;

import devJapb.Ecommerce.api.entity.PasswordReset;
import devJapb.Ecommerce.api.repository.PasswordResetRepository;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
public class Utils {

    private static final SecureRandom secureRandom = new SecureRandom();
    private PasswordResetRepository passwordResetRepository;
    private final JavaMailSender javaMailSender;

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
}
