package br.com.matheushramoss.apioracle.repositories;

import br.com.matheushramoss.apioracle.model.ProductEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class ProductRepository {
    
    private final NamedParameterJdbcTemplate namedParameterJdbcTemplate;

    private final String queryPagination = """
                SELECT * FROM (
                    SELECT a.*, ROWNUM rnum FROM (
                        %s
                    ) a WHERE ROWNUM <= :limit
                ) WHERE rnum > :offset
                """;

    public ProductRepository(NamedParameterJdbcTemplate namedParameterJdbcTemplate) {
        this.namedParameterJdbcTemplate = namedParameterJdbcTemplate;
    }

    public Page<ProductEntity> findAllWithPagination(Pageable pageable) {
        String sql = """
                    SELECT
                    p.id,
                            p.name,
                            p.code,
                            p.description,
                            p.created_at,
                            p.updated_at
                    FROM products p
                    ORDER BY p.created_at DESC
                """;

        String countSql = "SELECT COUNT(*) FROM (".concat(sql).concat(")");
        
        int offset = pageable.getPageNumber() * pageable.getPageSize();
        int limit = pageable.getPageSize();
        
        Map<String, Object> params = Map.of(
                "offset", offset,
                "limit", offset + limit
        );

        List<ProductEntity> products = namedParameterJdbcTemplate.query(
            String.format(queryPagination, sql),
            params,
            new BeanPropertyRowMapper<>(ProductEntity.class)
        );
        
        Long totalElements = namedParameterJdbcTemplate.queryForObject(countSql, Map.of(), Long.class);
        
        return new PageImpl<>(products, pageable, totalElements != null ? totalElements : 0);
    }
}
