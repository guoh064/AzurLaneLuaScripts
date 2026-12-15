local slot0, slot1_0, slot2_0
slot0 = class("AtelierCompositeConfirmView", import("view.base.BasePanel"))

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject
	slot0._tf = slot1
	slot0._parentClass = slot2

	slot0:attach(slot2)
	setActive(slot0._go, false)
	slot0:Init()
end

slot0.Init = function(slot0)
	slot0:InitCustom()
end

slot0.InitCustom = function(slot0)
end

slot0.SetContextData = function(slot0, slot1)
	slot0.contextData = slot1
end

slot0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0.didEnter = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("BG"), function ()
		slot0_1:HideCompositeConfirmWindow()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Window/Cancel"), function ()
		slot0_1:HideCompositeConfirmWindow()
	end, SFX_CANCEL)
end

slot1_0 = 41
slot2_0 = 5

slot0.ShowCompositeConfirmWindow = function(slot0_1, slot1)
	local slot5, slot6, slot7, slot8, slot11, slot15, slot2_1, slot3_1, slot4_1, slot10_1, slot12_1, slot13_1
	setActive(slot0_1._go, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot2_1 = 1
	slot3_1 = {}
	slot4_1 = {}

	_.each(slot1, function (slot0)
		local slot1
		slot1 = slot0.Instance:GetConfigID()

		table.insert(slot3_1, {
			key = slot0.Data:GetConfigID(),
			value = slot1
		})

		slot4_1[slot1] = (slot4_1[slot1] or 0) + 1
	end)
	onButton(slot0_1, slot0_1._tf:Find("Window/Confirm"), function ()
		slot0_1._parentClass:emit(GAME.COMPOSITE_ATELIER_RECIPE, slot3_1, slot2_1)
		slot0_1._parentClass:PlaySoundEffect(slot0_1._parentClass.soundStr.compositeConfirm)
	end, SFX_PANEL)

	slot5 = slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]
	slot6 = slot5:GetMaxLimit() ~= 1
	slot7 = slot5:GetMaxLimit() > 0 and slot5:GetMaxLimit() - slot5:GetUsedCount()
	slot7 = slot7 or 10000
	slot8 = slot0_1.activity:GetItems()

	for slot12_1, slot13_1 in pairs(slot4_1) do
		slot7 = math.min(slot7, math.floor((slot8[slot12_1] and slot8[slot12_1].count or 0) / slot13_1))
	end

	slot10_1 = {
		1,
		slot6 and slot7 or 1
	}
	slot11 = Drop.New({
		type = slot5:GetProduction()[1],
		id = slot5:GetProduction()[2]
	})

	slot0_1._parentClass:UpdateRyzaDrop(slot0_1._tf:Find("Window/Icon"), slot11)

	slot12_1 = slot0_1._tf:Find("Window/Counters")
	slot13_1 = slot11:getConfig("name")

	setActive(slot12_1, slot6)

	if slot6 then
		local slot14_1
		slot15 = slot0_1._tf
		slot15 = slot15:Find("Window/Icon")

		setAnchoredPosition(slot15, {
			y = slot1_0
		})

		slot14_1 = function()
			setText(slot12_1:Find("Number"), slot2_1)
			setText(slot0_1._tf:Find("Window/Text"), i18n("ryza_composite_confirm", slot13_1, slot2_1))
		end

		slot14_1()
		onButton(slot0_1, slot12_1:Find("Plus"), function ()
			slot2_1 = slot2_1 + 1
			slot2_1 = math.clamp(slot2_1, slot10_1[1], slot10_1[2])

			if slot2_1 == slot2_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_max_composite_count"))

				return
			end

			slot14_1()
		end)
		onButton(slot0_1, slot12_1:Find("Minus"), function ()
			slot2_1 = slot2_1 - 1
			slot2_1 = math.clamp(slot2_1, slot10_1[1], slot10_1[2])

			slot14_1()
		end)
		onButton(slot0_1, slot12_1:Find("Plus10"), function ()
			slot2_1 = slot2_1 + 10
			slot2_1 = math.clamp(slot2_1, slot10_1[1], slot10_1[2])

			if slot2_1 == slot2_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_max_composite_count"))

				return
			end

			slot14_1()
		end)
		onButton(slot0_1, slot12_1:Find("Minus10"), function ()
			slot2_1 = slot2_1 - 10
			slot2_1 = math.clamp(slot2_1, slot10_1[1], slot10_1[2])

			slot14_1()
		end)

		return
	end

	slot15 = slot0_1._tf:Find("Window/Icon")

	setAnchoredPosition(slot15, {
		y = slot2_0
	})
	setText(slot0_1._tf:Find("Window/Text"), i18n("ryza_composite_confirm_single", slot13_1, slot2_1))
end

slot0.HideCompositeConfirmWindow = function(slot0)
	if not isActive(slot0._go) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentClass._tf)
	setActive(slot0._go, false)

	return true
end

slot0.willExit = function(slot0)
	slot0:detach()
end

return slot0
