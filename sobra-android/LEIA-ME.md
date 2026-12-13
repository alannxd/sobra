# Sobra: app Android

## Instalar no celular
1. Passe o arquivo **`Sobra.apk`** para o celular (WhatsApp para você mesmo, Google Drive, cabo USB…).
2. Toque no arquivo. O Android vai pedir para **permitir instalar apps desta fonte**: permita.
3. O Play Protect pode avisar que o app não é conhecido. Isso é normal para apps que não vêm da Play Store: toque em **Instalar assim mesmo**.

O app funciona **sem internet**, e os lançamentos ficam salvos no próprio celular.

## ⚠️ Guarde a pasta `assinatura`
O arquivo `assinatura/sobra.keystore` e a senha em `assinatura/senha.txt` são a "chave" do app.
Para instalar uma **versão nova por cima** sem perder os dados, o APK novo precisa ser assinado com essa mesma chave.
Faça uma cópia em lugar seguro (pendrive, Drive) e **não compartilhe**.

## Gerar uma versão nova
1. Atualize `assets/www/index.html`.
2. No PowerShell, dentro desta pasta, rode o script aumentando a versão:
   ```powershell
   .\build.ps1 -Versao 2 -Nome 1.1
   ```
3. Instale o novo `Sobra.apk` por cima do antigo. Os dados são mantidos.

## O que tem aqui
| Caminho | Para que serve |
|---|---|
| `assets/www/` | O app (HTML, bibliotecas e fontes embutidas) |
| `src/…/MainActivity.java` | Tela Android que abre o app em tela cheia |
| `res/` | Ícones (inclusive o adaptável do Android 8+) |
| `AndroidManifest.xml` | Nome, permissões e versão mínima (Android 7.0+) |
| `build.ps1` | Compila e assina, usando o Android SDK em `%LOCALAPPDATA%\Android\Sdk` |
