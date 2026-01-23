<#import "template.ftl" as layout>

<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=true; section>
  <#if section = "header">
    <div class="empresa-logo">
      <img src="${url.resourcesPath}/img/logo-empresa.png" alt="empresa" />
    </div>
  <#elseif section = "form">

    <form id="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}" method="post">
      <div class="${properties.kcFormGroupClass!}">
        <label for="username" class="${properties.kcLabelClass!}">${msg("usernameOrEmail")}</label>
        <input tabindex="1" id="username" class="${properties.kcInputClass!}" name="username"
               value="${(login.username!'')}" type="text" autofocus autocomplete="username" />
      </div>

      <div class="${properties.kcFormGroupClass!}">
        <label for="password" class="${properties.kcLabelClass!}">${msg("password")}</label>

        <div class="password-wrap">
          <input tabindex="2" id="password" class="${properties.kcInputClass!}" name="password"
                 type="password" autocomplete="current-password" />

          <button type="button" class="toggle-password" aria-label="Mostrar/ocultar senha" aria-pressed="false">
            <!-- Ícone olho simples (inline SVG) -->
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                 stroke-linecap="round" stroke-linejoin="round">
              <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8S1 12 1 12z"></path>
              <circle cx="12" cy="12" r="3"></circle>
            </svg>
          </button>
        </div>
      </div>

      <div class="${properties.kcFormGroupClass!}">
        <input tabindex="3" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!}"
               name="login" id="kc-login" type="submit" value="${msg("doLogIn")}" />
      </div>

      <div class="empresa-links">
        <#if realm.resetPasswordAllowed>
          <a tabindex="4" href="${url.loginResetCredentialsUrl}">Recuperar</a>
          <span>ou</span>
          <a tabindex="5" href="${url.loginResetCredentialsUrl}">Alterar senha</a>
        </#if>
      </div>

    </form>

  <#elseif section = "info">
    <#-- mantém a seção info padrão se quiser -->
  </#if>
</@layout.registrationLayout>
