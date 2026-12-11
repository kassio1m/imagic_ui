# imagic_ui

Biblioteca de interface independente para FiveM, escrita em Lua 5.4 com arquitetura OOP e NUI (HTML/CSS/JavaScript). Não depende de vRP, QBCore, ESX ou ox_lib.

## Instalação

1. Copie `imagic_ui` para a pasta `resources`.
2. Adicione `ensure imagic_ui` ao `server.cfg` antes dos resources que a utilizam.
3. Reinicie o servidor.
4. No jogo, execute `/imagicuitest` para testar uma notificação.

## Exemplos

### Notificação
```lua
exports['imagic_ui']:notify({
  type = 'success', title = 'Garagem',
  description = 'Veículo guardado!', duration = 5000
})
```
Tipos: `success`, `error`, `warning`, `inform`.
Posições: `top-right`, `top-left`, `bottom-right`, `bottom-left`.

### Progress
```lua
local success = exports['imagic_ui']:progressCircle({
  duration = 5000, label = 'Consertando veículo',
  canCancel = true, position = 'bottom'
})
if success then print('Concluído') end
```
Também existe `progressBar`. O retorno é `true` quando termina e `false` quando cancelado/expirado.

### Confirmação
```lua
local confirmed = exports['imagic_ui']:alertDialog({
  title = 'Confirmação',
  description = 'Deseja guardar o veículo?'
})
```

### Input
```lua
local values = exports['imagic_ui']:inputDialog('Identificação', {
  { name = 'firstname', label = 'Nome', type = 'text', required = true },
  { name = 'age', label = 'Idade', type = 'number' }
})
if values then print(values.firstname, values.age) end
```
Tipos de campo suportados nesta versão: `text`, `number`, `password`, `select`.
Para select, informe `options = {{value='a', label='Opção A'}}`.

### Context / Menu
```lua
exports['imagic_ui']:registerContext({
  id = 'garage',
  title = 'Garagem',
  options = {
    { title = 'Retirar veículo', description = 'Ver seus veículos',
      event = 'garage:client:open' }
  }
})
exports['imagic_ui']:showContext('garage')
```
Use eventos locais (`event`), eventos de servidor (`serverEvent`) ou callbacks Lua locais (`onSelect = function() ... end`). Nunca confie em argumentos enviados pela NUI para operações sensíveis: valide tudo no servidor.

### Radial
```lua
exports['imagic_ui']:registerRadial({
  id = 'main',
  title = 'Ações',
  options = {
    { title = 'Documentos', event = 'myresource:documents' },
    { title = 'Fechar', event = 'myresource:close' }
  }
})
exports['imagic_ui']:showRadial('main')
```

### TextUI
```lua
exports['imagic_ui']:showTextUI('Abrir garagem', { key = 'E' })
exports['imagic_ui']:hideTextUI()
```

### SkillCheck e Dialog
```lua
local passed = exports['imagic_ui']:skillCheck({'easy'}, {'w','a','s','d'})
local accepted = exports['imagic_ui']:openDialog({ title = 'Continuar?' })
```

## API pública

| Export | Descrição |
|---|---|
| `notify(data)` | Notificação |
| `progressCircle(data)` | Progresso circular (API; visual atual linear) |
| `progressBar(data)` | Progresso linear |
| `cancelProgress()` | Solicita cancelamento |
| `alertDialog(data)` | Confirmação |
| `inputDialog(title, fields)` | Formulário |
| `registerContext(data)` | Registra menu |
| `showContext(id)` | Exibe menu |
| `hideContext()` | Fecha menu |
| `registerMenu(data)` / `showMenu(id)` | Menu de navegação (base inicial) |
| `registerRadial(data)` / `showRadial(id)` | Menu radial |
| `showTextUI(text, options)` / `hideTextUI()` | Texto de interação |
| `skillCheck(difficulty, keys)` | Teste de habilidade (implementação inicial) |
| `openDialog(data)` | Diálogo simples |

## OOP e extensão

Cada módulo possui uma classe Lua (`Notify`, `Progress`, `Alert`, `Input`, `Context`, `Menu`, `Radial`, `TextUI`, `SkillCheck`, `Dialog`) instanciada pelo `client/init.lua`. O núcleo `ImagicUI` centraliza envio NUI e requests com promise.

## Limitações conhecidas da versão 1.0.0

- `progressCircle` compartilha o componente de progresso linear inicial; o contrato da API está preparado para evolução visual.
- `skillCheck` e `openDialog` usam confirmação nativa do navegador como fallback funcional; devem receber componentes visuais dedicados numa próxima iteração.
- O `onSelect` não serializável não é transferido para NUI. Prefira `event` ou `serverEvent` e registre handlers Lua no resource consumidor.
- `registerMenu` utiliza o renderizador de contexto nesta primeira versão.
- Callbacks servidor são registrados com `exports['imagic_ui']:registerServerCallback(name, fn)`. Valide permissões, distância, inventário e dinheiro no servidor.
- Não foi possível executar testes dentro de um FXServer nesta geração. Teste em servidor de desenvolvimento antes de produção.

## Segurança

NUI é controlada pelo cliente e nunca é uma fonte confiável para autorizar dinheiro, itens, permissões, veículos ou ações administrativas. Todo evento de servidor deve validar o jogador e os parâmetros novamente.

### Callback de servidor
No resource consumidor, registre no servidor:
```lua
exports['imagic_ui']:registerServerCallback('minharesource:buscar', function(source, argumento)
  -- valide source e argumento aqui
  return { ok = true }
end)
```
Chame no client:
```lua
local result = exports['imagic_ui']:serverCallback('minharesource:buscar', 'teste')
```
