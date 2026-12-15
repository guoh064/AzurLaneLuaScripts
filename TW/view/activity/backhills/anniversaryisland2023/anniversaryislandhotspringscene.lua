local slot0_0, slot1_0
slot0_0 = class("AnniversaryIslandHotSpringScene", import("view.activity.BackHills.NewYearFestival.NewYearHotSpringScene"))

slot0_0.getUIName = function(slot0)
	return "AnniversaryIslandHotSpringUI"
end

slot1_0 = 0.85

slot0_0.init = function(slot0_1)
	local slot1, slot5
	slot0_1.scrollRect = slot0_1._tf:Find("ScrollRect")
	slot0_1.scrollContent = slot0_1.scrollRect:GetComponent(typeof(ScrollRect)).content
	slot0_1.slotTFs = _.map(_.range(4, 15), function (slot0)
		return slot0_1.scrollRect:Find("Pool"):GetChild(slot0 - 1)
	end)
	slot1 = table.remove(slot0_1.slotTFs, 12)

	table.insert(slot0_1.slotTFs, 1, table.remove(slot0_1.slotTFs, 11))
	table.insert(slot0_1.slotTFs, 7, slot1)

	slot0_1.slotOriginalPos = _.map(slot0_1.slotTFs, function (slot0)
		return slot0.anchoredPosition
	end)
	slot0_1.slotShipPos = Clone(slot0_1.slotOriginalPos)

	table.Foreach(slot0_1:GetRecordPos(), function (slot0, slot1)
		slot0_1.slotShipPos[slot0] = slot1
	end)

	slot5 = slot0_1.scrollRect
	slot0_1.poolItems = _.map(_.range(slot5:Find("Pool").childCount), function (slot0)
		return slot0_1.scrollRect:Find("Pool"):GetChild(slot0 - 1)
	end)

	Canvas.ForceUpdateCanvases()

	slot0_1.scrollBGs = _.map({
		{
			"1",
			0.5
		},
		{
			"2",
			0.6
		},
		{
			"3",
			slot1_0
		},
		{
			"Pool",
			slot1_0
		},
		{
			"4",
			1
		},
		{
			"5",
			1
		}
	}, function (slot0)
		local slot1
		slot1 = {
			slot0_1.scrollRect:Find(slot0[1]),
			slot0[2]
		}
		slot1[3] = slot1[1].anchoredPosition.x

		slot0_1:UpdateScrollContent(0, unpack(slot1))

		return slot1
	end)
	slot0_1.top = slot0_1._tf:Find("Top")

	pg.ViewUtils.SetSortingOrder(slot0_1._tf, -1001)

	slot0_1.spineRoles = {}
	slot0_1.washMaterial = Material.New(pg.ShaderMgr.GetInstance():GetShader("M02/Unlit_Colored_Semitransparent"))

	slot0_1.washMaterial:SetFloat("_Height", 0.5)
end

slot0_0.SetActivity = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.activity
	slot0_1.activity = slot1_1

	if not slot2 then
		return
	end

	table.Foreach(slot2.data1_list, function (slot0, slot1)
		if slot1 > 0 and (slot1_1.data1_list[slot0] or 0) == 0 then
			slot0_1.slotShipPos[slot0] = Clone(slot0_1.slotOriginalPos[slot0])
		end
	end)
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
	pg.NewStoryMgr.GetInstance():Play(slot0.activity:getConfig("config_client").unlockstory)
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdateSlots()
end

slot0_0.GetRecordPos = function(slot0)
	local slot2, slot3
	slot2 = _.map(string.split(PlayerPrefs.GetString("hotspring_ship_pos_2023", ""), ";"), function (slot0)
		return tonumber(slot0)
	end)
	slot3 = {}

	for slot7 = 1, #slot2, 2 do
		table.insert(slot3, Vector2.New(slot2[slot7], slot2[slot7 + 1]))
	end

	return slot3
end

slot0_0.RecordPos = function(slot0, slot1)
	if not slot1 then
		return
	end

	PlayerPrefs.SetString("hotspring_ship_pos_2023", table.concat(_.reduce(slot1, {}, function (slot0, slot1)
		table.insert(slot0, slot1.x)
		table.insert(slot0, slot1.y)

		return slot0
	end), ";"))
end

return slot0_0
