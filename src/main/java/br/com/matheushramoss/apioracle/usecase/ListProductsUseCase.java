package br.com.matheushramoss.apioracle.usecase;

import br.com.matheushramoss.apioracle.dto.Product;
import br.com.matheushramoss.apioracle.gateways.ProductGateway;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Slf4j
@Service
@RequiredArgsConstructor
public class ListProductsUseCase {
    
    private final ProductGateway productGateway;
    
    public Page<Product> execute(Pageable pageable) {
        log.info("UseCase: Iniciando execução para listar produtos - page: {}, size: {}", 
                pageable.getPageNumber(), pageable.getPageSize());
        
        Page<Product> products = productGateway.list(pageable);
        
        log.info("UseCase: Execução concluída. Retornando {} produtos da página {} de {} total", 
                products.getContent().size(), pageable.getPageNumber(), products.getTotalElements());
        
        return products;
    }
}
