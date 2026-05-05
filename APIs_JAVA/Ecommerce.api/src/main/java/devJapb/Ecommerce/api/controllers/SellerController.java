package devJapb.Ecommerce.api.controllers;


import devJapb.Ecommerce.api.dto.request.SellerAddProductRequest;
import devJapb.Ecommerce.api.dto.request.SellerSendOrderRequest;
import devJapb.Ecommerce.api.dto.responses.AppPaymentMethodResponse;
import devJapb.Ecommerce.api.dto.responses.SellerDashboardResponse;
import devJapb.Ecommerce.api.dto.responses.SellerOrderResponse;
import devJapb.Ecommerce.api.dto.responses.SellerProductResponse;
import devJapb.Ecommerce.api.entity.Usuario;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.services.SellerService;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.List;

@RestController
@RequestMapping("/seller")
@AllArgsConstructor
public class SellerController {

    private SellerService sellerService;

    @PostMapping("/addProduct")
    public List<SellerProductResponse> addProduct (@RequestBody SellerAddProductRequest body)throws Exception{
        try {
            return sellerService.addProduct(body);
        }catch (Exception e){
            throw new CustomException(e.getMessage());
        }
    }

    @GetMapping("/findAllProduct")
    public List<SellerProductResponse> findAllProduct ()throws Exception{
        try {
            return sellerService.findAllProduct();
        }catch (Exception e){
            throw new CustomException(e.getMessage());
        }
    }

    @PostMapping("/editProduct")
    public List<SellerProductResponse> editProduct (@RequestBody SellerAddProductRequest body)throws Exception{
        try {
            return sellerService.editProduct(body);
        }catch (Exception e){
            throw new CustomException(e.getMessage());
        }
    }

    @DeleteMapping("/deleteProduct")
    public List<SellerProductResponse> deleteProduct (@RequestParam Long id)throws Exception{
        try {
            return sellerService.deleteProduct(id);
        }catch (Exception e){
            throw new CustomException(e.getMessage());
        }
    }

    @GetMapping("/ativePaymentMethod")
    public List<AppPaymentMethodResponse> ativePaymentMethod(@RequestParam Long id,@RequestParam  Boolean ative)throws Exception{
        try {
            return sellerService.ativePaymentMethod(id,ative);
        }catch (Exception e){
            throw new CustomException(e.getMessage());
        }
    }

    @GetMapping("/findStoreDashboard")
    public SellerDashboardResponse findStoreDashboard(@RequestParam Integer dias)throws Exception{
        try {
            return sellerService.getStoreDashboard(dias);
        }catch (Exception e){
            throw new CustomException(e.getMessage());
        }
    }

    @GetMapping("/findOrdersSeller")
    public List<SellerOrderResponse> findOrdersSeller()throws Exception{
        try {
            return sellerService.findOrdersSeller();
        } catch (Exception e) {
            throw new CustomException(e.getMessage());
        }
    }

    @PutMapping("/sendOrderToUser")
    public void sendOrderToUser(@RequestBody SellerSendOrderRequest body)throws Exception{
        try {
            sellerService.sendOrderToUser(body.orderId(), body.orderNumber());
        }catch (Exception e) {
            throw new CustomException(e.getMessage());
        }
    }

    @PutMapping("/ativeStore")
    public ResponseEntity<?> ativeStore(@RequestBody Boolean ativeStore)throws Exception{
        try {
            return sellerService.ativeStore(ativeStore);
        }catch (Exception e) {
            throw new CustomException(e.getMessage());
        }
    }
}
