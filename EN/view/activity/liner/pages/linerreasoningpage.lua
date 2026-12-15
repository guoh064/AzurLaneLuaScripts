slot0 = class("LinerReasoningPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "LinerReasoningPage"
end

slot0.OnLoaded = function(slot0)
	slot0.titleTF = slot0._tf:Find("clues/title")

	setText(slot0.titleTF, i18n("liner_event_reasoning_title"))

	slot0.eventNameTF = slot0._tf:Find("clues/name")
	slot0.cluesTF = slot0._tf:Find("clues/content")
	slot0.optionsTF = slot0._tf:Find("options")

	slot0._tf:Find("clues/reasoning_title"):GetComponent(typeof(Image)):SetNativeSize()
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("mask"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1.cluesTF
	slot0_1.cluesUIList = UIItemList.New(slot0_1.cluesTF, slot3:Find("tpl"))
	slot1 = slot0_1.cluesUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			slot4 = slot0_1.clues[slot1 + 1]

			setText(slot2:Find("index/Text"), slot4:GetTitle())
			setText(slot2:Find("Text"), slot4:GetReasoningDesc())
		end
	end)

	slot3 = slot0_1.optionsTF
	slot0_1.optionsUIList = UIItemList.New(slot0_1.optionsTF, slot3:Find("tpl"))
	slot1 = slot0_1.optionsUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1 + 1

			setText(slot2:Find("Text"), slot0_1.options[slot3_2])
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(LinerLogBookMediator.GET_EVENT_AWARD, slot0_1.actId, slot0_1.groupIdx, slot3_2, slot0_1.eventGroup:GetDrop())
				slot0_1:Hide()
			end, SFX_CONFIRM)
		end
	end)
end

slot0.ShowOptions = function(slot0_1, slot1, slot2)
	local slot4
	slot0_1.actId = slot1
	slot0_1.groupIdx = slot2
	slot0_1.eventGroup = LinerEventGroup.New(pg.activity_template[slot0_1.actId].config_data[3][slot0_1.groupIdx])

	setText(slot0_1.eventNameTF, slot0_1.eventGroup:GetTitle())

	slot0_1.clues = slot0_1.eventGroup:GetEventList()
	slot0_1.options = slot0_1.eventGroup:GetConclusions()

	slot0_1.cluesUIList:align(#slot0_1.clues)
	slot0_1:Show()

	slot4 = {}

	for slot8_1 = 1, #slot0_1.options do
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				slot0_1.optionsUIList:align(slot8_1)
				slot0_2()
			end, 0.066, nil)
		end)
	end

	seriesAsync(slot4, function ()
	end)
end

slot0.OnDestroy = function(slot0)
end

return slot0
