local slot0_0
slot0_0 = class("IslandSharedMapDescPage", import("Mod.Island.View.page.map.IslandBaseMapDescPage"))

slot0_0.OnShow = function(slot0, slot1)
	slot0_0.super.OnShow(slot0, slot1)
	slot0:UpdateProductionList(slot1)
end

slot0_0.UpdateProductionList = function(slot0, slot1)
	local slot3_1, slot4_1
	slot3_1 = slot0:GetIsland():GetAblityAgency()
	slot4_1 = _.select(pg.island_map_details.get_id_list_by_belong_map[slot1], function (slot0)
		return slot3_1:HasAbility(pg.island_map_details[slot0].ability_id)
	end)

	slot0.uiProductionList:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			slot4 = pg.island_map_details[slot4_1[slot1 + 1]]

			GetImageSpriteFromAtlasAsync("island/IslandMapRes", slot4.detail_icon, slot2)
			setText(slot2:Find("Text"), slot4.name)
			setActive(slot2:Find("full"), false)
		end
	end)
	slot0.uiProductionList:align(#slot4_1)
end

return slot0_0
