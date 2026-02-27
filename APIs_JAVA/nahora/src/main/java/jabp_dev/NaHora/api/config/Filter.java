package jabpdev.nahora.api.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.stereotype.Component;

@Getter
@Setter
@Component
public class Filter {
    public String auth = "/auth/**";
    public String menu = "/menu/**";
}
