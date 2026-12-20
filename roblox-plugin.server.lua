
local HttpService = game:GetService("HttpService")

local SERVER_URL = "http://localhost:3001"

print("Roblox MCP Plugin iniciado!")

local function testarConexao()
    local sucesso, resposta = pcall(function()
        return HttpService:GetAsync(SERVER_URL)
    end)

    if sucesso then
        print("Conexão MCP funcionando!")
        print(resposta)
    else
        warn("Não foi possível conectar ao MCP:")
        warn(resposta)
    end
end

testarConexao()
