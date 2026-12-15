local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("CommanderLockFlagSettingPage", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0_0.getUIName = function(slot0)
	return "CommanderLockFlagSettingui"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close_btn")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel")
	slot0.confirmBtn = slot0._tf:Find("frame/confirm")
	slot0.allBtn = slot0._tf:Find("frame/title/all_btn")
	slot0.allSel = slot0.allBtn:Find("Image")
	slot0.ssrToggle = slot0._tf:Find("frame/toggles/rarity/ssr")
	slot0.srToggle = slot0._tf:Find("frame/toggles/rarity/sr")
	slot0.rToggle = slot0._tf:Find("frame/toggles/rarity/r")
	slot0.talentUIlist = UIItemList.New(slot0._tf:Find("frame/toggles/scrollrect/content/talent"), slot0._tf:Find("frame/toggles/scrollrect/content/talent/tpl"))
	slot0.descTxt = slot0._tf:Find("frame/desc/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("frame/title/rarity"), i18n("word_rarity") .. ": ")
	setText(slot0._tf:Find("frame/title/talent"), i18n("word_talent") .. ": ")
	setText(slot0._tf:Find("frame/desc/Text"), i18n("commander_lock_setting_title"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1:UnselAnyTalent() or slot0_1:UnselAnyRarity() then
			slot0_1.contextData.msgBox:ExecuteAction("Show", {
				content = i18n("commander_unsel_lock_flag_tip"),
				onYes = function ()
					slot0_1:Conform()
				end
			})
		else
			slot0_1:Conform()
		end
	end, SFX_PANEL)
end

slot0_0.UnselAnyTalent = function(slot0)
	for slot4, slot5 in pairs(slot0.talentList) do
		if slot5 == true then
			return false
		end
	end

	return true
end

slot0_0.UnselAnyRarity = function(slot0)
	for slot4, slot5 in pairs(slot0.rarityList) do
		if slot5 == true then
			return false
		end
	end

	return true
end

slot0_0.Conform = function(slot0)
	slot0:SaveRarityConfig(slot0.rarityList)
	slot0:SaveTalentConfig(slot0.talentList)
	slot0:Hide()
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:InitRarity()
	slot0:InitTalent()
end

slot0_0.InitRarity = function(slot0_1)
	local slot1
	slot1 = slot0_1:GetRarityConfig()
	slot0_1.rarityList = {}

	onToggle(slot0_1, slot0_1.ssrToggle, function (slot0)
		slot0_1.rarityList[slot1_0] = slot0
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.srToggle, function (slot0)
		slot0_1.rarityList[slot2_0] = slot0
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.rToggle, function (slot0)
		slot0_1.rarityList[slot3_0] = slot0
	end, SFX_PANEL)
	triggerToggle(slot0_1.ssrToggle, slot1[slot1_0])
	triggerToggle(slot0_1.srToggle, slot1[slot2_0])
	triggerToggle(slot0_1.rToggle, slot1[slot3_0])
end

slot0_0.InitTalent = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1:GetTalentConfig()
	slot0_1.talentList = {}
	slot0_1.talentCards = {}
	slot2_1 = CommanderCatUtil.GetAllTalentNames()

	slot0_1.talentUIlist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1].id

			onToggle(slot0_1, slot2, function (slot0)
				slot0_1.talentList[slot3_2] = slot0

				slot0_1:UpdateAllBtnStyle()
			end, SFX_PANEL)
			setText(slot2:Find("Text"), slot2_1[slot1 + 1].name)

			slot2.gameObject.name = slot3_2
			slot0_1.talentCards[slot3_2] = slot2
		end
	end)
	slot0_1.talentUIlist:align(#slot2_1)

	for slot6, slot7 in pairs(slot1) do
		if slot0_1.talentCards[slot6] then
			triggerToggle(slot0_1.talentCards[slot6], slot7)
		end
	end

	onButton(slot0_1, slot0_1.allBtn, function ()
		if slot0_1:AnyCardUnSelected() then
			slot0_1:TriggerAllCardTrue()
		else
			slot0_1:TriggerAllCardFalse()
		end

		slot0_1:UpdateAllBtnStyle()
	end, SFX_PANEL)
	slot0_1:UpdateAllBtnStyle()
end

slot0_0.UpdateAllBtnStyle = function(slot0)
	setActive(slot0.allSel, not slot0:AnyCardUnSelected())
end

slot0_0.AnyCardUnSelected = function(slot0)
	for slot4, slot5 in pairs(slot0.talentCards) do
		if not slot5:GetComponent(typeof(Toggle)).isOn then
			return true
		end
	end

	return false
end

slot0_0.TriggerAllCardTrue = function(slot0)
	for slot4, slot5 in pairs(slot0.talentCards) do
		triggerToggle(slot5, true)
	end
end

slot0_0.TriggerAllCardFalse = function(slot0)
	for slot4, slot5 in pairs(slot0.talentCards) do
		triggerToggle(slot5, false)
	end
end

slot0_0.GetRarityConfig = function(slot0)
	return getProxy(SettingsProxy):GetCommanderLockFlagRarityConfig()
end

slot0_0.SaveRarityConfig = function(slot0, slot1)
	getProxy(SettingsProxy):SaveCommanderLockFlagRarityConfig(slot1)
end

slot0_0.GetTalentConfig = function(slot0)
	return getProxy(SettingsProxy):GetCommanderLockFlagTalentConfig()
end

slot0_0.SaveTalentConfig = function(slot0, slot1)
	getProxy(SettingsProxy):SaveCommanderLockFlagTalentConfig(slot1)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
