package br.com.matheushramoss.apioracle.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ProductEntity {
    
    private UUID id;
    private String name;
    private Long code;
    private String description;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
