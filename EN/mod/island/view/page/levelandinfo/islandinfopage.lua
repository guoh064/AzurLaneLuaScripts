local slot0_0
slot0_0 = class("IslandInfoPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandInfoUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("frame/back")
	slot0.levelTxt = slot0._tf:Find("frame/left/level"):GetComponent(typeof(Text))
	slot0.expTxt = slot0._tf:Find("frame/left/objective/exp"):GetComponent(typeof(Text))
	slot0.goldTxt = slot0._tf:Find("frame/left/objective/gold"):GetComponent(typeof(Text))
	slot0.expProgress = slot0._tf:Find("frame/left/exp/bar")
	slot0.preViewBtn = slot0._tf:Find("frame/left/preview")
	slot0.prosperityLevel = slot0._tf:Find("frame/right/prosperity/level"):GetComponent(typeof(Text))
	slot0.prosperityExp = slot0._tf:Find("frame/right/prosperity/exp"):GetComponent(typeof(Text))
	slot0.prosperityIcon = slot0._tf:Find("frame/right/prosperity/icon")
	slot0.nameTxt = slot0._tf:Find("frame/left/name/Text"):GetComponent(typeof(Text))
	slot0.editNameBtn = slot0._tf:Find("frame/left/name")
	slot0.uiShipList = UIItemList.New(slot0._tf:Find("frame/right/ships/list"), slot0._tf:Find("frame/right/ships/list/tpl"))
	slot0.upgradePreviewPanel = slot0._tf:Find("frame/left/upgrade_preview")
	slot0.upgradeAwardList = UIItemList.New(slot0._tf:Find("frame/left/upgrade_preview/content/awards/list/content"), slot0._tf:Find("frame/left/upgrade_preview/content/awards/list/content/tpl"))
	slot0.upgradeUnlockList = UIItemList.New(slot0._tf:Find("frame/left/upgrade_preview/content/unlock/list/content"), slot0._tf:Find("frame/left/upgrade_preview/content/awards/list/content/tpl"))
	slot0.prosperityLevelList = UIItemList.New(slot0._tf:Find("frame/right/prosperity/objective/content"), slot0._tf:Find("frame/right/prosperity/objective/content/tpl"))
	slot0.prosperityAwardList = UIItemList.New(slot0._tf:Find("frame/right/prosperity/objective/awards"), slot0._tf:Find("frame/right/prosperity/objective/awards/tpl"))
	slot0.getProsperityBtn = slot0._tf:Find("frame/right/prosperity/objective/get_btn")
	slot0.goProsperityBtn = slot0._tf:Find("frame/right/prosperity/objective/go_btn")
	slot0.goProsperityBtnTxt = slot0._tf:Find("frame/right/prosperity/objective/go_btn/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("frame/left/preview/Text"), i18n("island_upgrade_preview"))
	setText(slot0._tf:Find("frame/left/objective/label_exp"), i18n("island_upgrade_exp"))
	setText(slot0._tf:Find("frame/left/objective/label_gold"), i18n("island_upgrade_res"))
	setText(slot0._tf:Find("frame/left/upgrade_preview/content/awards/label"), i18n("island_word_award"))
	setText(slot0._tf:Find("frame/left/upgrade_preview/content/unlock/label"), i18n("island_word_unlock"))
	setText(slot0._tf:Find("frame/right/prosperity/objective/get_btn/Text"), i18n("island_word_get"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.editNameBtn, function ()
		slot0_1:OpenPage(IslandEditNamePage)
	end, SFX_PANEL)

	slot0_1.showPreviewPanel = false
	slot0_1.displayPreviewLevel = -1

	onButton(slot0_1, slot0_1.preViewBtn, function ()
		local slot0, slot1
		slot0 = getProxy(IslandProxy):GetIsland()

		if slot0:IsMaxLevel() then
			return
		end

		slot0_1.showPreviewPanel = not slot0_1.showPreviewPanel

		setActive(slot0_1.upgradePreviewPanel, slot0_1.showPreviewPanel)

		slot1 = slot0:GetLevel()

		if slot0_1.showPreviewPanel and slot0_1.displayPreviewLevel ~= slot1 then
			slot0_1.displayPreviewLevel = slot1

			slot0_1:InitUpgradeAwards(slot0)
		end
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_UPGRADE_DONE, slot0.OnUpgrade)
	slot0:AddListener(GAME.ISLAND_PROSPERITY_AWARD_DONE, slot0.OnGetAward)
	slot0:AddListener(GAME.ISLAND_SET_NAME_DONE, slot0.OnModifyName)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_UPGRADE_DONE, slot0.OnUpgrade)
	slot0:RemoveListener(GAME.ISLAND_PROSPERITY_AWARD_DONE, slot0.OnGetAward)
	slot0:RemoveListener(GAME.ISLAND_SET_NAME_DONE, slot0.OnModifyName)
end

slot0_0.OnUpgrade = function(slot0)
	slot0:UpdateLevel(getProxy(IslandProxy):GetIsland())
end

slot0_0.OnGetAward = function(slot0)
	slot0:UpdateProsperity(getProxy(IslandProxy):GetIsland())
end

slot0_0.OnModifyName = function(slot0)
	slot0:UpdateName(getProxy(IslandProxy):GetIsland())
end

slot0_0.Show = function(slot0)
	local slot1, slot2
	slot0_0.super.Show(slot0)

	slot1 = getProxy(IslandProxy):GetIsland()

	slot0:UpdateLevel(slot1)
	slot0:UpdateProsperity(slot1)
	slot0:UpdateName(slot1)
	slot0:UpdateShips(slot1)

	slot2 = pg.UIMgr.GetInstance()

	slot2:OverlayPanel(slot0._tf, {
		pbList = {
			slot0._tf:Find("frame/right")
		}
	})
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.InitUpgradeAwards = function(slot0, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot1:GetUpgradeAwards()

	slot0.upgradeAwardList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, Drop.Create(slot2_1[slot1 + 1]))
		end
	end)
	slot0.upgradeAwardList:align(#slot2_1)

	slot3_1 = slot1:GetUnlockBuildingList()

	slot0.upgradeUnlockList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, Drop.Create(slot3_1[slot1 + 1]))
		end
	end)
	slot0.upgradeUnlockList:align(#slot3_1)
end

slot0_0.UpdateLevel = function(slot0, slot1)
	slot0.levelTxt.text = slot1:GetLevel()
	slot2 = slot1:GetExp()
	slot3 = slot1:GetTargeExp()

	customColorCount(slot0.expTxt, slot2, slot3, "#39bfff", "#f36c6e")
	setFillAmount(slot0.expProgress, Mathf.Clamp01(slot2 / slot3))
end

slot0_0.UpdateProsperity = function(slot0_1, slot1_1)
	local slot4, slot2_1
	slot2_1 = {}

	slot0_1.prosperityLevelList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = pg.island_prosperity.all[slot1 + 1]

			slot0_1:UpdateProsperityCard(slot2, slot3, slot1_1)

			slot2_1[slot3] = slot2
		end
	end)
	slot0_1.prosperityLevelList:align(#pg.island_prosperity.all)

	slot4 = slot2_1[slot1_1:GetProsperityLevel()]
	slot4 = slot4 or slot2_1[1]

	if slot4 then
		triggerToggle(slot4, true)
	end
end

slot0_0.UpdateProsperityCard = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot6, slot10, slot4_1, slot5_1
	slot4_1 = slot3_1:CanGetProsperityAwards(slot2_1)
	slot5_1 = slot3_1:IsReceiveProsperityAwards(slot2_1)
	slot6 = slot3_1:GetProsperityLevel() == slot2_1

	setActive(slot1:Find("line"), slot3_1:GetMaxProsperityLevel() ~= slot2_1)
	setActive(slot1:Find("got"), slot5_1)
	setActive(slot1:Find("get"), slot4_1)
	setActive(slot1:Find("lock"), not slot4_1 and not slot5_1 and not slot6)

	slot10 = slot1

	setActive(slot1.Find(slot10, "curr"), slot6 and not slot5_1)
	onToggle(slot0_1, slot1, function ()
		slot0_1:FlushProsperity(slot3_1, slot2_1, slot4_1, slot5_1)
	end, SFX_PANEL)
end

slot0_0.FlushProsperity = function(slot0_1, slot1, slot2_1, slot3, slot4)
	local slot7, slot8_1
	slot0_1.prosperityLevel.text = ArabicToRoman(slot2_1)
	slot7 = slot1:GetTargetProsperityByLevel(slot2_1)
	slot0_1.prosperityExp.text = i18n("island_prosperity_level_display", slot1:GetProsperity() .. "/" .. slot7)
	slot8_1 = slot1:GetProsperityAward(slot2_1)

	slot0_1.prosperityAwardList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, Drop.Create(slot8_1[slot1 + 1]))
		end
	end)
	slot0_1.prosperityAwardList:align(#slot8_1)
	setActive(slot0_1.getProsperityBtn, slot3)
	setActive(slot0_1.goProsperityBtn, not slot4 and not slot3)

	slot0_1.goProsperityBtnTxt.text = i18n("island_prosperity_value_display", slot7)

	onButton(slot0_1, slot0_1.getProsperityBtn, function ()
		slot0_1:emit(IslandMediator.GET_PROSPERITY_AWARD, slot2_1)
	end, SFX_PANEL)
	GetImageSpriteFromAtlasAsync("island/IslandProsperityIcon/" .. slot2_1, "", slot0_1.prosperityIcon)
end

slot0_0.UpdateName = function(slot0, slot1)
	slot0.nameTxt.text = slot1:GetName()
end

slot0_0.UpdateShips = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1:GetCharacterAgency():GetShips()

	slot0_1.uiShipList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateShipCard(slot2, slot2_1[slot1 + 1])
		end
	end)
	slot0_1.uiShipList:align(5)
end

slot0_0.UpdateShipCard = function(slot0, slot1, slot2)
	slot3 = slot2 == nil

	setActive(slot1:Find("add"), slot3)
	setActive(slot1:Find("ship"), not slot3)

	if not slot3 then
		GetImageSpriteFromAtlasAsync("SquareIcon/" .. slot2:GetPrefab(), "", slot1:Find("ship/mask/icon"))
	end

	onButton(slot0, slot1, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_comingSoon"))
	end, SFX_PANEL)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
