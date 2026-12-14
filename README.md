<div align="center">

<img src="sobra-app/icons/icon-192.png" width="96" alt="Ícone do Sobra">

# Sobra

**Saiba quanto sobra do seu salário no fim do mês.**

App de controle de gastos mensais, simples e bonito, feito para quem recebe salário,
paga fatura de cartão e às vezes empresta dinheiro para alguém.

[**⬇️ Baixar o APK para Android**](../../releases/latest) · [**🌐 Abrir no navegador**](https://alannxd.github.io/sobra/) · Código aberto (MIT) · Funciona sem internet

<img src="docs/inicio.jpg" width="260" alt="Tela inicial do Sobra"> &nbsp; <img src="docs/graficos.jpg" width="260" alt="Tela de gráficos do Sobra">

</div>

## O que ele faz

- **Sobra do mês:** entradas menos faturas e contas, com um anel mostrando quanto da renda já está comprometido e quanto já foi pago.
- **Salário líquido calculado:** informe o salário bruto (CLT) e o app calcula INSS, Imposto de Renda (tabelas de 2026, com a isenção até R$ 5 mil), vale-transporte e outros descontos, e divide em adiantamento do dia 20 e restante do dia 5. Também dá para digitar direto o valor que cai na conta.
- **Salário dividido:** recebe dia 20 e dia 5 do mês seguinte? Marque “Cai no mês seguinte” e o dinheiro do dia 5 paga as contas do mês anterior.
- **Fatura conta no mês do gasto:** gastou em dezembro e a fatura vence em janeiro? Lance em dezembro com “Vence no mês seguinte”: ela entra na conta de dezembro e aparece nos vencimentos de janeiro.
- **Faturas de cartão, contas fixas e parcelas:** contas que se repetem aparecem sozinhas todo mês; compras parceladas mostram 3/10, 4/10…
- **Dinheiro a receber:** registre para quem você emprestou. Quando a pessoa paga, o valor vira saldo no mês em que voltou para você; atrasados aparecem no mês atual até serem pagos. Opcional: descontar da sobra o valor emprestado.
- **Próximos vencimentos:** o que vence nos próximos 7 dias, com destaque para o que já venceu.
- **Gráficos:** entradas × saídas dos últimos 6 meses, sobra mês a mês, para onde foi o dinheiro, parcelas que ainda vêm pela frente, faturas por cartão e quem te deve. Todos têm “Ver em tabela”.
- **Categorias:** crie as suas, com cor, ícone e limite por mês (o app avisa quando passar).
- **Temas:** automático, claro ou escuro, e 5 cores de destaque.
- **Privacidade:** “Esconder valores” borra os números (ou segure o valor da sobra).
- **Seus dados são seus:** tudo fica salvo no próprio celular. Dá para copiar um backup em texto e restaurar depois.
- Atalhos: trazer as contas do mês passado e copiar um resumo do mês pronto para o WhatsApp.

## Instalar no Android

1. Baixe o **`Sobra-1.0.apk`** na página de [Releases](../../releases/latest).
2. Toque no arquivo. O Android vai pedir para **permitir instalar apps desta fonte**: permita.
3. O Play Protect pode avisar que o app não é conhecido. É normal para apps fora da Play Store: toque em **Instalar assim mesmo**.

Requer Android 7.0 ou mais novo. O app não pede acesso à internet para funcionar e não envia seus dados para lugar nenhum.

## Usar no navegador (iPhone, PC ou Android)

Abra **https://alannxd.github.io/sobra/**. Dá para instalar como app:

- **iPhone (Safari):** botão Compartilhar → **Adicionar à Tela de Início**.
- **Android (Chrome):** menu ⋮ → **Instalar app**.
- **PC (Chrome ou Edge):** ícone de instalar na barra de endereço.

Depois de aberto uma vez, funciona sem internet. Os dados ficam só naquele navegador.

## Como o projeto é organizado

| Caminho | O que é |
|---|---|
| `index.html` | O app inteiro (HTML, CSS e JavaScript num arquivo só). É aqui que se edita. |
| `sobra-android/` | Projeto Android: uma tela que abre o app em tela cheia, com bibliotecas e fontes embutidas. |
| `sobra-app/` | Versão instalável pelo navegador (PWA), com manifest e service worker. |
| `ferramentas/sincronizar.ps1` | Copia o `index.html` para as pastas do Android e do PWA. |
| `docs/` | Imagens deste README. |

## Compilar o APK você mesmo

Precisa do Windows com PowerShell, JDK 17+ e do Android SDK (platform `android-36` e build-tools `36.1.0`) em `%LOCALAPPDATA%\Android\Sdk`. Não usa Gradle.

```powershell
powershell -ExecutionPolicy Bypass -File .\ferramentas\sincronizar.ps1
cd sobra-android
powershell -ExecutionPolicy Bypass -File .\build.ps1 -Versao 1 -Nome 1.0
```

Na primeira vez o script cria uma chave de assinatura em `sobra-android/assinatura/` (ela fica fora do Git). Guarde essa pasta: atualizações precisam ser assinadas com a mesma chave.

## Contribuir

Ideias, correções e traduções são bem-vindas: abra uma *issue* ou mande um *pull request*.

## Licença

Código sob a [licença MIT](LICENSE). Bibliotecas e fontes de terceiros mantêm as próprias licenças: veja [TERCEIROS.md](TERCEIROS.md).
