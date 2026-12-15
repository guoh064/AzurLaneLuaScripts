slot0 = class("IslandMorphFormChangeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot8, slot9, slot4_1, slot5_1, slot6_1, slot11_1
	slot2 = slot1:getBody()
	slot3 = slot2.fromBodyDressId
	slot4_1 = slot2.toBodyDressId
	slot5_1 = slot2.callback

	if not slot3 or not slot4_1 then
		existCall(slot5_1)

		return
	end

	slot6_1 = getProxy(IslandProxy):GetIsland()

	if not slot6_1 then
		existCall(slot5_1)

		return
	end

	slot7 = slot6_1:GetDressUpAgency()

	if not slot7 then
		existCall(slot5_1)

		return
	end

	if not pg.island_dress_template[slot4_1] then
		existCall(slot5_1)

		return
	end

	slot8 = pg.island_dress_template[slot3].cut_out_state
	slot9 = pg.island_dress_template.get_id_list_by_related_dress[slot4_1] or {}

	if slot7:GetBodyHatIsOn(slot4_1) then
		slot11_1 = slot9[1]

		if not slot11_1 then
			slot11_1 = 0
		end
	else
		slot11_1 = 0
	end

	slot6_1:DispatchEvent(IslandDressUpAgency.MORPH_PLAYER_DRESS, slot3, slot4_1, slot11_1, slot8, function ()
		slot0_1:sendNotification(GAME.ISLAND_CHANGE_COMMANDER_DRESS, {
			hideTip = true,
			dress_List = {
				{
					type = IslandShipDressHelperNew.DressType.Body,
					id = slot4_1
				},
				{
					type = IslandShipDressHelperNew.DressType.Hat,
					id = slot11_1
				}
			},
			color_list = {},
			island_id = slot6_1.id,
			callback = slot5_1
		})
	end)
end

return slot0
