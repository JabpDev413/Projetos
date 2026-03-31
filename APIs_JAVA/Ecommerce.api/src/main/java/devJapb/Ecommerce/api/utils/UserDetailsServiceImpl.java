package devJapb.Ecommerce.api.utils;


import devJapb.Ecommerce.api.entity.Usuario;
import devJapb.Ecommerce.api.repository.UsuarioRepository;

import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.Optional;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    private final UsuarioRepository userRepository;

    public UserDetailsServiceImpl(UsuarioRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        // 1. Busca o usuário no banco pelo email
        Optional<Usuario> usuarioOptional = Optional.ofNullable(userRepository.findByEmail(email)
                .orElseThrow(() -> new UsernameNotFoundException("Usuário não encontrado com o email: " + email)));


        // 2. Converte a Role do seu banco para o formato do Spring Security (ROLE_...)
        // Importante: No seu banco a role pode ser 'seller', aqui vira 'ROLE_SELLER'
        SimpleGrantedAuthority authority = new SimpleGrantedAuthority("ROLE_" + usuarioOptional.get().getRole().name().toUpperCase());

        // 3. Retorna o objeto User do Spring Security com as credenciais e permissões
        return new org.springframework.security.core.userdetails.User(
                usuarioOptional.get().getEmail(),
                usuarioOptional.get().getPassword(),
                Collections.singletonList(authority)
        );
    }
}
