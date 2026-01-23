## Configuração do Keycloak versão mais atual com form de login personalizado

### 1. Local do formulário personalizado

- /srv/keycloak/themes
  
### 2. Exemplo do form com logo marca da empresa

- https://github.com/marcellopedrosa/keycloak/tree/main/login_screen/themes/form_personalizado/login

### 3. docker-compose.yml

```
version: '3.8'

volumes:
  postgres_data:
    driver: local

services:
  postgres_keycloak:
    image: postgres:16
    container_name: postgres_keycloak
    hostname: postgres_keycloak
    networks: [default]
    environment:
      POSTGRES_USER: user_keycloak
      POSTGRES_PASSWORD: pass_keycloak!
      POSTGRES_DB: keycloak_db
      TZ: America/Recife
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "54321:5432"
    restart: unless-stopped
    healthcheck:
      # use o MESMO usuário do banco
      test: ["CMD-SHELL", "pg_isready -U user_keycloak -d keycloak_db"]
      interval: 10s
      timeout: 5s
      retries: 5

  keycloak:
    image: quay.io/keycloak/keycloak:26.5.0
    container_name: keycloak
    depends_on:
      postgres_keycloak:
        condition: service_healthy
    ports:
      - "11111:8080"
    networks: [default]
    environment:
      TZ: America/Recife

      # Banco
      KC_DB: postgres
      KC_DB_USERNAME: user_keycloak
      KC_DB_PASSWORD: pass_keycloak!
      KC_DB_URL: jdbc:postgresql://postgres_keycloak:5432/keycloak_db

      # Admin inicial
      KEYCLOAK_ADMIN: admin
      KEYCLOAK_ADMIN_PASSWORD: admin!

      # Hostname / proxy
      KC_PROXY: "edge"
      KC_PROXY_HEADERS: "xforwarded"
      KC_HOSTNAME: "auth-hml.empresa.com.br"
      KC_HOSTNAME_STRICT: "true"
      KC_HOSTNAME_STRICT_HTTPS: "true"
      KC_HOSTNAME_URL: "https://auth-hml.empresa.com.br"
      KC_HOSTNAME_PORT: "443"
      KC_HTTP_RELATIVE_PATH: "/auth"

      # HTTP interno
      KC_HTTP_ENABLED: "true"
      KC_HTTP_PORT: "8080"

      KC_LOG_LEVEL: info
    command: >
      start
    restart: unless-stopped
    volumes:
      - /srv/keycloak/themes:/opt/keycloak/themes:ro
    healthcheck:
      test: ["CMD", "bash", "-c", "curl -fsS http://localhost:8080/auth/ || exit 1"]
      interval: 10s
      timeout: 5s
      retries: 10

networks:
  default:
    name: csc
```
