slot0 = class("LevelContinuousOperationWindow", import("view.activity.worldboss.ContinuousOperationWindow"))

slot0.getUIName = function(slot0)
	return "LevelContinuousOperationWindowUI"
end

slot0.ResUISettings = function(slot0)
	return {
		reset = true,
		gemOffsetX = 628,
		showType = PlayerResUI.TYPE_OIL
	}
end

slot0.init = function(slot0)
	slot0.panel = slot0._tf:Find("window/panel")
	slot0._countSelect = slot0.panel:Find("content")
	slot0._pageUtil = PageUtil.New(slot0._countSelect:Find("value_bg/left"), slot0._countSelect:Find("value_bg/right"), slot0._countSelect:Find("max"), slot0._countSelect:Find("value_bg/value"))
	slot0.consumeText = slot0.panel:Find("content/consume"):GetComponent("RichText")

	setText(slot0._tf:Find("window/top/bg/title/title"), i18n("multiple_sorties_title"))
	setText(slot0._tf:Find("window/top/bg/title/title/title_en"), i18n("multiple_sorties_title_eng"))
	setText(slot0.panel:Find("content/desc_txt"), i18n("multiple_sorties_times"))
	setText(slot0.panel:Find("Tip"), i18n("multiple_sorties_main_tip"))
	setText(slot0.panel:Find("battle/pic"), i18n("msgbox_text_battle"))
	setText(slot0.panel:Find("bonus/Text"), i18n("expedition_extra_drop_tip"))
	setText(slot0.panel:Find("ticket/Text"), i18n("multiple_sorties_challenge_ticket_use"))
end

slot0.didEnter = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6
	onButton(slot0_1, slot0_1._tf:Find("window/top/btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot2 = slot0_1.contextData.extraRate.enabled
	slot0_1.contextData.useTicket = defaultValue(slot0_1.contextData.useTicket, slot2)

	triggerToggle(slot0_1.panel:Find("ticket/checkbox"), slot2)
	onToggle(slot0_1, slot0_1.panel:Find("ticket/checkbox"), function (slot0)
		slot0_1.contextData.useTicket = slot0

		slot0_1:emit(LevelMediator2.ON_SPITEM_CHANGED, slot0)
		slot0_1:UpdateContent()
	end, SFX_PANEL, SFX_CANCEL)
	slot0_1._pageUtil:setNumUpdate(function (slot0)
		slot0_1.contextData.battleTimes = slot0

		slot0_1:UpdateContent()
	end)

	slot3 = slot0_1.contextData.maxCount

	slot0_1._pageUtil:setMaxNum(slot3)

	if slot3 >= 0 then
		slot4 = slot0_1.contextData.oilCost
		slot5 = getProxy(PlayerProxy):getRawData().oil
		slot6 = math.floor(slot5 / slot4)

		warning(slot4, slot5, slot6)

		slot0_1.contextData.battleTimes = math.min(slot3, slot6)
		slot0_1.contextData.battleTimes = math.max(slot0_1.contextData.battleTimes, 1)
	end

	slot0_1._pageUtil:setDefaultNum(slot0_1.contextData.battleTimes)
	slot0_1:UpdateContent()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.UpdateContent = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6, slot7, slot8, slot10, slot14, slot9_1, slot11_1
	slot1 = slot0_1.contextData.battleTimes
	slot2 = slot0_1.contextData.extraRate
	slot3 = slot2.extraCount
	slot5 = math.clamp(slot1 - slot2.freeBonus, 0, slot3)
	slot6 = slot0_1.contextData.useTicket
	slot6 = slot6 and slot5 or 0
	slot7 = slot6

	if slot0_1.contextData.useTicket then
		setText(slot0_1.panel:Find("ticket/Number"), setColorStr(slot7, slot1 <= slot3 and COLOR_GREEN or COLOR_RED) .. "/" .. slot3)
	else
		setText(slot0_1.panel:Find("ticket/Number"), slot3)
	end

	slot8 = slot3 > 0 and slot5 > 0

	setActive(slot0_1.panel:Find("ticket/checkboxBan"), not slot8)
	setToggleEnabled(slot0_1.panel:Find("ticket/checkbox"), slot8)

	if slot0_1.contextData.useTicket and not slot8 then
		triggerToggle(slot0_1.panel:Find("ticket/checkbox"), false)
	end

	slot9_1 = slot0_1.contextData.oilCost * (slot1 + (slot2.rate - 1) * slot6)
	slot10 = i18n("multiple_sorties_cost1", slot9_1)
	slot11_1 = getProxy(PlayerProxy):getRawData()

	if slot11_1.oil < slot9_1 then
		slot10 = string.gsub(slot10, "#92fc63", COLOR_RED)
	end

	if slot6 > 0 then
		slot10 = slot10 .. i18n("multiple_sorties_cost3", slot6)
	end

	slot0_1.consumeText.text = slot10
	slot14 = slot0_1.panel

	onButton(slot0_1, slot14:Find("battle"), function ()
		if slot11_1.oil < slot9_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

			return
		end

		slot0_1:emit(PreCombatMediator.CONTINUOUS_OPERATION)
	end, SFX_PANEL)
end

return slot0
