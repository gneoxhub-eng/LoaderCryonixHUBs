-- Cryonix Loader
-- Chaveado por GameId (universo) e nao por PlaceId: todos esses jogos tem mais de
-- um place (lobby, dungeon, places de partida) e o universo e o mesmo em todos.

local SCRIPTS = {
	[9910245722] = "https://api.jnkie.com/api/v1/luascripts/public/fba02abdeed4f653e1893580b250544c13ff66f648cbc2bd3baeb1fa21e6f21e/download", -- Iron Soul Dungeon
	[10502841145] = "https://api.jnkie.com/api/v1/luascripts/public/0a33235bb49c06e4d59986fdae025668db5874e0ca22446c1c0090110ed50aeb/download", -- Anime Astral Simulator
	[9073513091] = "https://api.jnkie.com/api/v1/luascripts/public/d8252f249a301724f469b008143e2360c0546bbbb6b6541e0dc628ffd93d95c4/download", -- Anime Apocalypse
	[4658598196] = "https://api.jnkie.com/api/v1/luascripts/public/8869e7b9579520513045d8436b0f4613804ab23ffb4a86fefd69bda539e571c1/download", -- Attack on Titan Revolution
}

local url = SCRIPTS[game.GameId]
if not url then
	return warn(("[Cryonix] nenhum script para este jogo (place %d)"):format(game.PlaceId))
end

-- Esses jogos teleportam entre places; sem isso o hub cai a cada teleporte.
pcall(function()
	queue_on_teleport(("loadstring(game:HttpGet(%q))()"):format(url))
end)

loadstring(game:HttpGet(url))()
