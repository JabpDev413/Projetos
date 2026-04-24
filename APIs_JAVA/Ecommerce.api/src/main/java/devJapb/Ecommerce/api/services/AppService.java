package devJapb.Ecommerce.api.services;

import devJapb.Ecommerce.api.dto.responses.AppCategorysResponse;
import devJapb.Ecommerce.api.entity.Categoria;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.CategoriaRepository;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class AppService {

    private CategoriaRepository categoriaRepository;

    public List<AppCategorysResponse> findAllCategorys()throws Exception{
        try {
            List<AppCategorysResponse> response = new ArrayList<>();
            List<Categoria> categoriaList = categoriaRepository.findAll();
            if (categoriaList.isEmpty()){
                return new ArrayList<>();
            }
            return categoriaList.stream().map(categoria -> new AppCategorysResponse(
                    categoria.getId(),
                    categoria.getNome().getDescricao(),
                    categoria.getDescription()
            )).collect(Collectors.toList());
        }catch (Exception e){
            throw new CustomException("Erro ao buscar categorias");
        }
    }
}
