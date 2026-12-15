local slot0_0
slot0_0 = class("IslandMapDescPage", import(".IslandBaseMapDescPage"))

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.timers = {}
end

slot0_0.OnShow = function(slot0, slot1)
	slot0_0.super.OnShow(slot0, slot1)
	slot0:UpdateProductionList(slot1)
end

slot0_0.UpdateProductionList = function(slot0_1, slot1)
	local slot3_1, slot4_1
	slot3_1 = slot0_1:GetIsland():GetAblityAgency()
	slot4_1 = _.select(pg.island_map_details.get_id_list_by_belong_map[slot1], function (slot0)
		return slot3_1:HasAbility(pg.island_map_details[slot0].ability_id)
	end)

	slot0_1.uiProductionList:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			slot4 = pg.island_map_details[slot4_1[slot1 + 1]]

			GetImageSpriteFromAtlasAsync("island/IslandMapRes", slot4.detail_icon, slot2)
			setText(slot2:Find("Text"), slot4.name)
			slot0_1:AddTimer(slot2, slot4.production_place_id)
		end
	end)
	slot0_1.uiProductionList:align(#slot4_1)
end

slot0_0.AddTimer = function(slot0_1, slot1, slot2_1)
	local slot5, slot6, slot7, slot3_1
	slot3_1 = slot1:Find("full")

	setActive(slot3_1, false)
	slot0_1:RemoveTimer(slot2_1)

	if slot2_1 <= 0 then
		return
	end

	slot5 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot2_1)
	slot6 = slot5 and slot5:GetMinRoleDeleGationTime()
	slot6 = slot6 or -1

	if slot6 < 0 then
		return
	end

	slot7 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot6 <= slot7 then
		setActive(slot3_1, true)
		slot0_1:UpdateAnyFullMark()

		return
	end

	slot0_1.timers[slot2_1] = Timer.New(function ()
		setActive(slot3_1, true)
		slot0_1:UpdateAnyFullMark()
		slot0_1:RemoveTimer(slot2_1)
	end, slot6 - slot7, 1)

	slot0_1.timers[slot2_1]:Start()
end

slot0_0.UpdateAnyFullMark = function(slot0)
	setActive(slot0.fullMark, true)
end

slot0_0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0_0.OnHide = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}
end

return slot0_0
