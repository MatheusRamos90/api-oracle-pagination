package br.com.matheushramoss.apioracle.dto.request;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Max;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ProductListRequest {
    
    @Builder.Default
    @Min(value = 0, message = "Página deve ser maior ou igual a 0")
    private Integer page = 0;
    
    @Builder.Default
    @Min(value = 1, message = "Tamanho da página deve ser maior que 0")
    @Max(value = 100, message = "Tamanho da página deve ser menor ou igual a 100")
    private Integer size = 10;
}
