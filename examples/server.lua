-- Exemplo de callback server-side registrado pelo resource consumidor:
CreateThread(function()
    Wait(1000) -- aguarde imagic_ui iniciar
    exports['imagic_ui']:registerServerCallback('example:getStatus', function(source, detail)
        -- Faça aqui suas validações de servidor.
        return { online = true, detail = detail }
    end)
end)
