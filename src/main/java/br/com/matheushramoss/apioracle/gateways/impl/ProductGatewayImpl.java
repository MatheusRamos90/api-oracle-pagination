package br.com.matheushramoss.apioracle.gateways.impl;

import br.com.matheushramoss.apioracle.dto.Product;
import br.com.matheushramoss.apioracle.gateways.ProductGateway;
import br.com.matheushramoss.apioracle.mapper.ProductMapper;
import br.com.matheushramoss.apioracle.model.ProductEntity;
import br.com.matheushramoss.apioracle.repositories.ProductRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Slf4j
@Service
@RequiredArgsConstructor
public class ProductGatewayImpl implements ProductGateway {
    
    private final ProductRepository productRepository;
    private final ProductMapper productMapper;
    
    @Override
    public Page<Product> list(Pageable pageable) {
        log.info("Gateway: Iniciando busca de produtos - page: {}, size: {}", pageable.getPageNumber(), pageable.getPageSize());
        
        Page<ProductEntity> entityPage = productRepository.findAllWithPagination(pageable);
        Page<Product> productPage = entityPage.map(productMapper::toDto);
        
        log.info("Gateway: Encontrados {} produtos na página {} de {} total", 
                productPage.getContent().size(), pageable.getPageNumber(), productPage.getTotalElements());
        
        return productPage;
    }
}
