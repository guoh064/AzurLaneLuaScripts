local slot0_0
slot0_0 = class("CommanderReplaceTalentPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderCatReplaceTalentUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.replaceList = UIItemList.New(slot0._tf:Find("bg/frame/bg/talents/content"), slot0._tf:Find("bg/frame/bg/talents/content/talent"))
	slot0.replaceTargetTF = slot0._tf:Find("bg/frame/bg/talent")
	slot0.replaceTalent = slot0._tf:Find("bg/frame/bg/replace")
	slot0.replaceCloseBtn = slot0._tf:Find("bg/frame/close_btn")
	slot0.replaceCancelBtn = slot0._tf:Find("bg/frame/cancel_btn")
	slot0.confirmBtn = slot0._tf:Find("bg/frame/confirm_btn")

	setActive(slot0._tf:Find("bg/frame/consume"), false)
	setText(slot0._tf:Find("bg/frame/bg/title/Text"), i18n("commander_choice_talent_3"))
	setText(slot0._tf:Find("bg/frame/bg/talents/title/Text"), i18n("commander_choice_talent_2"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.replaceCloseBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.replaceCancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)
	slot0._tf:SetAsLastSibling()

	slot0.commander = slot1

	slot0:UpdateTalents(slot2, nil)
	slot0:UpdateList(slot2)
end

slot0_0.UpdateList = function(slot0_1, slot1_1)
	local slot3_1
	slot3_1 = slot0_1.commander:getTalents()

	slot0_1.replaceList:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			onButton(slot0_1, slot2_2, function ()
				if slot0_1.prevToggle ~= slot2_2 then
					slot0_1:UpdateTalents(slot1_1, slot3_2)

					if slot0_1.prevToggle then
						setActive(slot0_1.prevToggle:Find("mark"), false)
					end

					slot0_1.prevToggle = slot2_2

					setActive(slot2_2:Find("mark"), true)
				end
			end, SFX_PANEL)
			GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot3_2:getConfig("icon"), "", slot2_2)
		end
	end)
	slot0_1.replaceList:align(#slot3_1)
end

slot0_0.UpdateTalents = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot0_1.commander

	slot0_1:UpdateTalentCard(slot0_1.replaceTargetTF, slot1_1)
	slot0_1:UpdateTalentCard(slot0_1.replaceTalent, slot2_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		if slot2_1 and slot1_1 and slot3_1 then
			if slot2_1:getConfig("worth") > 1 then
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("commander_ability_replace_warning"),
					onYes = function ()
						slot0_1:emit(CommanderCatMediator.LEARN_TALENT, slot3_1.id, slot1_1.id, slot2_1.id)
						slot0_1:Hide()
					end
				})
			else
				slot0_1:emit(CommanderCatMediator.LEARN_TALENT, slot3_1.id, slot1_1.id, slot2_1.id)
				slot0_1:Hide()
			end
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

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.prevToggle then
		setActive(slot0.prevToggle:Find("mark"), false)

		slot0.prevToggle = nil
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
