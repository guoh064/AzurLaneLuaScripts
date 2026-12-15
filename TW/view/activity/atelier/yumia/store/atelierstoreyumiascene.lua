local slot0_0
slot0_0 = class("AtelierStoreYumiaScene", import("view.activity.Atelier.Store.AtelierStoreBaseScene"))

slot0_0.getUIName = function(slot0)
	return "AtelierStoreYumiaUI"
end

slot0_0.InitCustom = function(slot0)
	setText(slot0._tf:Find("Window/Text"), i18n("yumia_atelier_tip13"))
	setText(slot0._tf:Find("Window/textBg/Name"), i18n("yumia_atelier_tip16"))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.activity = slot0_1.contextData.activity

	onButton(slot0_1, slot0_1._tf:Find("Window/textBg/closeBtn"), function ()
		slot0_1:PlayCloseAni()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:PlayCloseAni()
	end, SFX_CANCEL)
	slot0_1:ShowStoreHouseWindow()
end

slot0_0.PlayCloseAni = function(slot0_1)
	local slot1_1
	slot1_1 = GetComponent(slot0_1._tf, typeof(Animation))

	slot1_1:Play("Anim_AtelierStoreYumiaUI_Out")
	pg.UIMgr.GetInstance():LoadingOn(false)

	slot0_1.closeTimer = FrameTimer.New(function ()
		if not slot1_1:IsPlaying("Anim_AtelierStoreYumiaUI_Out") then
			slot0_1:StopCloseTimer()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_1:closeView()
		end
	end, 1, -1)

	slot0_1.closeTimer:Start()
end

slot0_0.StopCloseTimer = function(slot0)
	if slot0.closeTimer then
		slot0.closeTimer:Stop()

		slot0.closeTimer = nil
	end
end

slot0_0.ShowStoreHouseWindow = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.versionIndex
	slot1_1 = slot1_1 or 2

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot2_1 = _.filter(_.values(slot0_1.activity:GetItems()), function (slot0)
		return slot0.count > 0 and slot0:GetVersion() == slot1_1 and slot0:IsShow() ~= 0
	end)

	table.sort(slot2_1, function (slot0, slot1)
		return slot0:GetConfigID() < slot1:GetConfigID()
	end)
	setActive(slot0_1._tf:Find("Window/Empty"), #slot2_1 == 0)
	setActive(slot0_1._tf:Find("Window/ScrollView"), #slot2_1 > 0)

	if #slot2_1 == 0 then
		return
	end

	slot0_1.storehouseRect.onUpdateItem = function(slot0, slot1)
		local slot2, slot3_2
		slot2 = tf(slot1)
		slot3_2 = slot2_1[slot0 + 1]

		slot0_1:UpdateRyzaItem(slot2, slot3_2)
		onButton(slot0_1, slot2, function ()
			slot0_1:ShowItemDetail(slot3_2)
		end, SFX_PANEL)
	end

	slot0_1.storehouseRect:SetTotalCount(#slot2_1)
	slot0_1:AddTimer(#slot2_1)
end

slot0_0.UpdateRyzaItem = function(slot0, slot1, slot2)
	AtelierTools.UpdateYumiaItem(slot1, slot2)
end

slot0_0.ShowItemDetail = function(slot0, slot1)
	slot0:emit(AtelierMaterialDetailMediator.SHOW_DETAIL, slot1)
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = 0
	slot3_1 = slot0_1._tf:Find("Window/ScrollView/Viewport/Content")
	slot0_1.timer = FrameTimer.New(function ()
		if math.min(slot3_1.childCount, 15) <= slot1_1 then
			slot0_1:StopTimer()
			slot0_1:AddTimer2()
		end
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.AddTimer2 = function(slot0_1)
	local slot6, slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1._tf:Find("Window/ScrollView/Viewport/Content")
	slot2_1 = slot1_1.childCount
	slot6 = false

	SetComponentEnabled(slot0_1._tf:Find("Window/ScrollView"), "LScrollRect", slot6)

	for slot6 = 0, slot2_1 - 1 do
		SetComponentEnabled(slot1_1:GetChild(slot6), typeof(Animation), false)

		GetComponent(slot1_1:GetChild(slot6), typeof(CanvasGroup)).alpha = 0
	end

	slot3_1 = 0
	slot0_1.timer = Timer.New(function ()
		local slot0
		if slot2_1 <= slot3_1 then
			slot0_1:StopTimer()
			SetComponentEnabled(slot0_1._tf:Find("Window/ScrollView"), "LScrollRect", true)

			return
		end

		slot0 = GetComponent(slot1_1:GetChild(slot3_1), typeof(Animation))
		slot0.enabled = true

		slot0:Stop()
		slot0:Play("Anim_AtelierStoreYumiaUI_Tpl_In")

		slot3_1 = slot3_1 + 1
	end, 0.08, -1)

	slot0_1.timer:Start()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.willExit = function(slot0)
	slot0:StopTimer()
	slot0_0.super.willExit(slot0)
end

return slot0_0
