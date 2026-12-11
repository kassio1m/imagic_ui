RegisterCommand('uitest', function()
    exports['imagic_ui']:notify({
        type = 'success',
        title = 'Imagic UI',
        description = 'Biblioteca funcionando!',
        duration = 4500
    })

    local accepted = exports['imagic_ui']:alertDialog({
        title = 'Teste',
        description = 'Deseja abrir o formulário?'
    })

    if accepted then
        local result = exports['imagic_ui']:inputDialog('Cadastro', {
            { name = 'name', label = 'Nome', type = 'text', required = true },
            { name = 'age', label = 'Idade', type = 'number' }
        })
        if result then
            exports['imagic_ui']:notify({
                type = 'inform',
                description = ('Olá, %s'):format(result.name)
            })
        end
    end
end)
