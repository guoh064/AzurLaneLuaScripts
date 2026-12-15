slot0 = class("MetaCharacterTacticsInfoRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4
	slot3 = slot1:getBody().idList
	slot4 = ""

	for slot8, slot9 in ipairs(slot3) do
		slot4 = slot4 .. slot9 .. ", "
	end

	print("63317 request tactics exp detail info:", slot4)

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(63317, {
		ship_id_list = slot3
	}, 63318, function (slot0)
		local slot2
		print("63318 requset success")

		slot1 = getProxy(MetaCharacterProxy)
		slot2 = slot0.info_list

		if slot2 then
			for slot6, slot7 in ipairs(slot2) do
				slot1:setMetaTacticsInfo(slot7)
			end
		else
			errorMsg("63318 error, data.info_list is null!")
		end
	end)
end

return slot0
