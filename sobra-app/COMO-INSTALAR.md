# Sobra: como colocar o app no seu celular

Esta pasta é o app pronto para virar aplicativo. Ela tem:

| Arquivo | Para que serve |
|---|---|
| `index.html` | O app em si |
| `manifest.webmanifest` | Nome, cores e ícone do app |
| `sw.js` | Faz o app abrir sem internet |
| `icons/` | A logo nos tamanhos que o Android pede |

São 3 etapas: colocar a pasta num site gratuito, abrir no celular e, se quiser, gerar o APK.

---

## Etapa 1: colocar o app no ar (GitHub Pages, grátis)

1. Crie uma conta em **github.com**, se ainda não tiver.
2. Clique em **New repository** (o botão verde **+ → New repository**).
   - Nome: `sobra` (ou outro de sua escolha)
   - Marque **Public**
   - Clique em **Create repository**
3. Na página do repositório, clique em **uploading an existing file**.
4. Arraste **todo o conteúdo desta pasta** (`index.html`, `manifest.webmanifest`, `sw.js` e a pasta `icons`) e clique em **Commit changes**.
5. Vá em **Settings → Pages**.
   - Em *Source*, escolha **Deploy from a branch**
   - Em *Branch*, escolha **main** e **/ (root)**, depois clique em **Save**
6. Espere 1 ou 2 minutos e recarregue a página. Vai aparecer o endereço do seu app, por exemplo:
   `https://SEU-USUARIO.github.io/sobra/`

## Etapa 2: instalar no celular (sem APK)

1. Abra o endereço no **Chrome do Android**.
2. Toque nos **⋮** (três pontinhos) e depois em **Instalar app** ou **Adicionar à tela inicial**.
3. Pronto: o ícone da Sobra aparece na tela do celular. O app abre em tela cheia, como um app normal, e funciona sem internet.

> Só isso já resolve para a maioria das pessoas. A etapa 3 serve se você quer mesmo o arquivo `.apk`, por exemplo para mandar para outra pessoa instalar.

## Etapa 3 (opcional): gerar o APK

1. Abra **pwabuilder.com** no computador.
2. Cole o endereço do seu app (o da etapa 1) e clique em **Start**.
3. Clique em **Package for stores → Android → Generate Package**.
4. Baixe o `.zip`. Dentro dele tem o arquivo **`.apk`**.
5. Passe o `.apk` para o celular, abra o arquivo e permita **instalar apps de fontes desconhecidas** quando o Android pedir.

> Guarde o arquivo de assinatura (`signing.keystore`) e a senha que vêm no `.zip`. Você vai precisar deles para lançar uma atualização do mesmo app.

---

## Coisas importantes

- **Seus dados ficam só no celular.** O app instalado não sincroniza com a versão do claude.ai. Os lançamentos ficam guardados no próprio aparelho.
- **Não limpe os dados do app nem do Chrome**, senão os lançamentos somem.
- **Para atualizar o app:** troque o `index.html` no GitHub. O celular baixa a versão nova sozinho na próxima vez que abrir com internet. Se mudar o `sw.js`, troque `sobra-v1` por `sobra-v2` na primeira linha.
