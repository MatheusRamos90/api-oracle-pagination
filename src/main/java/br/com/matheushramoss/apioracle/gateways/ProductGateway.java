package br.com.matheushramoss.apioracle.gateways;

import br.com.matheushramoss.apioracle.dto.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface ProductGateway {
    
    Page<Product> list(Pageable pageable);
}
