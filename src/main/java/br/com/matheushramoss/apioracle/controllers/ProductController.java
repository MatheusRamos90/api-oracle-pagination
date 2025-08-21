package br.com.matheushramoss.apioracle.controllers;

import br.com.matheushramoss.apioracle.dto.Product;
import br.com.matheushramoss.apioracle.dto.response.ProductListResponse;
import br.com.matheushramoss.apioracle.mapper.ProductControllerMapper;
import br.com.matheushramoss.apioracle.usecase.ListProductsUseCase;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/v1/products")
@RequiredArgsConstructor
@Validated
public class ProductController {
    
    private final ListProductsUseCase listProductsUseCase;
    private final ProductControllerMapper productControllerMapper;
    
    @GetMapping
    public ResponseEntity<ProductListResponse> listProducts(
            @RequestParam(defaultValue = "0") Integer page,
            @RequestParam(defaultValue = "10") Integer size) {
        
        log.info("Controller: Recebendo requisição para listar produtos - page: {}, size: {}", page, size);
        
        Pageable pageable = PageRequest.of(page, size);
        
        Page<Product> productPage = listProductsUseCase.execute(pageable);
        
        ProductListResponse response = productControllerMapper.toProductListResponse(
                productPage.getContent(), 
                page, 
                size, 
                productPage.getTotalElements()
        );
        
        log.info("Controller: Retornando {} produtos da página {} de {} total", 
                response.getContent().size(), page, productPage.getTotalElements());
        
        return ResponseEntity.ok(response);
    }
}
