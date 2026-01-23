# Theme de Login do Keycloak – EMPRESA

Este documento descreve **como estruturar, disponibilizar e ativar** o theme customizado de login do Keycloak utilizado pela EMPRESA.

---

## 1) Estrutura de arquivos do theme

A estrutura **deve ser exatamente esta**, respeitando nomes e maiúsculas/minúsculas:

```
themes/
└── EMPRESA/
    └── login/
        ├── theme.properties
        ├── login.ftl
        ├── messages/
        │   └── messages_pt_BR.properties
        └── resources/
            ├── css/
            │   └── styles.css
            ├── js/
            │   └── password-toggle.js
            └── img/
                └── logo-EMPRESA.png
```

### Descrição dos arquivos principais

- **theme.properties**  
  Define o theme e herda o tema base do Keycloak.

- **login.ftl**  
  Template FreeMarker responsável pelo layout da tela de login.

- **messages/messages_pt_BR.properties**  
  Arquivo de internacionalização (ex.: alterar *Username or email* para *Usuário de Rede*).

- **resources/css/styles.css**  
  Estilos visuais (fundo branco, inputs tracejados, botão azul, layout da logo).

- **resources/js/password-toggle.js**  
  Script para exibir/ocultar a senha.

- **resources/img/logo-EMPRESA.png**  
  Logo institucional exibida na tela de login.

---

## 2) Onde disponibilizar a estrutura e como está no Docker Compose

A estrutura `themes/` deve existir **no host** do servidor Docker, por exemplo:

```
/srv/keycloak/themes/
└── EMPRESA/
    └── login/
        ...
```

No `docker-compose.yml`, o theme é montado no container do Keycloak como **volume somente leitura**:

```yaml
volumes:
  - /srv/keycloak/themes:/opt/keycloak/themes:ro
```

### Observações importantes

- Este volume **não apaga dados** do Keycloak.
- Os dados continuam no banco (PostgreSQL).
- Reiniciar o container é seguro.
- Para testes, recomenda-se desabilitar cache de themes:

```yaml
command: >
  start --spi-theme-cache-themes=false --spi-theme-cache-templates=false
```

---

## 3) Repositório oficial do theme

Toda a estrutura do theme está versionada no repositório GitLab da EMPRESA:

🔗 **https://gitlab.EMPRESA.com.br/gitlab-instance-4fc16b67/keycloak**

Fluxo recomendado:
1. Alterar arquivos no repositório
2. Publicar/atualizar no diretório `/srv/keycloak/themes`
3. Reiniciar o container do Keycloak

---

## 4) Como ativar o theme e o idioma no Keycloak

### 4.1 Ativar o theme no Realm

1. Acesse o **Admin Console** do Keycloak
2. Selecione o **Realm desejado**
3. Vá em **Realm Settings → Themes**
4. Configure:
   - **Login theme**: `EMPRESA`
   - **Dark mode**: `Off` (recomendado para fundo branco)
5. Clique em **Save**

---

### 4.2 Ativar idioma (Português – Brasil)

1. Vá em **Realm Settings → Localization**
2. Ative:
   - **Internationalization**: `On`
3. Configure:
   - **Default locale**: `pt-BR`
4. Salve

> O Keycloak irá carregar automaticamente o arquivo:
>
> `messages/messages_pt_BR.properties`

---

## Checklist rápido de validação

- [ ] Volume montado corretamente (`/opt/keycloak/themes`)
- [ ] Theme `EMPRESA` selecionado no Realm
- [ ] Dark mode desativado
- [ ] Locale padrão `pt-BR`
- [ ] Logo carregando (`/auth/resources/.../logo-EMPRESA.png` → HTTP 200)
- [ ] Inputs e botão estilizados conforme padrão EMPRESA

---

## Observação final

O Keycloak é **stateless**:  
Alterações visuais (themes) **não impactam usuários, clients ou dados**, desde que o banco de dados não seja removido.

---

**EMPRESA – Fundação Chesf de Assistência e Seguridade Social**
