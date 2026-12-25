[README.md](https://github.com/user-attachments/files/36842664/README.md)
# Tools-SS
intermediate level tools to facilitate.
# ServiceScan

Script em PowerShell que analisa as DLLs carregadas pelos serviços do Windows (`ServiceDll`) e aponta entradas fora do padrão, como DLLs sem assinatura, em pastas incomuns ou com nome trocado.

O ServiceScan apenas lê informações: não altera o registro, os serviços nem os arquivos.

## Como usar

Abra o PowerShell **como administrador** e execute:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force; (Invoke-RestMethod -Uri "https://raw.githubusercontent.com/unluckysolutions/ServiceScan/main/ServiceScan.ps1").TrimStart([char]0xFEFF) | Invoke-Expression
```

A política de execução muda somente na janela atual do PowerShell. O comando baixa e executa o script direto do GitHub; se preferir, leia o [código](ServiceScan.ps1) antes.

## Requisitos

- Windows 10 ou 11
- Windows PowerShell 5.1 (já incluído no Windows)
- Acesso à internet para baixar o script
- Administrador recomendado, para ler o maior número possível de chaves

## O que é verificado

O script percorre `HKLM:\SYSTEM\CurrentControlSet\Services` e analisa cada serviço que tem `ServiceDll` na subchave `Parameters`.

| Alerta | Significado |
| --- | --- |
| Arquivo não localizado | A DLL registrada não foi encontrada no disco |
| Caminho fora da lista esperada | A DLL não está em `System32`, `SysWOW64` ou `WinSxS` |
| DLL sem assinatura | O arquivo não tem assinatura digital |
| Assinatura inválida ou não confirmada | A assinatura existe, mas não foi validada |
| Não foi possível verificar a assinatura | A consulta da assinatura não retornou resultado |
| Assinatura de outro fornecedor | A assinatura é válida, mas não é da Microsoft |
| Nome da DLL diferente do esperado | O nome não corresponde à referência interna para aquele serviço |
| Extensão inesperada | O arquivo de um serviço sem referência interna não termina em `.dll` |

## Resultado

1. **DLLs de serviços:** lista os alertas com o serviço, o motivo, o caminho do arquivo e a data de modificação.
2. **Registro / últimos 15 minutos:** lista as chaves de serviços alteradas recentemente, quando o Windows PowerShell disponibiliza essas datas. Caso contrário, mostra "Datas das chaves indisponíveis nesta execução".

## Como interpretar

Um alerta indica um item para revisão, **não uma confirmação de malware**. Programas legítimos de terceiros podem gerar alertas, e nomes de DLL podem variar entre versões do Windows.

Da mesma forma, a ausência de alertas não garante que o sistema esteja limpo: o script analisa somente entradas `ServiceDll`, não drivers nem executáveis de serviços.

## Autor

Feito por **Unlucky**.
