local slot0_0
slot0_0 = class("CommanderUsageTalentPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderCatUsageTalentUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.usageList = UIItemList.New(slot0._tf:Find("bg/frame/bg/talents/content"), slot0._tf:Find("bg/frame/bg/talents/content/talent"))
	slot0.usageCancelBtn = slot0._tf:Find("bg/frame/cancel_btn")
	slot0.usageConfirmBtn = slot0._tf:Find("bg/frame/confirm_btn")
	slot0.usageConfirmUpgrade = slot0._tf:Find("bg/frame/confirm_btn/upgrade")
	slot0.usageConfirmILearned = slot0._tf:Find("bg/frame/confirm_btn/learned")
	slot0.usageTalent = slot0._tf:Find("bg/frame/bg/talent")
	slot0.usageCostIconTF = slot0._tf:Find("bg/frame/consume/Image")
	slot0.usageCostTxtTF = slot0._tf:Find("bg/frame/consume/Text")
	slot0.usageCostTxt = slot0.usageCostTxtTF:GetComponent(typeof(Text))
	slot0.usageCloseBtn = slot0._tf:Find("bg/frame/close_btn")
	slot0.replacePage = CommanderReplaceTalentPage.New(slot0._parentTf.parent, slot0.event)

	setText(slot0._tf:Find("bg/frame/bg/title/Text"), i18n("commander_choice_talent_1"))
	setText(slot0._tf:Find("bg/frame/bg/talents/title/Text"), i18n("commander_choice_talent_2"))
	setText(slot0._tf:Find("bg/frame/consume/label"), i18n("word_consume"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:RegisterEvent()
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.usageCancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.usageCloseBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.usageConfirmBtn, function ()
		local slot0
		slot0 = slot0_1.commanderVO

		if slot0_1.talent and slot0:fullTalentCnt() and not slot0:hasTalent(slot0_1.talent) then
			slot0_1.replacePage:ExecuteAction("Show", slot0, slot0_1.talent)
		elseif slot0_1.talent then
			slot0_1:emit(CommanderCatMediator.LEARN_TALENT, slot0.id, slot0_1.talent.id, 0)
		end
	end, SFX_PANEL)
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(CommanderCatScene.MSG_FETCH_TALENT_LIST, function (slot0)
		if slot0_1.commanderVO then
			slot0_1:Flush(getProxy(CommanderProxy):getCommanderById(slot0_1.commanderVO.id))
		end
	end)
	slot0_1:bind(CommanderCatScene.MSG_LEARN_TALENT, function (slot0)
		local slot1
		if slot0_1.commanderVO then
			slot1 = getProxy(CommanderProxy):getCommanderById(slot0_1.commanderVO.id)

			if slot1:getTalentPoint() <= 0 then
				slot0_1:Hide()

				return
			end

			slot0_1:Flush(slot1)
		end
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0._tf:SetAsLastSibling()
	slot0:Flush(slot1)
	slot0:UpdateStyle()
end

slot0_0.Flush = function(slot0, slot1)
	local slot2
	slot0.commanderVO = slot1
	slot2 = slot1:getNotLearnedList()

	if not slot2 or #slot2 == 0 then
		slot0:FetchList()
	else
		slot0:UpdateList()
	end
end

slot0_0.UpdateStyle = function(slot0)
	setActive(slot0.usageCostIconTF, false)
	setActive(slot0.usageCostTxtTF, false)
end

slot0_0.FetchList = function(slot0)
	slot0:emit(CommanderCatMediator.FETCH_NOT_LEARNED_TALENT, slot0.commanderVO.id)
end

slot0_0.UpdateList = function(slot0_1)
	local slot2_1
	slot2_1 = slot0_1.commanderVO:getNotLearnedList()

	slot0_1.usageList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCard(slot2_1[slot1 + 1], slot2)

			if slot1 == 0 then
				triggerToggle(slot2, true)
			end
		end
	end)
	slot0_1.usageList:align(#slot2_1)
end

slot0_0.UpdateCard = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = slot0_1.commanderVO

	setActive(slot2:Find("up"), slot3_1:hasTalent(slot1_1))
	GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot1_1:getConfig("icon"), "", slot2)
	onToggle(slot0_1, slot2, function (slot0)
		local slot1
		if slot0 and (not slot0_1.talent or slot0_1.talent.id ~= slot1_1.id) then
			slot0_1.talent = slot1_1

			slot0_1:UpdateTalentCard(slot0_1.usageTalent, slot1_1)

			slot1 = slot1_1:getConfig("cost")

			setActive(slot0_1.usageCostIconTF, slot1 > 0)
			setActive(slot0_1.usageCostTxtTF, slot1 > 0)

			slot0_1.usageCostTxt.text = slot1

			setActive(slot0_1.usageConfirmUpgrade, slot3_1:hasTalent(slot1_1))
			setActive(slot0_1.usageConfirmILearned, not slot3_1:hasTalent(slot1_1))
		end
	end, SFX_PANEL)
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

slot0_0.CanBack = function(slot0)
	if slot0.replacePage and slot0.replacePage:GetLoaded() and slot0.replacePage:isShowing() then
		slot0.replacePage:Hide()

		return false
	end

	return true
end

slot0_0.OnDestroy = function(slot0)
	if slot0.replacePage then
		slot0.replacePage:Destroy()

		slot0.replacePage = nil
	end
end

return slot0_0
