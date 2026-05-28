package jabpDev.apiIA.service;

import com.pgvector.PGvector;
import jabpDev.apiIA.entity.CobolRoutineEntity;
import jabpDev.apiIA.model.CobolRoutine;
import jabpDev.apiIA.repository.CobolRoutineRepository;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@AllArgsConstructor
public class CobolPersistenceService {

    private CobolRoutineRepository repository;
    private CobolRoutineClassifierService classifierService;
    private final EmbeddingService embeddingService;

//    public void salvarRotinas(List<CobolRoutine> rotinas) {
//        for (CobolRoutine rotina : rotinas) {
//
//            String tipo = classifierService.classificar(
//                    rotina.getNomeRotina(),
//                    rotina.getCodigo()
//            );
//
//            float[] embeddingArray = embeddingService.gerarEmbedding(rotina.getCodigo())
//                    .stream()
//                    .mapToDouble(Double::doubleValue)
//                    .mapToObj(d -> (float) d)
//                    .collect(
//                            java.util.stream.Collectors.collectingAndThen(
//                                    java.util.stream.Collectors.toList(),
//                                    list -> {
//                                        float[] arr = new float[list.size()];
//                                        for (int i = 0; i < list.size(); i++) {
//                                            arr[i] = list.get(i);
//                                        }
//                                        return arr;
//                                    }
//                            )
//                    );
//
//            CobolRoutineEntity entity = new CobolRoutineEntity();
//            entity.setPrograma(rotina.getPrograma());
//            entity.setNomeRotina(rotina.getNomeRotina());
//            entity.setCodigo(rotina.getCodigo());
//            entity.setTipoRotina(tipo);
//
//            entity.setEmbedding(new PGvector(embeddingArray));
//
//            repository.save(entity);
//        }
//    }

    public void salvarRotinas(
            List<CobolRoutine> rotinas,
            String descricaoErro,
            String causa,
            String solucao
    ) {

        for (CobolRoutine rotina : rotinas) {

            String tipo = classifierService.classificar(
                    rotina.getNomeRotina(),
                    rotina.getCodigo()
            );

            // =====================================================
            // CONTEXTO COMPLETO PARA O EMBEDDING
            // =====================================================

//            String contexto = """
//                Programa: %s
//                Rotina: %s
//                Tipo: %s
//
//                Descrição do erro:
//                %s
//
//                Causa:
//                %s
//
//                Solução:
//                %s
//
//                Código COBOL:
//                %s
//                """.formatted(
//                    rotina.getPrograma(),
//                    rotina.getNomeRotina(),
//                    tipo,
//                    descricaoErro,
//                    causa,
//                    solucao,
//                    rotina.getCodigo()
//            );
            String contexto = """
                    Erro: %s
                    
                    Causa: %s
                    
                    Solução: %s
                    
                    Código COBOL:
                    %s
                    """.formatted(
                    descricaoErro,
                    causa,
                    solucao,
                    rotina.getCodigo()
            );

            // =====================================================
            // GERA EMBEDDING
            // =====================================================

            List<Double> embedding =
                    embeddingService.gerarEmbedding(contexto);

            float[] embeddingArray =
                    new float[embedding.size()];

            for (int i = 0; i < embedding.size(); i++) {

                embeddingArray[i] =
                        embedding.get(i).floatValue();
            }

            // =====================================================
            // MONTA ENTITY
            // =====================================================

            CobolRoutineEntity entity =
                    new CobolRoutineEntity();

            entity.setPrograma(
                    rotina.getPrograma()
            );

            entity.setNomeRotina(
                    rotina.getNomeRotina()
            );

            entity.setCodigo(
                    rotina.getCodigo()
            );

            entity.setTipoRotina(
                    tipo
            );

            entity.setDescricaoErro(
                    descricaoErro
            );

            entity.setCausa(
                    causa
            );

            entity.setSolucao(
                    solucao
            );

            entity.setEmbedding(
                    embeddingArray            );

            repository.save(entity);
        }
    }

    private float[] toArray(List<Float> embedding) {
        float[] arr = new float[embedding.size()];

        for (int i = 0; i < embedding.size(); i++) {
            arr[i] = embedding.get(i);
        }

        return arr;
    }
}
