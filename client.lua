local synced = false

local function requestSync()
	TriggerServerEvent('radio-sync:request')
end

AddEventHandler('playerSpawned', function()
	if not synced then
		requestSync()
	end
end)

RegisterCommand('radiosync', requestSync)

RegisterNetEvent('radio-sync:collect', function(requester)
	TriggerServerEvent('radio-sync:send', requester, GetRadioStationsSyncState())
end)

RegisterNetEvent('radio-sync:apply', function(state)
	synced = SetRadioStationsSyncState(state)
end)
