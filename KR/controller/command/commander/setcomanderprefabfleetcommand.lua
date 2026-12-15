slot0 = class("SetComanderPrefabFleetCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.commanders
	slot5_1 = getProxy(CommanderProxy)
	slot6 = {}

	for slot10, slot11 in pairs(slot4_1) do
		table.insert(slot6, {
			id = slot11.id,
			pos = slot10
		})
	end

	if #slot6 == 0 or _.all(slot6, function (slot0)
		return slot0.id == 0
	end) then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(25022, {
		id = slot3_1,
		commandersid = slot6
	}, 25023, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot5_1:getPrefabFleetById(slot3_1)

			slot1:updateCommanders(slot4_1)
			slot5_1:updatePrefabFleet(slot1)
			slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result])
		end
	end)
end

return slot0
