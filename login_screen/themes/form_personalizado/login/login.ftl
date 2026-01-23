<#import "template.ftl" as layout>

<@layout.registrationLayout displayMessage=true displayInfo=true; section>
  <#if section = "header">
    <#-- header vazio -->
  <#elseif section = "form">

    <div class="empresa-logo">
      <img src="${url.resourcesPath}/img/logo-empresa.png" alt="empresa" />
    </div>

    <#-- MENSAGEM GLOBAL (segura) -->
    <#if message?has_content>
      <div class="alert alert-error">
        <span class="kc-feedback-text">${message.summary}</span>
      </div>
    </#if>

    <form id="kc-form-login" onsubmit="login.disabled = true; return true;"
          action="${url.loginAction}" method="post">

      <div class="form-group">
        <label for="username"> ${msg("usernameOrEmail")} </label>

        <input
          tabindex="1"
          id="username"
          name="username"
          type="text"
          value="${(login.username!'')}"
          autocomplete="username"
          autofocus
          <#if messagesPerField.existsError('username')>aria-invalid="true"</#if>
        />

        <#if messagesPerField.existsError('username')>
          <span class="kc-feedback-text" aria-live="polite">
            ${messagesPerField.get('username')}
          </span>
        </#if>
      </div>

      <div class="form-group">
        <label for="password"> ${msg("password")} </label>

        <div class="password-wrap">
          <input
            tabindex="2"
            id="password"
            name="password"
            type="password"
            autocomplete="current-password"
            <#if messagesPerField.existsError('password')>aria-invalid="true"</#if>
          />

          <button type="button" class="toggle-password" aria-label="Mostrar/ocultar senha" aria-pressed="false">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                 stroke-linecap="round" stroke-linejoin="round">
              <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8S1 12 1 12z"></path>
              <circle cx="12" cy="12" r="3"></circle>
            </svg>
          </button>
        </div>

        <#if messagesPerField.existsError('password')>
          <span class="kc-feedback-text" aria-live="polite">
            ${messagesPerField.get('password')}
          </span>
        </#if>
      </div>

      <div class="form-group">
        <input
          tabindex="3"
          id="kc-login"
          name="login"
          type="submit"
          value="${msg("doLogIn")}"
        />
      </div>

      <div class="empresa-links">
        <#if realm.resetPasswordAllowed>
          <a tabindex="4" href="${url.loginResetCredentialsUrl}">Recuperar</a>
          <span>ou</span>
          <a tabindex="5" href="${url.loginResetCredentialsUrl}">Alterar senha</a>
        </#if>
      </div>

    </form>

  </#if>
</@layout.registrationLayout>
