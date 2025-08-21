package br.com.matheushramoss.apioracle.mapper;

import br.com.matheushramoss.apioracle.dto.Product;
import br.com.matheushramoss.apioracle.model.ProductEntity;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

import java.util.List;

@Mapper(componentModel = "spring")
public interface ProductMapper {
    
    ProductMapper INSTANCE = Mappers.getMapper(ProductMapper.class);
    
    Product toDto(ProductEntity entity);
    
    ProductEntity toEntity(Product dto);
    
    List<Product> toDtoList(List<ProductEntity> entities);
    
    List<ProductEntity> toEntityList(List<Product> dtos);
}
