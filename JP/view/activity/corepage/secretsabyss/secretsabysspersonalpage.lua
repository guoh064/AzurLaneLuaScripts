local slot1, slot2, slot0_0
slot0_0 = class("SecretsAbyssPersonalPage", import("view.activity.BackHills.OtherWorld.TerminalPersonalPage"))
slot1 = "otherworld_personal_name"
slot0_0.BIND_EVENT_ACT_ID = 1000112
slot0_0.config = pg.roll_attr
slot0_0.NAME_ID = 1001
slot0_0.LV_ID = 1002
slot0_0.JOB_ID = 1003
slot0_0.GUARDIAN_ID = 1004

slot2 = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = slot0[1], slot0[2] do
		if slot0_0.config[slot5] then
			table.insert(slot1, slot5)
		end
	end

	return slot1
end

slot0_0.PROPERTY_IDS = slot2({
	2001,
	2006
})
slot0_0.ABILITY_IDS = slot2({
	3000,
	3193
})
slot0_0.RANDOM_ABILITY_CNT = 8
slot0_0.personalRandomData = nil

slot0_0.getUIName = function(slot0)
	return "SecretsAbyssPersonalPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.infoTF = slot0._tf:Find("frame/info")
	slot0.nameTitle = slot0.infoTF:Find("infos/name/title")
	slot0.nameInput = slot0.infoTF:Find("infos/name/box/InputField")
	slot0.jobTitle = slot0.infoTF:Find("infos/job/title")
	slot0.jobValue = slot0.infoTF:Find("infos/job/value")
	slot0.guardianTitle = slot0.infoTF:Find("infos/guardian/title")
	slot0.guardianValue = slot0.infoTF:Find("infos/guardian/value")
	slot0.lvTitle = slot0.infoTF:Find("level/lv/title")
	slot0.lvValue = slot0.infoTF:Find("level/lv/value")
	slot0.lvSlider = slot0.infoTF:Find("level/slider/slider")
	slot0.lvSliderImage = slot0.lvSlider:GetComponent(typeof(Image))
	slot0.lvUpgradeTF = slot0.infoTF:Find("level/slider/upgrade")

	setActive(slot0.lvUpgradeTF, false)

	slot0.propertyTF = slot0._tf:Find("frame/property")
	slot0.propertyContent = slot0.propertyTF:Find("content")
	slot0.propertyTpl = slot0.propertyTF:Find("tpl")

	setActive(slot0.propertyTpl, false)
	setActive(slot0.propertyTpl:Find("upgrade"), false)

	if PLATFORM_CODE == PLATFORM_CH or PLATFORM_CODE == PLATFORM_CHT then
		slot0.abilityTF = slot0._tf:Find("frame/ability")

		setActive(slot0._tf:Find("frame/ability_2"), false)
	else
		slot0.abilityTF = slot0._tf:Find("frame/ability_2")

		setActive(slot0._tf:Find("frame/ability"), false)
	end

	setActive(slot0.abilityTF, true)

	slot0.abilityContent = slot0.abilityTF:Find("content")
	slot0.abilityTpl = slot0.abilityTF:Find("tpl")

	setActive(slot0.abilityTpl, false)

	slot0.randomBtn = slot0._tf:Find("frame/random_btn")
	slot0.helpBtn = slot0._tf:Find("frame/help_tips")
	slot0.effectTF = slot0._tf:Find("effect")

	setActive(slot0.effectTF, false)

	slot0.quitBtn = slot0._tf:Find("frame/close_btn")
	slot0.playerId = getProxy(PlayerProxy):getRawData().id
	slot0.showName = getProxy(PlayerProxy):getRawData().name
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.activity = getProxy(ActivityProxy):getActivityById(slot0_0.BIND_EVENT_ACT_ID)

	assert(slot0_1.activity, "not exist bind event act, id" .. slot0_0.BIND_EVENT_ACT_ID)
	slot0_1.nameInput:GetComponent(typeof(InputField)).onValueChanged:AddListener(function ()
		if not slot0_1.unlockRandom or not nameValidityCheck(getInputText(slot0_1.nameInput), 4, 14, {
			"spece_illegal_tip",
			"login_newPlayerScene_name_tooShort",
			"login_newPlayerScene_name_tooLong",
			"login_newPlayerScene_invalideName"
		}) then
			slot0_1:SetDefaultName()
		else
			slot0_1.showName = getInputText(slot0_1.nameInput)

			setInputText(slot0_1.nameInput, slot0_1.showName)
			slot0_1:SetLocalName(slot0_1.showName)
		end
	end)
	onButton(slot0_1, slot0_1.randomBtn, function ()
		setActive(slot0_1.effectTF, false)
		setActive(slot0_1.effectTF, true)
		setActive(slot0_1.randomBtn, false)
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot0_0.personalRandomData = {}

			slot0_1:UpdateView(true)
			setActive(slot0_1.effectTF, false)
			setActive(slot0_1.randomBtn, slot0_1.unlockRandom)
		end, slot0_0.RANDOM_CHANGE_TIME, nil)

		if slot0_1.randomCallback then
			slot0_1:randomCallback()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("personal_random_tip"))
	end, SFX_PANEL)
	setActive(slot0_1.randomBtn, slot0_1.unlockRandom)
	setActive(slot0_1.helpBtn, not slot0_1.unlockRandom)
	setActive(slot0_1.infoTF:Find("infos/name/box/edit"), slot0_1.unlockRandom)

	if slot0_1.unlockRandom and slot0_1:GetLocalName() ~= "" then
		slot0_1.showName = slot0_1:GetLocalName()
	end

	slot0_1.nameInput:GetComponent(typeof(InputField)).interactable = slot0_1.unlockRandom

	onButton(slot0_1, slot0_1.quitBtn, function ()
		slot0_1:Hide()
	end)
	onButton(slot0_1, slot0_1._tf:Find("mask"), function ()
		slot0_1:Hide()
	end)
	slot0_1:UpdateView()
end

slot0_0.UnlockRandom = function(slot0)
	slot0.unlockRandom = true
end

slot0_0.SetUpgrade = function(slot0)
	slot0.upgradeFlag = true
end

slot0_0.SetBossRushNode = function(slot0, slot1, slot2)
	slot0.currentBossRushNode = slot1
	slot0.lastBossRushNode = slot2
end

slot0_0.GetActivitySingleEventOption = function(slot0, slot1)
	local slot7
	for slot5, slot6 in ipairs(pg.activity_single_event.all) do
		slot7 = pg.activity_single_event[slot6]

		if slot7.story == slot1:getConfig("story") then
			return slot7.options
		end
	end
end

slot0_0.GetCurrentEvent = function(slot0)
	return slot0.currentBossRushNode
end

slot0_0.RegisterRandomCallback = function(slot0, slot1)
	slot0.randomCallback = slot1
end

slot0_0.UpdateView = function(slot0, slot1)
	slot2 = nil
	slot2 = (not slot0.upgradeFlag and #slot0:GetActivitySingleEventOption(slot0.currentBossRushNode) ~= 0 or slot0:GetActivitySingleEventOption(slot0.lastBossRushNode)) and slot0:GetActivitySingleEventOption(slot0.currentBossRushNode)
	slot0.showCfg = {}

	for slot6, slot7 in ipairs(slot2) do
		slot0.showCfg[slot7[1]] = slot7[2]
	end

	slot0:UpdateInfo(slot1)
	slot0:UpdateProperty(slot1)
	slot0:UpdateAbility(slot1)

	if slot0.upgradeFlag then
		slot0.upgradeCfg = {}
		slot6 = slot0.currentBossRushNode

		for slot6, slot7 in ipairs(slot0:GetActivitySingleEventOption(slot6)) do
			slot0.upgradeCfg[slot7[1]] = slot7[2]
		end

		slot0:PlayUpgradeAnims()
	end
end

slot0_0.UpdateInfo = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot0:SetDefaultName()
	setText(slot0.nameTitle, slot0:GetRollAttrInfoById(slot0_0.NAME_ID, slot1) .. "：")

	slot3, slot4 = slot0:GetRollAttrInfoById(slot0_0.JOB_ID, slot1)

	setText(slot0.jobTitle, slot3 .. "：")
	setText(slot0.jobValue, slot4)

	slot5, slot6 = slot0:GetRollAttrInfoById(slot0_0.GUARDIAN_ID, slot1)

	setText(slot0.guardianTitle, slot5 .. "：")
	setText(slot0.guardianValue, slot6)

	slot7, slot8 = slot0:GetRollAttrInfoById(slot0_0.LV_ID, slot1)

	setText(slot0.lvTitle, slot7 .. "：")
	setText(slot0.lvValue, slot8)

	slot0.lvSliderImage.fillAmount = tonumber(slot8) / slot0_0.config[slot0_0.LV_ID].random_value[2]

	if slot1 then
		slot0_0.personalRandomData[slot0_0.JOB_ID] = slot4
		slot0_0.personalRandomData[slot0_0.GUARDIAN_ID] = slot6
		slot0_0.personalRandomData[slot0_0.LV_ID] = slot8
	end
end

slot0_0.UpdateProperty = function(slot0, slot1)
	local slot2, slot8, slot9, slot10
	slot2 = 0

	for slot6, slot7 in ipairs(slot0_0.PROPERTY_IDS) do
		slot2 = slot2 + 1
		slot8 = slot0.propertyContent.childCount < slot2 and cloneTplTo(slot0.propertyTpl, slot0.propertyContent)
		slot8 = slot8 or slot0.propertyContent:GetChild(slot2 - 1)
		slot8.name = slot7
		slot9, slot10 = slot0:GetRollAttrInfoById(slot7, slot1)

		setText(slot8:Find("name"), slot9)
		setText(slot8:Find("value/Text"), slot10)

		if slot1 then
			slot0_0.personalRandomData[slot7] = slot10
		end
	end

	for slot6 = 1, slot0.propertyContent.childCount - 1 do
		if slot2 < slot6 then
			setActive(slot0.propertyContent:GetChild(slot6 - 1), false)
		end
	end
end

slot0_0.UpdateAbility = function(slot0, slot1)
	local slot2, slot8, slot9, slot10
	slot2 = {}

	if slot1 then
		slot2 = slot0:GetRandomAbilityIds()
	elseif slot0_0.personalRandomData then
		for slot6, slot7 in pairs(slot0_0.personalRandomData) do
			if table.contains(slot0_0.ABILITY_IDS, slot6) then
				table.insert(slot2, slot6)
			end
		end
	else
		for slot6, slot7 in pairs(slot0.showCfg) do
			if table.contains(slot0_0.ABILITY_IDS, slot6) then
				table.insert(slot2, slot6)
			end
		end
	end

	table.sort(slot2)

	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot0.abilityContent.childCount < slot6 and cloneTplTo(slot0.abilityTpl, slot0.abilityContent)
		slot8 = slot8 or slot0.abilityContent:GetChild(slot6 - 1)
		slot8.name = slot6
		slot9, slot10 = slot0:GetRollAttrInfoById(slot7, slot1)

		setScrollText(slot8:Find("name_mask/name"), slot9)
		setText(slot8:Find("value/Text"), slot10)

		if slot1 then
			slot0_0.personalRandomData[slot7] = slot10
		end
	end

	for slot6 = 1, slot0.abilityContent.childCount do
		if slot6 > #slot2 then
			setActive(slot0.abilityContent:GetChild(slot6 - 1), false)
		end
	end
end

slot0_0.GetRollAttrInfoById = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = ""

	if slot2 then
		slot4 = slot0_0.config[slot1].random_value

		if table.contains(slot0_0.PROPERTY_IDS, slot1) or slot1 == slot0_0.LV_ID then
			slot3 = math.random(slot4[1], slot4[2])
		else
			slot3 = slot4[math.random(#slot4)]
		end
	else
		slot3 = slot0.showCfg[slot1] or slot0_0.config[slot1].default_value

		if slot0_0.personalRandomData then
			slot3 = slot0_0.personalRandomData[slot1]
		end
	end

	return slot0_0.config[slot1].name, tostring(slot3)
end

slot0_0.GetRandomAbilityIds = function(slot0)
	local slot1, slot2
	slot1 = {}

	for slot5 = 1, #slot0_0.ABILITY_IDS do
		table.insert(slot1, slot5)
	end

	shuffle(slot1)

	slot2 = {}

	for slot6 = 1, slot0_0.RANDOM_ABILITY_CNT do
		table.insert(slot2, slot0_0.ABILITY_IDS[slot1[slot6]])
	end

	return slot2
end

slot0_0.UPGRADE_TAG_SHOW_TIME = 2
slot0_0.LV_ANIM_TIME = 0.5
slot0_0.PROPERTY_TPL_ANIM_TIME = 0.5
slot0_0.ABILITY_TPL_ANIM_TIME = 0.5
slot0_0.RANDOM_CHANGE_TIME = 0.8

slot0_0.PlayUpgradeAnims = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:PlayLevelAnim(slot0)
		end,
		function (slot0)
			slot0_1:PlayPropertyAnim(slot0)
		end,
		function (slot0)
			slot0_1:PlayAbilityAnim(slot0)
		end
	}, function ()
		slot0_1.upgradeFlag = nil
	end)
end

slot0_0.PlayLevelAnim = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6
	slot2, slot3, slot4 = slot0_1:GetStaticInfo(slot0_0.LV_ID)

	setActive(slot0_1.lvUpgradeTF, slot4)

	if slot4 then
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			setActive(slot0_1.lvUpgradeTF, false)
		end, slot0_0.UPGRADE_TAG_SHOW_TIME, nil)

		slot5 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.lvValue), slot2, slot3, slot0_0.LV_ANIM_TIME)
		slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
			setText(slot0_1.lvValue, math.floor(slot0))
		end))

		slot5:setOnComplete(System.Action(function ()
			slot1_1()
		end))

		slot5 = slot0_0.config[slot0_0.LV_ID].random_value[2]
		slot6 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.lvSlider), slot2 / slot5, slot3 / slot5, slot0_0.LV_ANIM_TIME)

		slot6:setOnUpdate(System.Action_float(function (slot0)
			slot0_1.lvSliderImage.fillAmount = slot0
		end))
	else
		slot1_1()
	end
end

slot0_0.PlayAbilityAnim = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	slot2, slot3, slot4 = slot0_1:GetDynamicInfo()

	if slot4 then
		slot5 = {}

		for slot9 = 1, #slot3 do
			local slot10_1, slot11_1, slot12_1
			slot10_1 = slot9 > #slot2
			slot11_1 = slot3[slot9]

			if slot10_1 then
				slot12_1 = cloneTplTo(slot0_1.abilityTpl, slot0_1.abilityContent)

				if not slot12_1 then
					slot12_1 = slot0_1.abilityContent:GetChild(slot9 - 1)
				end
			end

			GetOrAddComponent(slot12_1, typeof(CanvasGroup)).alpha = slot10_1 and 0 or 1

			if slot2[slot9] ~= slot11_1 then
				if not slot10_1 then
					table.insert(slot5, function (slot0_2)
						local slot1
						slot1 = slot0_1
						slot1 = slot1:managedTween(LeanTween.value, nil, go(slot12_1), 1, 0, slot0_0.ABILITY_TPL_ANIM_TIME)
						slot1 = slot1:setEase(LeanTweenType.easeInBack)
						slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
							GetOrAddComponent(slot12_1, typeof(CanvasGroup)).alpha = slot0
						end))

						slot1:setOnComplete(System.Action(function ()
							setText(slot12_1:Find("name"), slot0_0.config[slot11_1].name)
							setText(slot12_1:Find("value/Text"), slot0_1.upgradeCfg[slot11_1])
							slot0_2()
						end))
					end)
				end

				table.insert(slot5, function (slot0_2)
					local slot1
					if slot10_1 then
						setText(slot12_1:Find("name"), slot0_0.config[slot11_1].name)
						setText(slot12_1:Find("value/Text"), slot0_1.upgradeCfg[slot11_1])
					end

					slot1 = slot0_1
					slot1 = slot1:managedTween(LeanTween.value, nil, go(slot12_1), 0, 1, slot0_0.ABILITY_TPL_ANIM_TIME)
					slot1 = slot1:setEase(LeanTweenType.easeOutBack)
					slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
						GetOrAddComponent(slot12_1, typeof(CanvasGroup)).alpha = slot0
					end))

					slot1:setOnComplete(System.Action(function ()
						slot0_2()
					end))
				end)
			end
		end

		seriesAsync(slot5, function ()
			slot1_1()
		end)
	else
		slot1_1()
	end
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	slot0.isActive = true

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	slot0.isActive = false

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.IsActive = function(slot0)
	return slot0.isActive
end

slot0_0.OnDestroy = function(slot0)
	slot0:cleanManagedTween()
end

return slot0_0
