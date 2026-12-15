local slot0_0
slot0_0 = class("CommanderCatTalentPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderCatTalentui"
end

slot0_0.OnLoaded = function(slot0)
	slot0.resetFrame = slot0._tf:Find("frame/point/reset_frame")
	slot0.resetTimeTF = slot0._tf:Find("frame/point/reset_frame/reset_time")
	slot0.resetTimeTxt = slot0._tf:Find("frame/point/reset_frame/reset_time/Text"):GetComponent(typeof(Text))
	slot0.resetTimeBtn = slot0._tf:Find("frame/point/reset_frame/reset_btn")
	slot0.pointTxt = slot0._tf:Find("frame/point/usage_frame/point/Text"):GetComponent(typeof(Text))
	slot0.useBtn = slot0._tf:Find("frame/point/usage_frame/use_btn")
	slot0.uilist = UIItemList.New(slot0._tf:Find("frame/talents/content"), slot0._tf:Find("frame/talents/content/talent_tpl"))
	slot0.resetPanel = CommanderResetTalentPage.New(slot0._parentTf, slot0.event, slot0.contextData)
	slot0.usagePanel = CommanderUsageTalentPage.New(slot0._parentTf, slot0.event, slot0.contextData)

	setText(slot0._tf:Find("frame/point/Text"), i18n("commander_level_up_tip"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:RegisterEvent()
	onButton(slot0_1, slot0_1.resetTimeBtn, function ()
		if slot0_1.commanderVO:IsSameTalent() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_reset_talent_is_not_need"))

			return
		end

		if slot0_1.inChapter then
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_battle"))

			return
		end

		if slot0_1.commanderVO:CanReset() then
			slot0_1.resetPanel:ExecuteAction("Show", slot0_1.commanderVO)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_reset_talent_time_no_rearch"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.useBtn, function ()
		if slot0_1.inChapter then
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_battle"))

			return
		end

		if slot0_1.commanderVO:getTalentPoint() > 0 then
			slot0_1.usagePanel:ExecuteAction("Show", slot0_1.commanderVO)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_skill_point_noengough"))
		end
	end, SFX_PANEL)
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(CommanderCatScene.EVENT_FOLD, function (slot0, slot1)
		if slot1 then
			LeanTween.moveX(rtf(slot0_1._tf), 1000, 0.5)
		else
			LeanTween.moveX(rtf(slot0_1._tf), -410, 0.5)
		end
	end)
	slot0_1:bind(CommanderCatScene.EVENT_SELECTED, function (slot0, slot1)
		slot0_1:Flush(slot1)
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:Flush(slot1)
end

slot0_0.Flush = function(slot0, slot1)
	slot0.commanderVO = slot1
	slot0.inChapter = CommanderCatUtil.CommanderInChapter(slot0.commanderVO)

	slot0:RemoveTimer()
	slot0:UpdatePoint()
	slot0:UpdateStyle()
	slot0:UpdateTimer()
	slot0:UpdateTalents()
end

slot0_0.UpdateTalents = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.commanderVO
	slot2_1 = slot1_1:GetDisplayTalents()

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			slot0_1:UpdateTalentCard(slot2, slot3)

			if slot3 then
				setActive(slot2:Find("unlock/lock"), not slot1_1:IsLearnedTalent(slot3.id))
			end
		end
	end)
	slot0_1.uilist:align(CommanderConst.MAX_TELENT_COUNT)
end

slot0_0.UpdateTalentCard = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5
	slot3 = slot1:Find("unlock")
	slot4 = slot1:Find("lock")

	if slot2_1 then
		GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot2_1:getConfig("icon"), "", slot3:Find("icon"))

		slot5 = slot3:Find("tree_btn")

		if slot5 then
			onButton(slot0_1, slot5, function ()
				slot0_1.contextData.treePanel:ExecuteAction("Show", slot2_1)
			end, SFX_PANEL)
		end

		setText(slot3:Find("name_bg/Text"), slot2_1:getConfig("name"))
		setScrollText(slot3:Find("desc/Text"), slot2_1:getConfig("desc"))
	end

	setActive(slot3, slot2_1)

	if slot4 then
		setActive(slot4, not slot2_1)
	end
end

slot0_0.UpdateTimer = function(slot0)
	local slot2, slot3, slot4
	slot1 = slot0.commanderVO
	slot2 = slot1:GetNextResetAbilityTime()
	slot3 = pg.TimeMgr.GetInstance():GetServerTime()
	slot4 = slot1:getPt() > 0 or slot3 < slot2

	setActive(slot0.resetTimeBtn, slot4)
	setActive(slot0.resetTimeTF, slot4)
	slot0:AddTimer()
end

slot0_0.AddTimer = function(slot0_1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1.commanderVO:GetNextResetAbilityTime()
	slot3_1 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot2_1 <= slot3_1 then
		slot0_1.resetTimeTxt.text = i18n("commander_reset_talent")

		setActive(slot0_1.resetTimeTF, false)

		return
	end

	slot0_1.timer = Timer.New(function ()
		local slot0
		slot3_1 = pg.TimeMgr.GetInstance():GetServerTime()
		slot0 = slot2_1 - slot3_1

		if slot0 > 0 then
			slot0_1.resetTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		else
			slot0_1.resetTimeTxt.text = i18n("commander_reset_talent")

			setActive(slot0_1.resetTimeTF, false)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.UpdatePoint = function(slot0)
	slot0.pointTxt.text = slot0.commanderVO:getTalentPoint()
end

slot0_0.UpdateStyle = function(slot0)
	setActive(slot0.resetFrame, not slot0.commanderVO:IsRegularTalent())
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.CanBack = function(slot0)
	if slot0.usagePanel and slot0.usagePanel:GetLoaded() and slot0.usagePanel.CanBack and not slot0.usagePanel:CanBack() then
		return false
	end

	if slot0.usagePanel and slot0.usagePanel:GetLoaded() and slot0.usagePanel:isShowing() then
		slot0.usagePanel:Hide()

		return false
	end

	if slot0.resetPanel and slot0.resetPanel:GetLoaded() and slot0.resetPanel:isShowing() then
		slot0.resetPanel:Hide()

		return false
	end

	return true
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveTimer()

	if slot0.usagePanel then
		slot0.usagePanel:Destroy()

		slot0.usagePanel = nil
	end

	if slot0.resetPanel then
		slot0.resetPanel:Destroy()

		slot0.resetPanel = nil
	end
end

return slot0_0
