local slot0_0
slot0_0 = class("GuildTechnologyPage", import("...base.GuildBasePage"))
slot0_0.PAGE_DEV = 1
slot0_0.PAGE_UPGRADE = 2
slot0_0.PAGE_DEV_ITEM = 3

slot0_0.getTargetUI = function(slot0)
	return "TechnologyBluePage", "TechnologyRedPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.toggle = slot0._tf:Find("frame/toggle")
	slot0.upgradeList = UIItemList.New(slot0._tf:Find("frame/upgrade/content"), slot0._tf:Find("frame/upgrade/content/tpl"))
	slot0.breakOutList = UIItemList.New(slot0._tf:Find("frame/breakout/content"), slot0._tf:Find("frame/upgrade/content/tpl"))
	slot0.breakoutListPanel = slot0._tf:Find("frame/breakout")
	slot0.upgradePanel = slot0._tf:Find("frame/upgrade")
	slot0.inDevelopmentPanel = slot0._tf:Find("frame/dev")
	slot0.inDevelopmentIcon = slot0.inDevelopmentPanel:Find("item/icon"):GetComponent(typeof(Image))
	slot0.inDevelopmentName = slot0.inDevelopmentPanel:Find("item/name"):GetComponent(typeof(Text))
	slot0.inDevelopmentLevel1Txt = slot0.inDevelopmentPanel:Find("level1/Text"):GetComponent(typeof(Text))
	slot0.inDevelopmentLevel2Txt = slot0.inDevelopmentPanel:Find("level2/Text"):GetComponent(typeof(Text))
	slot0.inDevelopmentLevel1Desc = slot0.inDevelopmentPanel:Find("level1/level/Text"):GetComponent(typeof(Text))
	slot0.inDevelopmentLevel2Desc = slot0.inDevelopmentPanel:Find("level2/level/Text"):GetComponent(typeof(Text))
	slot0.inDevelopmentProgress = slot0.inDevelopmentPanel:Find("progress/bar")
	slot0.inDevelopmentProgressTxt = slot0.inDevelopmentPanel:Find("progress/Text"):GetComponent(typeof(Text))
	slot0.donateBtn = slot0.inDevelopmentPanel:Find("skin_btn")
	slot0.cancelBtn = slot0.inDevelopmentPanel:Find("cancel_btn")

	setText(slot0.inDevelopmentPanel:Find("level1/level/label"), i18n("guild_tech_label_max_level"))
	setText(slot0.inDevelopmentPanel:Find("level2/level/label"), i18n("guild_tech_label_max_level"))
	setText(slot0.inDevelopmentPanel:Find("progress/title/Text"), i18n("guild_tech_label_dev_progress"))
	setText(slot0.inDevelopmentPanel:Find("progress/title/label"), i18n("guild_tech_label_condition"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1.frame, {
		pbList = {
			slot0_1.frame
		},
		overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
	})
	setActive(slot0_1._tf, true)
	onToggle(slot0_1, slot0_1.toggle, function (slot0)
		if slot0 then
			slot0_1:UpdateBreakOutList()
		else
			slot0_1:UpdateUpgradeList()
		end

		setActive(slot0_1.toggle:Find("on"), slot0)
		setActive(slot0_1.toggle:Find("off"), not slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.donateBtn, function ()
		slot0_1:emit(GuildTechnologyMediator.ON_OPEN_OFFICE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Switch2BreakOutList()
	end, SFX_PANEL)
end

slot0_0.SetUp = function(slot0, slot1)
	slot0:Update(slot1)
	triggerToggle(slot0.toggle, false)
end

slot0_0.Update = function(slot0, slot1)
	slot0.guildVO = slot1
	slot0.technologyVOs = slot0.guildVO:getTechnologys()
	slot0.technologyGroupVOs = slot0.guildVO:getTechnologyGroups()
	slot0.activityGroup = _.detect(slot0.technologyGroupVOs, function (slot0)
		return slot0:GetState() == GuildTechnologyGroup.STATE_START
	end)
	slot0.isAdmin = GuildMember.IsAdministrator(slot1:getSelfDuty())
end

slot0_0.Flush = function(slot0)
	if slot0_0.PAGE_DEV == slot0.page then
		slot0:InitBreakOutList()
	elseif slot0_0.PAGE_UPGRADE == slot0.page then
		slot0:UpdateUpgradeList()
	elseif slot0_0.PAGE_DEV_ITEM == slot0.page then
		slot0:InitDevingItem()
	end
end

slot0_0.UpdateUpgradeList = function(slot0_1)
	table.sort(slot0_1.technologyVOs, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0_1.upgradeList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			GuildTechnologyCard.New(slot2:Find("content"), slot0_1):Update(slot0_1.technologyVOs[slot1 + 1], slot0_1.activityGroup)
			setActive(slot2:Find("back"), false)
		end
	end)
	slot0_1.upgradeList:align(#slot0_1.technologyVOs)
	setActive(slot0_1.upgradePanel, true)
	setActive(slot0_1.inDevelopmentPanel, false)
	setActive(slot0_1.breakoutListPanel, false)

	slot0_1.page = slot0_0.PAGE_UPGRADE
end

slot0_0.UpdateBreakOutList = function(slot0)
	if slot0.activityGroup then
		slot0:InitDevingItem()
	else
		slot0:InitBreakOutList()
	end

	setActive(slot0.upgradePanel, false)
	setActive(slot0.inDevelopmentPanel, slot0.activityGroup)
	setActive(slot0.breakoutListPanel, not slot0.activityGroup)
end

slot0_0.Switch2BreakOutList = function(slot0)
	setActive(slot0.upgradePanel, false)
	setActive(slot0.inDevelopmentPanel, false)
	setActive(slot0.breakoutListPanel, true)
	slot0:InitBreakOutList(true)
end

slot0_0.InitBreakOutList = function(slot0_1, slot1_1)
	table.sort(slot0_1.technologyGroupVOs, function (slot0, slot1)
		return slot0.pid < slot1.pid
	end)
	slot0_1.breakOutList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.technologyGroupVOs[slot1 + 1]
			slot4 = GuildTechnologyGroupCard.New(slot2:Find("content"), slot0_1)

			slot4:Update(slot3, slot0_1.activityGroup, slot0_1.isAdmin)

			slot5 = slot1_1

			if slot5 then
				slot5 = slot0_1.activityGroup
				slot5 = slot5 and slot0_1.activityGroup.id == slot3.id
			end

			setActive(slot4._tf, not slot5)
			setActive(slot2:Find("back"), slot5)

			if slot5 then
				onButton(slot0_1, slot2:Find("back"), function ()
					slot0_1:UpdateBreakOutList()
				end, SFX_PANEL)
				slot2:SetAsFirstSibling()
			end
		end
	end)
	slot0_1.breakOutList:align(#slot0_1.technologyGroupVOs)

	slot0_1.page = slot0_0.PAGE_DEV
end

slot0_0.InitDevingItem = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot1 = slot0.activityGroup
	slot0.inDevelopmentIcon.sprite = GetSpriteFromAtlas("GuildTechnology", slot1.id)
	slot0.inDevelopmentName.text = slot1:getConfig("name")
	slot3 = slot1:bindConfigTable()
	slot4 = slot3[slot1.pid].next_tech
	slot5, slot6, slot7, slot8, slot9, slot10 = nil

	if slot4 ~= 0 then
		slot5 = slot1:GetLevel()
		slot11 = slot3[slot4]
		slot6 = slot11.level
		slot7 = GuildConst.GET_TECHNOLOGY_DESC(slot1:getConfig("effect_args"), slot1:getConfig("num"))
		slot8 = GuildConst.GET_TECHNOLOGY_DESC(slot11.effect_args, slot11.num)
		slot9 = slot1:GetProgress()
		slot10 = slot1:GetTargetProgress()
	else
		slot5 = slot1:GetLevel()
		slot6 = "MAX"
		slot7 = GuildConst.GET_TECHNOLOGY_DESC(slot1:getConfig("effect_args"), slot1:getConfig("num"))
		slot8 = ""
		slot9 = 1
		slot10 = 1
	end

	slot0.inDevelopmentLevel1Txt.text = slot7
	slot0.inDevelopmentLevel1Desc.text = "Lv" .. slot5
	slot0.inDevelopmentLevel2Desc.text = "Lv" .. slot6
	slot0.inDevelopmentLevel2Txt.text = slot8

	setFillAmount(slot0.inDevelopmentProgress, slot9 / slot10)

	slot0.inDevelopmentProgressTxt.text = slot9 .. "/" .. slot10
	slot0.page = slot0_0.PAGE_DEV_ITEM
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.frame, slot0._tf)
end

return slot0_0
