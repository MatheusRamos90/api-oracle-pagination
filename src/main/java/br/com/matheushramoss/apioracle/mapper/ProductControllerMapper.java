package br.com.matheushramoss.apioracle.mapper;

import br.com.matheushramoss.apioracle.dto.Product;
import br.com.matheushramoss.apioracle.dto.response.ProductListResponse;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.Named;


import java.util.List;

@Mapper(componentModel = "spring")
public interface ProductControllerMapper {
    
    @Mapping(target = "content", source = "products")
    @Mapping(target = "pageNumber", source = "page")
    @Mapping(target = "pageSize", source = "size")
    @Mapping(target = "totalElements", source = "totalElements")
    @Mapping(target = "totalPages", expression = "java(calculateTotalPages(size, totalElements))")
    @Mapping(target = "first", expression = "java(page == 0)")
    @Mapping(target = "last", expression = "java(isLastPage(page, size, totalElements))")
    ProductListResponse toProductListResponse(List<Product> products, int page, int size, long totalElements);
    
    @Named("calculateTotalPages")
    default int calculateTotalPages(int size, long totalElements) {
        return (int) Math.ceil((double) totalElements / size);
    }
    
    @Named("isLastPage")
    default boolean isLastPage(int page, int size, long totalElements) {
        return (page + 1) * size >= totalElements;
    }
}
