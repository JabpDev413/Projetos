package devJapb.Ecommerce.api.controllers;


import devJapb.Ecommerce.api.dto.responses.CustomerDashboardResponse;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.services.CustomerService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/customer")
@AllArgsConstructor
public class CustomerController {

    private CustomerService customerService;

    @GetMapping("/findProductsToCustomer")
    public List<CustomerDashboardResponse> findProductsToCustomer()throws Exception{
        try {
            return customerService.findProductsToCustomer();
        } catch (RuntimeException e) {
            System.err.println(e.getMessage());
            throw new CustomException("Não foi possível carregar os produtos");
        }
    }
}
