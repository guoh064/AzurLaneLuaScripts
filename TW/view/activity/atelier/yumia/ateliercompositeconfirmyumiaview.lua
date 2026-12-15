local slot0_0
slot0_0 = class("AtelierCompositeConfirmYumiaView", import("view.activity.Atelier.base.AtelierCompositeConfirmView"))

slot0_0.InitCustom = function(slot0)
	setText(slot0._tf:Find("Window/titleBg/Name"), i18n("yumia_atelier_tip14"))
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot0_0.super.didEnter(slot0_1)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Window/titleBg/closeBtn"), function ()
		slot0_1:HideCompositeConfirmWindow()
	end, SFX_CANCEL)
end

slot0_0.HideCompositeConfirmWindow = function(slot0_1)
	local slot1_1
	if not isActive(slot0_1._go) then
		return
	end

	slot1_1 = GetComponent(slot0_1._tf, typeof(Animation))

	slot1_1:Play("Anim_AtelierCompositeYumiaUI_ConfirmWindow_Out")
	pg.UIMgr.GetInstance():LoadingOn(false)

	slot0_1.closeTimer = FrameTimer.New(function ()
		if not slot1_1:IsPlaying("Anim_AtelierCompositeYumiaUI_ConfirmWindow_Out") then
			slot0_1:StopCloseTimer()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_0.super.HideCompositeConfirmWindow(slot0_1)
		end
	end, 1, -1)

	slot0_1.closeTimer:Start()

	return true
end

slot0_0.StopCloseTimer = function(slot0)
	if slot0.closeTimer then
		slot0.closeTimer:Stop()

		slot0.closeTimer = nil
	end
end

slot0_0.ShowCompositeConfirmWindow = function(slot0_1, slot1)
	local slot6, slot7, slot8, slot9, slot12, slot13, slot3_1, slot4_1, slot5_1, slot11_1, slot14_1, slot16_1, slot15_1
	GetComponent(slot0_1._tf, typeof(Animation)):Play("Anim_AtelierCompositeYumiaUI_ConfirmWindow_In")
	setActive(slot0_1._go, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot3_1 = 1
	slot4_1 = {}
	slot5_1 = {}

	_.each(slot1, function (slot0)
		local slot1
		slot1 = slot0.Instance:GetConfigID()

		table.insert(slot4_1, {
			key = slot0.Data:GetConfigID(),
			value = slot1
		})

		slot5_1[slot1] = (slot5_1[slot1] or 0) + 1
	end)
	onButton(slot0_1, slot0_1._tf:Find("Window/Confirm"), function ()
		slot0_1._parentClass:emit(GAME.COMPOSITE_ATELIER_RECIPE, slot4_1, slot3_1)
		slot0_1._parentClass:PlaySoundEffect(slot0_1._parentClass.soundStr.compositeConfirm)
	end, SFX_PANEL)

	slot6 = slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]
	slot7 = slot6:GetMaxLimit() ~= 1
	slot8 = slot6:GetMaxLimit() > 0 and slot6:GetMaxLimit() - slot6:GetUsedCount()
	slot8 = slot8 or 10000
	slot9 = slot0_1.activity:GetItems()

	for slot13, slot14_1 in pairs(slot5_1) do
		slot8 = math.min(slot8, math.floor((slot9[slot13] and slot9[slot13].count or 0) / slot14_1))
	end

	slot11_1 = {
		1,
		slot7 and slot8 or 1
	}
	slot12 = Drop.New({
		type = slot6:GetProduction()[1],
		id = slot6:GetProduction()[2]
	})
	slot13 = slot0_1._tf:Find("Window/Icon")
	slot14_1 = slot0_1._tf:Find("Window/AtelierCommonYumiaItem")

	if slot12.type ~= DROP_TYPE_RYZA_DROP then
		slot0_1._parentClass:UpdateRyzaDrop(slot13, slot12)
		setActive(slot13, true)
		setActive(slot14_1, false)
	else
		slot16_1 = AtelierMaterial.New({
			configId = slot6:GetProduction()[2]
		})
		slot16_1.count = 1

		slot0_1._parentClass:UpdateRyzaItem(slot14_1, slot16_1)
		setActive(slot13, false)
		setActive(slot14_1, true)
	end

	slot15_1 = slot0_1._tf:Find("Window/Counters")
	slot16_1 = slot12:getConfig("name")

	setActive(slot15_1, slot7)

	if slot7 then
		local slot17_1
		slot17_1 = function()
			setText(slot15_1:Find("Number"), slot3_1)
			setText(slot0_1._tf:Find("Window/Text"), i18n("yumia_atelier_tip20", slot16_1, slot3_1))
			setText(slot14_1:Find("cntText"), slot3_1)
		end

		slot17_1()
		onButton(slot0_1, slot15_1:Find("Plus"), function ()
			slot3_1 = slot3_1 + 1
			slot3_1 = math.clamp(slot3_1, slot11_1[1], slot11_1[2])

			if slot3_1 == slot3_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("yumia_atelier_tip21"))

				return
			end

			slot17_1()
		end)
		onButton(slot0_1, slot15_1:Find("Minus"), function ()
			slot3_1 = slot3_1 - 1
			slot3_1 = math.clamp(slot3_1, slot11_1[1], slot11_1[2])

			slot17_1()
		end)
		onButton(slot0_1, slot15_1:Find("Plus10"), function ()
			slot3_1 = slot3_1 + 10
			slot3_1 = math.clamp(slot3_1, slot11_1[1], slot11_1[2])

			if slot3_1 == slot3_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("yumia_atelier_tip21"))

				return
			end

			slot17_1()
		end)
		onButton(slot0_1, slot15_1:Find("Minus10"), function ()
			slot3_1 = slot3_1 - 10
			slot3_1 = math.clamp(slot3_1, slot11_1[1], slot11_1[2])

			slot17_1()
		end)

		return
	end

	setText(slot0_1._tf:Find("Window/Text"), i18n("yumia_atelier_tip19", slot16_1, slot3_1))
end

return slot0_0
