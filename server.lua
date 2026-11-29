local pending = {}

RegisterNetEvent('radio-sync:request', function()
	local requester = source

	for _, player in ipairs(GetPlayers()) do
		player = tonumber(player)

		if player ~= requester then
			pending[requester] = player
			TriggerClientEvent('radio-sync:collect', player, requester)
			return
		end
	end
end)

RegisterNetEvent('radio-sync:send', function(requester, state)
	if pending[requester] ~= source then
		return
	end

	print(('radio-sync:send: %s -> %s'):format(source, requester))

	pending[requester] = nil
	TriggerClientEvent('radio-sync:apply', requester, state)
end)

AddEventHandler('playerDropped', function()
	pending[source] = nil
end)
