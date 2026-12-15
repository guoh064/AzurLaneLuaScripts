slot0 = class("WorldBossAwardPage", import("....base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldBossAwardUI"
end

slot0.OnLoaded = function(slot0)
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame/list/container1/tpl")
	slot3 = slot0_1._tf
	slot0_1.uilist1 = UIItemList.New(slot3:Find("frame/list/container1"), slot1)
	slot3 = slot0_1._tf
	slot0_1.uilist2 = UIItemList.New(slot3:Find("frame/list/container2"), slot1)

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0.Update = function(slot0, slot1)
	slot0.worldBoss = slot1

	slot0:UpdateAwards()
	slot0:Show()
end

slot0.UpdateAwards = function(slot0_1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1.worldBoss:GetAwards()

	slot3_1 = function(slot0, slot1)
		local slot2, slot3_2
		slot2 = slot2_1[slot0 + 1]
		slot3_2 = {
			count = 0,
			type = slot2[1],
			id = slot2[2]
		}

		updateDrop(slot1:Find("equipment/bg"), slot3_2)
		slot1:Find("mask/name"):GetComponent("ScrollText"):SetText(slot3_2:getConfig("name"))
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot3_2)
		end, SFX_PANEL)
	end

	slot0_1.uilist1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot3_1(slot1, slot2)
		end
	end)
	slot0_1.uilist2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot3_1(slot1 + 4, slot2)
		end
	end)
	slot0_1.uilist1:align(math.min(#slot2_1, 4))
	slot0_1.uilist2:align(math.max(0, #slot2_1 - 4))
end

slot0.OnDestroy = function(slot0)
end

return slot0
