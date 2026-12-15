local slot0_0
slot0_0 = class("CommanderQuicklyFinishBoxMsgBoxPage", import(".CommanderMsgBoxPage"))

slot0_0.getUIName = function(slot0)
	return "CommanderQuicklyFinishBoxUI"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.ssrToggle = slot0._tf:Find("frame/bg/content/rarity/ssr")
	slot0.srToggle = slot0._tf:Find("frame/bg/content/rarity/sr")
	slot0.rToggle = slot0._tf:Find("frame/bg/content/rarity/r")
	slot0.descTxt = slot0._tf:Find("frame/bg/content/rarity/Text"):GetComponent(typeof(Text))
end

slot0_0.Show = function(slot0_1, slot1_1)
	slot0_0.super.Show(slot0_1, slot1_1)

	slot0_1.descTxt.text = i18n("acceleration_tips_3")

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1, slot2, slot3
		slot0, slot1, slot2, slot3 = getProxy(CommanderProxy):CalcQuickItemUsageCnt(slot0_1.toggleFlags)

		if slot0 <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("noacceleration_tips"))

			return
		end

		if slot1_1.onYes then
			slot1_1.onYes(slot0, slot1, slot2, slot0_1.toggleFlags)
		end

		slot0_1:SaveConfig()
		slot0_1:Hide()
	end, SFX_PANEL)
	slot0_1:InitToggle()
	slot0_1:UpdateContent()
end

slot0_0.UpdateContent = function(slot0)
	local slot6
	slot1, slot2, slot3, slot4 = getProxy(CommanderProxy):CalcQuickItemUsageCnt(slot0.toggleFlags)
	slot6 = i18n("acceleration_tips_2", slot4[1], slot4[2], slot4[3])

	setText(slot0.text1, i18n("acceleration_tips_1", slot1, slot2))
	setText(slot0.text2, slot6)
end

slot0_0.InitToggle = function(slot0_1)
	local slot1
	slot0_1.toggleFlags = {}

	onToggle(slot0_1, slot0_1.ssrToggle, function (slot0)
		slot0_1.toggleFlags[1] = slot0

		slot0_1:UpdateContent()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.srToggle, function (slot0)
		slot0_1.toggleFlags[2] = slot0

		slot0_1:UpdateContent()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.rToggle, function (slot0)
		slot0_1.toggleFlags[3] = slot0

		slot0_1:UpdateContent()
	end, SFX_PANEL)

	slot1 = slot0_1:GetConfig()

	triggerToggle(slot0_1.ssrToggle, slot1[1])
	triggerToggle(slot0_1.srToggle, slot1[2])
	triggerToggle(slot0_1.rToggle, slot1[3])
end

slot0_0.GetConfig = function(slot0)
	return getProxy(SettingsProxy):GetCommanderQuicklyToolRarityConfig()
end

slot0_0.SaveConfig = function(slot0)
	getProxy(SettingsProxy):SaveCommanderQuicklyToolRarityConfig(slot0.toggleFlags)
end

return slot0_0
