slot0 = class("WSAtlasRight", import("...BaseEntity"))
slot0.Fields = {
	isDisplay = "boolean",
	btnSwitch = "userdata",
	rtNameBg = "userdata",
	rtDisplayIcon = "userdata",
	delegateTimer = "table",
	btnDeleConfirm = "userdata",
	btnSettings = "userdata",
	rtMapInfo = "userdata",
	wsWorldInfo = "table",
	rtDelegatePanel = "userdata",
	world = "table",
	transform = "userdata",
	rtDisplayPanel = "userdata",
	btnDeleCancel = "userdata",
	rtBg = "userdata",
	btnDelegate = "userdata",
	rtWorldInfo = "userdata"
}

slot0.Setup = function(slot0)
	pg.DelegateInfo.New(slot0)
	slot0:Init()
end

slot0.Dispose = function(slot0)
	if slot0.delegateTimer then
		slot0.delegateTimer:Stop()

		slot0.delegateTimer = nil
	end

	slot0.wsWorldInfo:Dispose()
	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
end

slot0.Init = function(slot0_1)
	local slot1
	slot1 = slot0_1.transform
	slot0_1.rtBg = slot1:Find("bg")
	slot0_1.rtNameBg = slot1:Find("name_bg")
	slot0_1.rtDisplayIcon = slot1:Find("line/display_icon")
	slot0_1.rtDisplayPanel = slot1:Find("line/display_panel")
	slot0_1.rtWorldInfo = slot0_1.rtDisplayPanel:Find("world_info")
	slot0_1.btnSettings = slot0_1.rtDisplayPanel:Find("btns/settings_btn")
	slot0_1.btnSwitch = slot0_1.rtDisplayPanel:Find("btns/switch_btn")
	slot0_1.btnDelegate = slot0_1.rtDisplayPanel:Find("btns/delegate_btn")
	slot0_1.rtDelegatePanel = slot1:Find("delegate_panel")
	slot0_1.btnDeleCancel = slot0_1.rtDelegatePanel:Find("doing/cancel_btn")
	slot0_1.btnDeleConfirm = slot0_1.rtDelegatePanel:Find("finish/confirm_btn")

	setText(slot0_1.rtWorldInfo:Find("power/bg/Word"), i18n("world_total_power"))
	setText(slot0_1.rtWorldInfo:Find("explore/mileage/Text"), i18n("world_mileage"))
	setText(slot0_1.rtWorldInfo:Find("explore/pressing/Text"), i18n("world_pressing"))
	setText(slot0_1.rtDelegatePanel:Find("doing/Slider/name"), i18n("world_auto_plan_progress"))

	slot0_1.wsWorldInfo = WSWorldInfo.New()
	slot0_1.wsWorldInfo.transform = slot0_1.rtWorldInfo

	slot0_1.wsWorldInfo:Setup()
	setActive(slot0_1.rtWorldInfo, nowWorld():IsSystemOpen(WorldConst.SystemWorldInfo))
	setText(slot0_1.rtDisplayIcon:Find("name"), i18n("world_map_title_tips"))
	onButton(slot0_1, slot0_1.rtDisplayIcon, function ()
		slot0_1.isDisplay = not slot0_1.isDisplay

		slot0_1:Collapse()
	end, SFX_PANEL)

	slot0_1.isDisplay = true

	slot0_1:Collapse()
	slot0_1:UpdateDelegate()
end

slot0.Collapse = function(slot0)
	slot0.rtDisplayIcon:Find("icon").localScale = slot0.isDisplay and Vector3.one or Vector3(-1, 1, 1)

	setActive(slot0.rtDisplayPanel, slot0.isDisplay)
	setActive(slot0.rtBg, slot0.isDisplay)
	setActive(slot0.rtNameBg, not slot0.isDisplay)
end

slot0.SetOverSize = function(slot0, slot1)
	slot0.rtBg.offsetMax = Vector2(-slot1, slot0.rtBg.offsetMax.y)
	slot0.rtNameBg.offsetMax = Vector2(-slot1, slot0.rtNameBg.offsetMax.y)
end

slot0.UpdateDelegate = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1, slot5_1, slot6_1
	slot1 = getProxy(ChapterAutoProxy)
	slot2 = slot1:HasTypeCommission(ChapterAutoProxy.TYPE.WORLD)

	setActive(slot0_1.rtDelegatePanel, slot2)

	if not slot2 then
		if slot0_1.delegateTimer then
			slot0_1.delegateTimer:Stop()

			slot0_1.delegateTimer = nil
		end

		return
	end

	slot3_1 = slot1:GetCommissionList()
	slot4_1 = slot3_1[1]:GetStartTime()
	slot5_1 = pg.TimeMgr.GetInstance():GetServerTime()
	slot6_1 = slot3_1[#slot3_1]:GetFinishTime()

	setActive(slot0_1.rtDelegatePanel:Find("doing"), slot5_1 < slot6_1)
	setActive(slot0_1.rtDelegatePanel:Find("finish"), slot6_1 <= slot5_1)

	if slot5_1 < slot6_1 then
		if slot0_1.delegateTimer then
			slot0_1.delegateTimer:Stop()
		end

		slot0_1.delegateTimer = Timer.New(function ()
			local slot0, slot2
			slot0 = 0
			slot5_1 = pg.TimeMgr.GetInstance():GetServerTime()

			for slot4, slot5 in ipairs(slot3_1) do
				if slot5_1 < slot5:GetFinishTime() then
					break
				else
					slot0 = slot0 + 1
				end
			end

			if slot0 < #slot3_1 then
				slot2 = slot6_1 - slot5_1

				setText(slot0_1.rtDelegatePanel:Find("doing/time"), string.format("%02d:%02d:%02d", calcFloor(slot2 / 3600), calcFloor(slot2 % 3600 / 60), slot2 % 60))
				setText(slot0_1.rtDelegatePanel:Find("doing/Slider/Text"), string.format("%d/%d", slot0, #slot3_1))
				setText(slot0_1.rtDelegatePanel:Find("doing/name/Text"), pg.world_chapter_random[slot3_1[slot0 + 1].id].name)
				setSlider(slot0_1.rtDelegatePanel:Find("doing/Slider"), 0, slot6_1 - slot4_1, slot5_1 - slot4_1)
			else
				setActive(slot0_1.rtDelegatePanel:Find("doing"), false)
				setActive(slot0_1.rtDelegatePanel:Find("finish"), true)
			end
		end, 1, slot6_1 - slot5_1 + 1)

		slot0_1.delegateTimer.func()
		slot0_1.delegateTimer:Start()
	end
end

return slot0
