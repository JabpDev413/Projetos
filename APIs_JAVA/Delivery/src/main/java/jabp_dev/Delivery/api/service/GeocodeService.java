package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.entregador.CoordenadasRequest;
import org.apache.hc.client5.http.impl.classic.CloseableHttpClient;
import org.apache.hc.client5.http.impl.classic.HttpClients;
import org.apache.hc.client5.http.impl.io.PoolingHttpClientConnectionManager;
import org.apache.hc.client5.http.impl.io.PoolingHttpClientConnectionManagerBuilder;
import org.apache.hc.client5.http.ssl.NoopHostnameVerifier;
import org.apache.hc.client5.http.ssl.SSLConnectionSocketFactory;
import org.apache.hc.core5.ssl.SSLContexts;
import org.apache.hc.core5.ssl.TrustStrategy;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.http.client.HttpComponentsClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

import javax.net.ssl.SSLContext;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.cert.X509Certificate;

@Component
public class GeocodeService {

    private final RestTemplate restTemplate;
    private final ObjectMapper mapper = new ObjectMapper();

    public GeocodeService() {
        try {
            this.restTemplate = createRestTemplateIgnoringSSL();
        } catch (Exception e) {
            throw new RuntimeException("Erro ao configurar RestTemplate SSL", e);
        }
    }

    private RestTemplate createRestTemplateIgnoringSSL() throws Exception {
        // Aceita qualquer certificado
        TrustStrategy acceptingStrategy = (X509Certificate[] chain, String authType) -> true;

        SSLContext sslContext = SSLContexts.custom()
                .loadTrustMaterial(null, acceptingStrategy)
                .build();

        SSLConnectionSocketFactory csf = new SSLConnectionSocketFactory(sslContext, NoopHostnameVerifier.INSTANCE);

        PoolingHttpClientConnectionManager connectionManager = PoolingHttpClientConnectionManagerBuilder.create()
                .setSSLSocketFactory(csf)
                .build();

        CloseableHttpClient httpClient = HttpClients.custom()
                .setConnectionManager(connectionManager)
                .build();

        HttpComponentsClientHttpRequestFactory requestFactory = new HttpComponentsClientHttpRequestFactory(httpClient);
        return new RestTemplate(requestFactory);
    }

    public CoordenadasRequest obterCoordenadas(String coordenadasString) {
        try {
            if (coordenadasString == null || coordenadasString.trim().isEmpty()) {
                System.err.println("String de coordenadas está vazia ou nula.");
                return null;
            }

            // 1. Divide a string pela vírgula
            String[] partes = coordenadasString.split(",");

            if (partes.length != 2) {
                System.err.println("Formato de coordenadas inválido: " + coordenadasString);
                return null;
            }

            // 2. Converte para double removendo espaços em branco
            // O Double.parseDouble já lida com o sinal de negativo (-) corretamente
            double lat = Double.parseDouble(partes[0].trim());
            double lon = Double.parseDouble(partes[1].trim());

            return new CoordenadasRequest(lat, lon);

        } catch (NumberFormatException e) {
            System.err.println("Erro ao converter valores numéricos nas coordenadas: " + coordenadasString);
        } catch (Exception e) {
            System.err.println("Erro inesperado ao processar coordenadas: " + e.getMessage());
        }
        return null;
    }
}