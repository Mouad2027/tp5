package util;

import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;

@Configuration
@ComponentScan(basePackages = {"controllers", "metier", "dao"})
@Import({HibernateConfig.class, WebConfig.class})
public class AppConfig {
}
