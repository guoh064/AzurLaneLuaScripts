local slot0_0
slot0_0 = class("ActivityBossSurugaScene", import(".ActivityBossSceneTemplate"))

slot0_0.getUIName = function(slot0)
	return "ActivityBossUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, "ui/cysx_fk")

	return slot1
end

slot0_0.preload = function(slot0, slot1_1)
	local slot2_1
	slot2_1 = PoolMgr.GetInstance()

	slot2_1:GetPrefab("ui/cysx_fk", "cysx_fk", true, function (slot0)
		slot2_1:ReturnPrefab("ui/cysx_fk", "cysx_fk", slot0)
		slot1_1()
	end)
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
	setText(slot0.rankTF:Find("title/Text"), i18n("word_billboard"))

	slot0.loader = AutoLoader.New()
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_0.super.didEnter(slot0_1)

	slot1 = slot0_1.loader

	slot1:GetPrefab("ui/cysx_fk", "cysx_fk", function (slot0)
		setParent(slot0, slot0_1.left)
		setAnchoredPosition(slot0, Vector2(69, 295))
		slot0.transform:SetAsFirstSibling()
	end)
end

slot0_0.UpdateRank = function(slot0, slot1)
	local slot6
	slot1 = slot1 or {}

	for slot5 = 1, #slot0.rankList do
		slot6 = slot0.rankList[slot5]

		setActive(slot6, slot5 <= #slot1)

		if slot5 <= #slot1 then
			setText(slot6:Find("name/Text"), tostring(slot1[slot5].name))
			setText(slot6:Find("num/Text"), "NO." .. slot5)
		end
	end
end

slot0_0.UpdateDropItems = function(slot0_1)
	local slot1, slot2, slot6
	slot1 = ipairs
	slot2 = slot0_1.contextData.DisplayItems or {}

	for slot4, slot5 in slot1(slot2) do
		local slot7_1
		slot6 = slot0_1.barList[slot4]
		slot6 = slot6:Find("milestone/item")
		slot7_1 = {
			type = slot0_1.contextData.DisplayItems[5 - slot4][1],
			id = slot0_1.contextData.DisplayItems[5 - slot4][2],
			count = slot0_1.contextData.DisplayItems[5 - slot4][3]
		}

		updateDrop(slot6, slot7_1)
		onButton(slot0_1, slot6, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot7_1)
		end, SFX_PANEL)
	end
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
	slot0.loader:Clear()
end

return slot0_0
