slot0 = class("IslandChangeDressupCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.ship_id
	slot4_1 = slot2.unload_dress
	slot5_1 = slot2.dress_List
	slot6_1 = slot2.skin_id
	slot7_1 = slot2.color_id
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21617, {
		ship_id = slot3_1,
		dress_List = slot5_1,
		unload_dress = slot4_1,
		skin_id = slot6_1,
		color_id = slot7_1
	}, 21618, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot13, slot14, slot15
		if slot0.result == 0 then
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandWearDress(slot3_1, slot5_1))

			slot1 = getProxy(IslandProxy):GetIsland()
			slot2 = slot1:GetCharacterAgency()
			slot3 = slot2:GetShipById(slot3_1)
			slot4 = nil

			if slot6_1 ~= slot3:GetCurSkinId() then
				slot4 = slot6_1
			end

			slot3:ChangeSkinId(slot6_1)

			slot5 = nil

			if slot7_1 ~= slot2:GetSkinCurrentColor(slot3:GetCurSkinId()) then
				slot5 = slot7_1
			end

			slot2:SetSkinCurrentColor(slot6_1, slot7_1)

			slot6 = {}

			for slot10, slot11 in ipairs(slot4_1) do
				slot2:AddDressItem(slot11, 1)
				slot2:DischargeDressOnShip(slot3_1, slot11)
				table.insert(slot6, slot11)
			end

			slot7 = {}
			slot8 = {}

			for slot12, slot13 in ipairs(slot5_1) do
				slot14 = slot13.ship_id
				slot15 = slot13.dress_id

				if slot14 == 0 then
					slot2:ReduceDressItem(slot15, 1)
				else
					slot2:DischargeDressOnShip(slot14, slot15)

					if not slot8[slot14] then
						slot8[slot14] = {}
					end

					table.insert(slot8[slot14], slot15)
				end

				slot2:ChargeDressOnShip(slot3_1, slot15)
				table.insert(slot7, slot15)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_save1"))

			slot9 = nil

			if slot5 then
				if slot5 ~= 0 then
					slot9 = pg.island_skin_colordiff_template[slot5].model
				elseif slot4 then
					if slot4 ~= 0 then
						slot9 = pg.island_skin_template[slot4].model
					else
						slot9 = slot3:GetModelBySkinAndColorId(0, 0)
					end
				end
			elseif slot4 then
				slot9 = (slot4 == 0 or pg.island_skin_template[slot4].model) and slot3:GetModelBySkinAndColorId(0, 0)
			end

			slot13 = slot3_1
			slot14 = slot9

			slot1:DispatchEvent(IslandCharacterAgency.CHANGE_CHARACTER_DRESS, slot13, slot14, slot6, slot7)

			for slot13, slot14 in pairs(slot8) do
				slot1:DispatchEvent(IslandCharacterAgency.CHANGE_CHARACTER_DRESS, slot13, nil, slot14, {})
			end

			slot0_1:sendNotification(GAME.ISLAND_CHANGE_ROLE_DRESS_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
