slot0 = class("EquipCodeRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.shipGroupId
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(17601, {
		shipgroup = slot3_1
	}, 17602, function (slot0)
		local slot1, slot2, slot3, slot14
		if slot0.result == 0 then
			slot1 = getProxy(CollectionProxy)
			slot2 = slot1:getShipGroup(slot3_1)
			slot3 = {}

			for slot7, slot8 in ipairs({
				slot0.infos,
				slot0.recent_infos
			}) do
				for slot12, slot13 in ipairs(slot8) do
					slot14 = EquipCode.New(setmetatable({
						new = slot7 - 1,
						shipGroupId = slot3_1
					}, {
						__index = slot13
					}))

					if slot14:IsValid() then
						table.insert(slot3, slot14)
					end
				end
			end

			slot2:setEquipCodes(slot3)
			slot1:updateShipGroup(slot2)
			existCall(slot2_1.callback)
			pg.m02:sendNotification(GAME.EQUIP_CODE_REQUEST_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips("Request equip code data failed:" .. slot0.result)
		end
	end)
end

return slot0
