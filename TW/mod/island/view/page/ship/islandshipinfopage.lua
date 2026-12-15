slot0 = class("IslandShipInfoPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandShipInfoUI"
end

slot0.OnLoaded = function(slot0)
	slot0.energyTipTr = slot0._tf:Find("adapt/name_panel/tip")
	slot0.energyTipTxt = slot0._tf:Find("adapt/name_panel/tip/Text"):GetComponent(typeof(Text))
	slot0.energyTr = slot0._tf:Find("adapt/name_panel/energy")
	slot0.energyTxt = slot0._tf:Find("adapt/name_panel/energy"):GetComponent(typeof(Text))
	slot0.energyLabel = slot0._tf:Find("adapt/name_panel/energy/label")
	slot0.nameTxt = slot0._tf:Find("adapt/name_panel/name"):GetComponent(typeof(Text))
	slot0.nameEnTxt = slot0._tf:Find("adapt/name_panel/en"):GetComponent(typeof(Text))
	slot0.levelTxt = slot0._tf:Find("adapt/main_panel/level/level"):GetComponent(typeof(Text))
	slot0.expTxt = slot0._tf:Find("adapt/main_panel/level/exp"):GetComponent(typeof(Text))
	slot0.expProgress = slot0._tf:Find("adapt/main_panel/level/progress")
	slot0.upgradeBtn = slot0._tf:Find("adapt/main_panel/level/add")
	slot0.breakoutBtn = slot0._tf:Find("adapt/main_panel/level/breakout")
	slot0.uiAttrList = UIItemList.New(slot0._tf:Find("adapt/main_panel/attr/list"), slot0._tf:Find("adapt/main_panel/attr/list/tpl"))
	slot0.attrUpgradeBtn = slot0._tf:Find("adapt/main_panel/attr/upgrade")
	slot0.skillTr = slot0._tf:Find("adapt/main_panel/skill")
	slot0.skillIconImg = slot0._tf:Find("adapt/main_panel/skill/icon")
	slot0.skillName = slot0._tf:Find("adapt/main_panel/skill/info/name"):GetComponent(typeof(Text))
	slot0.skillLevel = slot0._tf:Find("adapt/main_panel/skill/info/level"):GetComponent(typeof(Text))
	slot0.skillDesc = slot0._tf:Find("adapt/main_panel/skill/info/desc/Text"):GetComponent(typeof(Text))
	slot0.skillMask = slot0._tf:Find("adapt/main_panel/skill_mask")
	slot0.skillMaskLabel = slot0._tf:Find("adapt/main_panel/skill_mask/content/Text")
	slot0.skillUpgradeBtn = slot0._tf:Find("adapt/main_panel/skill/upgrade")
	slot0.skillInfoBtn = slot0._tf:Find("adapt/main_panel/skill/click")
	slot0.breakOutList = UIItemList.New(slot0._tf:Find("adapt/main_panel/level/starts"), slot0._tf:Find("adapt/main_panel/level/starts/tpl"))
	slot0.statusPanel = IslandShipStatusPanel.New(slot0._tf:Find("adapt/main_panel/status"), slot0._tf:Find("adapt/main_panel/status_empty"))
	slot0.followerBtn = slot0._tf:Find("adapt/follower")
	slot0.followerBtnInvite = slot0._tf:Find("adapt/follower/1")
	slot0.followerBtnCancel = slot0._tf:Find("adapt/follower/2")
	slot0.followerBtnDisable = slot0._tf:Find("adapt/follower/3")

	setText(slot0.energyLabel, i18n("island_ship_energy"))
	setText(slot0.followerBtnInvite:Find("Text"), i18n("island_follow_btn_State_usable"))
	setText(slot0.followerBtnCancel:Find("Text"), i18n("island_follow_btn_State_cancel"))
	setText(slot0.followerBtnDisable:Find("Text"), i18n("island_follow_btn_State_disable"))
	setActive(slot0.followerBtnInvite:Find("Text"), false)
	setActive(slot0.followerBtnInvite:Find("Text"), true)
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.energyTr, function ()
		slot0_1:DisplayEnergyTip()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skillUpgradeBtn, function ()
		if slot0_1.ship:GetSkill():IsMaxLevel() then
			return
		end

		slot0_1:OpenPage(IslandShipSkillUpgradePage, slot0_1.ship)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		if slot0_1.ship:IsMaxLevel() then
			if slot0_1.ship:IsMaxBreakLevel() then
				return
			end

			slot0_1:OpenPage(IslandShipBreakoutPage, slot0_1.ship)
		else
			slot0_1:OpenPage(IslandShipUpgradePage, slot0_1.ship)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.breakoutBtn, function ()
		triggerButton(slot0_1.upgradeBtn)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.attrUpgradeBtn, function ()
		slot0_1:OpenPage(IslandShipAttrUpgradePage, slot0_1.ship)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.followerBtn, function ()
		if getProxy(IslandProxy):GetIsland():GetFollowerAgency():Following(slot0_1.ship.id) then
			slot0_1:ShowMsgBox({
				content = i18n("island_cancel_follow_tip"),
				onYes = function ()
					slot0_1:emitCore(ISLAND_EVT.WILL_DEL_FOLLOWER, slot0_1.ship.id)
				end
			})
		else
			slot0_1:emit(IslandMediator.ADD_FOLLOWER, slot0_1.ship.id)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skillInfoBtn, function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_SHIP_SKILL,
			skill = slot0_1.ship:GetSkill()
		})
	end, SFX_PANEL)
end

slot0.OnShow = function(slot0, slot1)
	local slot2
	slot2 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot1)

	if slot2 == nil then
		return
	end

	slot0:UpdateMainView(slot2)
	slot0:UpdateFollowBtn(slot2)

	slot0.ship = slot2
end

slot0.UpdateFollowBtn = function(slot0, slot1)
	local slot3, slot5
	slot3 = getProxy(IslandProxy):GetIsland():GetFollowerAgency():Following(slot1.id)
	slot5 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():CanFollowPlayer(slot1.id)

	setActive(slot0.followerBtnInvite, not slot3 and slot5)
	setActive(slot0.followerBtnCancel, slot3)

	slot6 = not slot5 and not slot3

	setActive(slot0.followerBtnDisable, slot6)
	setButtonEnabled(slot0.followerBtn, not slot6)
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_USE_SHIP_EXP_BOOK_DONE, slot0.OnUseExpBook)
	slot0:AddListener(GAME.ISLAND_SHIP_BREAKOUT_DONE, slot0.OnBreakOut)
	slot0:AddListener(GAME.ISLNAD_SHIP_ATTR_UPGRADE_DONE, slot0.OnAttrUpgrade)
	slot0:AddListener(GAME.ISLAND_SHIP_SKILL_UPGRADE_DONE, slot0.OnSkillUpgrade)
	slot0:AddListener(GAME.ISLAND_FOLLOWER_OP_DONE, slot0.OnFollowOpDone)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_USE_SHIP_EXP_BOOK_DONE, slot0.OnUseExpBook)
	slot0:RemoveListener(GAME.ISLAND_SHIP_BREAKOUT_DONE, slot0.OnBreakOut)
	slot0:RemoveListener(GAME.ISLNAD_SHIP_ATTR_UPGRADE_DONE, slot0.OnAttrUpgrade)
	slot0:RemoveListener(GAME.ISLAND_SHIP_SKILL_UPGRADE_DONE, slot0.OnSkillUpgrade)
	slot0:RemoveListener(GAME.ISLAND_FOLLOWER_OP_DONE, slot0.OnFollowOpDone)
end

slot0.OnFollowOpDone = function(slot0)
	slot0:UpdateFollowBtn(slot0.ship)
end

slot0.OnAttrUpgrade = function(slot0)
	slot0:UpdateAttrs(slot0.ship)
end

slot0.OnUseExpBook = function(slot0)
	slot0:UpdateLevelAndExp(slot0.ship)
	slot0:UpdateAttrs(slot0.ship)
end

slot0.OnBreakOut = function(slot0)
	slot1 = slot0.ship

	slot0:UpdateEnergy(slot1)
	slot0:UpdateLevelAndExp(slot1)
	slot0:UpdateAttrs(slot1)
	slot0:UpdateSkill(slot1)
	slot0:UpdateBreakOutLevel(slot1)
end

slot0.OnSkillUpgrade = function(slot0)
	slot0:UpdateSkill(slot0.ship)
end

slot0.UpdateMainView = function(slot0, slot1)
	slot0:UpdateEnergy(slot1)
	slot0:UpdateLevelAndExp(slot1)
	slot0:UpdateAttrs(slot1)
	slot0:UpdateSkill(slot1)
	slot0:UpdateBreakOutLevel(slot1)
	slot0:UpdateStatus(slot1)

	slot0.ship = slot1
end

slot0.DisplayEnergyTip = function(slot0)
	slot0:RemoveCloseEnergyTipTimer()
	setActive(slot0.energyTipTr, true)

	slot0.energyTipTxt.text = i18n("island_ship_energy_full")

	slot0:AddCloseEnergyTipTimer()
end

slot0.AddCloseEnergyTipTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:RemoveCloseEnergyTipTimer()
	end, 3)

	slot0_1.timer:Start()
end

slot0.RemoveCloseEnergyTipTimer = function(slot0)
	setActive(slot0.energyTipTr, false)

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.UpdateBreakOutLevel = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot1:GetBreakLevel()

	slot0.breakOutList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("Image"), slot1 + 1 <= slot2_1)
		end
	end)
	slot0.breakOutList:align(slot1:GetBreakMaxLevel())
end

slot0.UpdateEnergy = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetCurrentEnergy()
	slot0.energyTxt.text = "[" .. (slot2 <= 20 and "<color=#ab4734>" .. slot2 .. "</color>" or slot2) .. "/" .. slot1:GetMaxEnergy() .. "]"
end

slot0.UpdateLevelAndExp = function(slot0, slot1)
	slot0.nameTxt.text = slot1:GetName()
	slot0.nameEnTxt.text = slot1:GetEnName()
	slot0.levelTxt.text = "Level:" .. slot1:GetLevel()

	if not slot1:IsMaxLevel() then
		slot2 = slot1:GetExp()
		slot3 = slot1:GetTargetExp()
		slot0.expTxt.text = slot2 .. "/" .. slot3

		setSlider(slot0.expProgress, 0, 1, slot2 / slot3)
	else
		slot0.expTxt.text = "[MAX]"

		setSlider(slot0.expProgress, 0, 1, 1)
	end

	setActive(slot0.upgradeBtn, not slot1:IsMaxLevel())
	setActive(slot0.breakoutBtn, slot1:IsMaxLevel() and not slot1:IsMaxBreakLevel())
end

slot0.RemoveAttrTimer = function(slot0)
	if slot0.attrTimer then
		slot0.attrTimer:Stop()

		slot0.attrTimer = nil
	end
end

slot0.UpdateAttrs = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = IslandShipAttr.ATTRS

	slot0_1.uiAttrList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateAttr(slot2, slot2_1, slot1 + 1, slot1_1)
		end
	end)
	slot0_1.uiAttrList:align(#slot2_1)
end

slot0.UpdateAttr = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot11
	slot5 = slot2[slot3]
	slot6 = slot4:GetAttr(slot5)

	setText(slot1:Find("name"), IslandShipAttr.ToChinese(slot5))

	slot7 = IslandProductTimeHelper.GetAttributeAddPercentByAttribute(slot4.id, slot3)
	slot8 = nil

	setTextColor(slot1:Find("value"), Color.NewHex(slot7 > 0 and "#00B91E" or slot7 < 0 and "#FF6767" or "#393A3C"))

	slot9 = slot7 ~= 0 and math.floor(slot6 * (1 + 0.01 * slot7))
	slot9 = slot9 or slot6

	setText(slot1:Find("value"), slot9)

	if slot7 ~= 0 then
		local slot10_1
		slot10_1 = _.select(slot4:GetDisplayStatus(), function (slot0)
			return slot0:GetBuffType() == IslandBuffType.SHIP_ATTR
		end)

		onButton(slot0_1, slot1, function ()
			slot0_1:ShowMsgBox({
				hideNo = true,
				type = IslandMsgBox.TYPE_SHIP_OWN_STATUS,
				title = i18n("island_word_ship_buff_desc"),
				statusList = slot10_1
			})
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end

	slot11 = IslandShipAttr.Grade2Img(slot4:GetAttrGradeByValue(slot9))

	GetImageSpriteFromAtlasAsync("ui/IslandShipUI_atlas", slot11[1], slot1:Find("grade"))
	GetImageSpriteFromAtlasAsync("ui/IslandShipUI_atlas", slot11[2], slot1:Find("grade_bg"))
end

slot0.UpdateSkill = function(slot0, slot1)
	slot2 = slot1:GetSkill()

	GetImageSpriteFromAtlasAsync("island/IslandSkillIcon/" .. slot2:GetIcon(), "", slot0.skillIconImg)

	slot0.skillName.text = slot2:GetName()
	slot0.skillLevel.text = "[Lv." .. slot2:GetLevel() .. "]"
	slot0.skillDesc.text = slot2:GetEffectDesc()
	slot3 = slot2:IsUnlock()

	setActive(slot0.skillTr, slot3)
	setActive(slot0.skillMask, not slot3)
	setText(slot0.skillMaskLabel, i18n("island_need_star", slot1:GetSkillUnlockLevel()))
	setActive(slot0.skillUpgradeBtn, not slot2:IsMaxLevel())
end

slot0.UpdateStatus = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1.statusPanel

	slot2_1:Flush(slot1)

	slot2_1 = slot1:GetDisplayStatus()

	onButton(slot0_1, slot0_1.statusPanel.viewBtn, function ()
		slot0_1:ShowMsgBox({
			hideNo = true,
			type = IslandMsgBox.TYPE_SHIP_OWN_STATUS,
			title = i18n("island_word_ship_buff_desc"),
			statusList = slot2_1
		})
	end, SFX_PANEL)
end

slot0.OnHide = function(slot0)
	slot0:RemoveCloseEnergyTipTimer()
end

slot0.OnDestroy = function(slot0)
	slot0.statusPanel:Dispose()

	slot0.statusPanel = nil

	slot0:RemoveCloseEnergyTipTimer()
end

return slot0
