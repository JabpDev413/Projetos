package devJapb.Ecommerce.api.services;

import devJapb.Ecommerce.api.dto.responses.CustomerDashboardResponse;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.ProductRepository;
import devJapb.Ecommerce.api.repository.StoresRepository;
import devJapb.Ecommerce.api.utils.Utils;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;

@Service
@AllArgsConstructor
public class CustomerService {

    private ProductRepository productRepository;
    private Utils utils;
    private StoresRepository storesRepository;

    public List<CustomerDashboardResponse> findProductsToCustomer() throws Exception{
        try {
            return productRepository.findByStoreAtiveTrue();
        } catch (RuntimeException e) {
            System.err.println("Erro do service: " + Arrays.toString(e.getStackTrace()));
            throw new CustomException(e.getMessage());
        }
    }
}
