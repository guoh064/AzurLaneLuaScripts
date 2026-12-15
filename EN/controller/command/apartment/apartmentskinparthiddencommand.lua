slot0 = class("ApartmentSkinPartHiddenCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.groupId
	slot4_1 = slot2.skinId
	slot5_1 = slot2.partList
	slot6_1 = getProxy(ApartmentProxy)
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(28038, {
		ship_group = slot3_1,
		skin_id = slot4_1,
		hidden_parts = slot5_1
	}, 28039, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot6_1

			slot1:ModifyApartment(slot3_1, function (slot0)
				slot0:SetHiddenParts(slot4_1, slot5_1)
			end)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
