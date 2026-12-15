local slot0_0
slot0_0 = class("IslandTechQuickPanel", import("view.base.BaseSubView"))
slot0_0.TOGGLE_STATUS = {
	NORMAL = "normal",
	FINISHED = "finished",
	STUDYING = "studying"
}

slot0_0.getUIName = function(slot0)
	return "IslandTechQuickPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.toggle = slot0._tf:Find("adapt/toggle")
	slot0.panel = slot0._tf:Find("adapt/panel")
	slot1 = slot0.panel:Find("content")
	slot2 = slot1:Find("tpl")

	setText(slot2:Find("lock/content/tip/Text"), i18n("island_tech_lock"))
	setText(slot2:Find("empty/content/Text"), i18n("island_tech_empty"))

	slot0.uiList = UIItemList.New(slot1, slot2)

	setText(slot1:Find("tpl/content/get/Image/Text"), i18n("island_tech_can_get"))
	setText(slot0.toggle:Find("normal/Text"), i18n("island_tech_nodev"))
	setText(slot0.toggle:Find("studying/Text"), i18n("island_tech_dev_starting"))
	setText(slot0.toggle:Find("finished/Text"), i18n("island_tech_dev_finish_1"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot0_1.slotIds = IslandTechnologyAgency.GetSlotIds()
	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)

	slot0_1.timeMgr = pg.TimeMgr.GetInstance()
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("off"), function ()
		triggerToggle(slot0_1.toggle, false)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.toggle, function (slot0)
		if slot0 then
			slot0_1:OverlayPanel(slot0_1._tf, {
				pbList = {
					slot0_1.panel
				}
			})
		else
			slot0_1:UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)
		end
	end, SFX_PANEL)
end

slot0_0.UpdateItem = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot8
	slot4 = slot0.buildingData
	slot5 = slot4
	slot4 = slot4.GetDelegationSlotData(slot5, slot0.slotIds[slot1 + 1])
	slot5 = slot4 and slot4:GetFormulaId()

	setActive(slot2:Find("lock"), not slot4)

	slot8 = slot2

	setActive(slot2.Find(slot8, "empty"), slot4 and not slot5)
	setActive(slot2:Find("content"), slot5)

	if slot5 then
		slot6 = slot2:Find("content")

		setText(slot6:Find("title"), slot0.technologyAgency:GetTechnologyByFormulaId(slot5):getConfig("tech_name"))

		slot8 = slot4:GetSlotRoleData()

		setActive(slot6:Find("icon_bg"), slot8)

		if slot8 then
			GetImageSpriteFromAtlasAsync("squareicon/" .. IslandShip.StaticGetPrefab(slot8.ship_id), "", slot6:Find("icon_bg/mask/icon"))

			slot10 = slot8:GetFinishTime() - slot0.timeMgr:GetServerTime()

			setSlider(slot6:Find("silder"), 0, 1, 1 - slot10 / slot8:GetAllTime())
			setText(slot6:Find("silder/Text"), slot0.timeMgr:DescCDTime(slot10))
		end

		slot9 = slot4:GetSlotRewardData()

		setActive(slot6:Find("get"), slot9)
		setActive(slot6:Find("silder"), not slot9)
	end
end

slot0_0.Flush = function(slot0)
	slot0:StopTimer()

	slot1 = getProxy(IslandProxy):GetIsland()
	slot0.technologyAgency = slot1:GetTechnologyAgency()
	slot0.buildingData = slot1:GetBuildingAgency():GetBuilding(IslandTechnologyAgency.PLACE_ID)

	slot0.uiList:align(#slot0.slotIds)
	slot0:StartTimer()
	slot0:UpdateTime()
end

slot0_0.GetToggleStatus = function(slot0_1)
	if underscore.any(slot0_1.slotIds, function (slot0)
		local slot1, slot2
		slot1 = slot0_1.buildingData
		slot2 = slot1
		slot1 = slot1.GetDelegationSlotData(slot2, slot0)

		return slot1 and slot1:GetSlotRewardData()
	end) then
		return slot0_0.TOGGLE_STATUS.FINISHED
	end

	if underscore.any(slot0_1.slotIds, function (slot0)
		local slot1, slot2
		slot1 = slot0_1.buildingData
		slot2 = slot1
		slot1 = slot1.GetDelegationSlotData(slot2, slot0)

		return slot1 and slot1:GetSlotRoleData()
	end) then
		return slot0_0.TOGGLE_STATUS.STUDYING
	end

	return slot0_0.TOGGLE_STATUS.NORMAL
end

slot0_0.UpdateToggleStatus = function(slot0_1)
	eachChild(slot0_1.toggle, function (slot0)
		setActive(slot0, slot0.name == slot0_1.status)
	end)
end

slot0_0.QuickGetAward = function(slot0_1)
	local slot1, slot2, slot3_1
	slot1 = underscore.detect(slot0_1.slotIds, function (slot0)
		local slot1, slot2
		slot1 = slot0_1.buildingData
		slot2 = slot1
		slot1 = slot1.GetDelegationSlotData(slot2, slot0)

		return slot1 and slot1:GetSlotRewardData()
	end)
	slot2 = slot0_1.buildingData
	slot2 = slot2:GetDelegationSlotData(slot1)
	slot3_1 = slot0_1.technologyAgency
	slot3_1 = slot3_1:GetTechnologyByFormulaId(slot2:GetSlotRewardData().formula_id).id

	slot0_1:emit(IslandMediator.GET_DELEGATION_AWARD, IslandTechnologyAgency.PLACE_ID, slot1, 2, function ()
		existCall(slot0_1.contextData.onGetAwardDone, slot3_1)
	end)
end

slot0_0.UpdateTime = function(slot0_1)
	slot0_1.status = slot0_1:GetToggleStatus()

	slot0_1.uiList:eachActive(function (slot0, slot1)
		local slot3, slot5, slot6
		slot3 = slot0_1.buildingData:GetDelegationSlotData(slot0_1.slotIds[slot0 + 1])

		if slot3 and slot3:GetFormulaId() then
			local slot7_2
			slot5 = slot1:Find("content")
			slot6 = slot3:GetSlotRoleData()

			setActive(slot5:Find("icon_bg"), slot6)

			if slot6 then
				slot7_2 = slot6:GetFinishTime() - slot0_1.timeMgr:GetServerTime()

				setSlider(slot5:Find("silder"), 0, 1, 1 - slot7_2 / slot6:GetAllTime())
				setText(slot5:Find("silder/Text"), slot7_2 > 0 and slot0_1.timeMgr:DescCDTime(slot7_2) or "00:00:00")
			end

			slot7_2 = slot3:GetSlotRewardData()

			setActive(slot5:Find("get"), slot7_2)
			setActive(slot5:Find("silder"), not slot7_2)
			onButton(slot0_1, slot1, function ()
				if not slot7_2 then
					return
				end

				slot0_1:QuickGetAward()
			end, SFX_PANEL)

			return
		end

		removeOnButton(slot1)
	end)
	slot0_1:UpdateToggleStatus()
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OffToggle = function(slot0)
	triggerToggle(slot0.toggle, false)
end

slot0_0.Hide = function(slot0)
	slot0:OffToggle()
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:StopTimer()
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
