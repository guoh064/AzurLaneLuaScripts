local slot0_0
slot0_0 = class("LinerLogEventPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "LinerLogEventPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.leftTF = slot0._tf:Find("left")
	slot0.rightTF = slot0._tf:Find("right")
	slot0.togglesTF = slot0._tf:Find("toggles")
	slot0.anim = slot0._tf:Find("content"):GetComponent(typeof(Animation))
	slot1 = slot0._tf:Find("content/view/content")
	slot5 = "3"
	slot0.itemTFs = {
		slot1:Find("1"),
		slot1:Find("2"),
		slot1:Find(slot5)
	}

	for slot5, slot6 in pairs(slot0.itemTFs) do
		slot6:Find("empty"):GetComponent(typeof(Image)):SetNativeSize()
	end

	slot0.eventIconTF = slot0._tf:Find("content/title/Image")
	slot0.awardTF = slot0._tf:Find("award/mask/IconTpl")
	slot0.awardDesc = slot0._tf:Find("award/Text")
	slot0.goBtn = slot0._tf:Find("award/go")
	slot0.getBtn = slot0._tf:Find("award/get")
	slot0.gotTF = slot0._tf:Find("award/got")

	setText(slot0._tf:Find("award/got/title"), i18n("liner_event_award_tip3"))

	slot0.conclusionDesc = slot0._tf:Find("award/got/Text")
end

slot0_0.OnInit = function(slot0_1)
	local slot4, slot5
	slot0_1:UpdateActivity()
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(LinerLogBookMediator.ON_START_REASONING, slot0_1.activity.id, slot0_1.curIdx)
	end, SFX_CONFIRM)

	slot4 = function()
		slot0_1:emit(LinerLogBookMediator.ON_CLOSE)
	end

	slot5 = SFX_CONFIRM

	onButton(slot0_1, slot0_1.goBtn, slot4, slot5)

	slot0_1.groupIds = slot0_1.activity:GetEventGroupIds()
	slot0_1.groups = {}

	for slot4, slot5 in ipairs(slot0_1.groupIds) do
		slot0_1.groups[slot4] = LinerEventGroup.New(slot5)
	end

	slot0_1.toggleUIList = UIItemList.New(slot0_1.togglesTF, slot0_1.togglesTF:Find("tpl"))

	slot0_1.toggleUIList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventInit then
			local slot3_2
			slot3_2 = slot1 + 1
			slot2.name = slot3_2
			slot4 = i18n("liner_log_event_group_title" .. slot3_2)

			setText(slot2:Find("Text"), slot4)
			setText(slot2:Find("selected/Text"), slot4)

			if slot3_2 > 1 then
				slot5 = slot0_1:IsFinishWithGroupIdx(slot3_2 - 1)

				SetCompomentEnabled(slot2, typeof(Toggle), slot5)
				setActive(slot2:Find("lock"), not slot5)

				if not slot5 then
					setActive(slot2:Find("selected"), false)
				end
			end

			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					if slot0_1.curIdx and slot0_1.curIdx == slot3_2 then
						return
					end

					slot0_1.curIdx = slot3_2

					slot0_1:FlushPage()
				end
			end, SFX_CONFIRM)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("tip"), slot0_0.IsTipWithGroupId(slot0_1.activity, slot0_1.groups[slot1 + 1].id))
		end
	end)
	slot0_1.toggleUIList:align(#slot0_1.groupIds)
	triggerToggle(slot0_1.toggleUIList.container:Find("1"), true)
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1 or getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LINER)

	assert(slot0.activity and not slot0.activity:isEnd(), "not exist liner act, type: " .. ActivityConst.ACTIVITY_TYPE_LINER)

	slot0.finishEventIds = slot0.activity:GetFinishEventIds()
end

slot0_0.FlushPage = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot12, slot3_1
	slot0_1.anim:Play()
	slot0_1.toggleUIList:align(#slot0_1.groupIds)

	slot7 = slot0_1.curIdx
	slot6 = slot0_1.groups[slot7].id

	setImageSprite(slot0_1.eventIconTF, GetSpriteFromAtlas("ui/linermainui_atlas", "event_title" .. slot6), true)

	slot1 = false
	slot2 = slot0_1.groups[slot0_1.curIdx]:GetIds()

	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot0_1.itemTFs[slot6]

		setActive(slot8, true)

		slot10 = slot8:Find("desc")
		slot11 = slot0_1.groups[slot0_1.curIdx]:GetEvent(slot7)
		slot12 = table.contains(slot0_1.finishEventIds, slot7)

		setText(slot8:Find("name/Text"), slot12 and slot11:GetTitle() or i18n("liner_event_title" .. slot6))

		if not slot12 then
			slot1 = true
		end

		setImageSprite(slot8:Find("icon"), GetSpriteFromAtlas("ui/linermainui_atlas", slot12 and "clue" .. slot7 or "empty" .. slot6), true)
		setText(slot10, slot12 and slot11:GetLogDesc() or "")
		setActive(slot8:Find("empty"), not slot12)
	end

	for slot6 = #slot2 + 1, #slot0_1.itemTFs do
		setActive(slot0_1.itemTFs[slot6], false)
	end

	slot3_1 = slot0_1.groups[slot0_1.curIdx]:GetDrop()

	updateDrop(slot0_1.awardTF, slot3_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot4 = slot0_1.activity:IsGotEventAward(slot0_1.curIdx)
	slot5 = not slot4 and not slot1

	setActive(slot0_1.goBtn, not slot4 and not slot5)
	setActive(slot0_1.getBtn, slot5)
	setActive(slot0_1.gotTF, slot4)
	setActive(slot0_1.awardTF:Find("mask"), slot4)
	setText(slot0_1.awardDesc, slot5 and i18n("liner_event_award_tip2") or i18n("liner_event_award_tip1"))
	setActive(slot0_1.awardDesc, not slot4)

	if slot4 then
		setText(slot0_1.conclusionDesc, slot0_1.groups[slot0_1.curIdx]:GetConclusions()[slot0_1.activity:GetEventAwardFlag(slot0_1.curIdx)])
	end

	slot0_1:Show()
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.IsFinishWithGroupIdx = function(slot0_1, slot1)
	local slot3
	slot3 = slot0_1.groups[slot1]

	return underscore.all(slot3:GetIds(), function (slot0)
		return table.contains(slot0_1.finishEventIds, slot0)
	end)
end

slot0_0.IsTipWithGroupId = function(slot0, slot1)
	local slot3_1
	if slot0:IsGotEventAward(table.indexof(slot0:GetEventGroupIds(), slot1)) then
		return false
	end

	slot3_1 = slot0:GetFinishEventIds()

	return underscore.all(pg.activity_liner_event_group[slot1].ids, function (slot0)
		return table.contains(slot3_1, slot0)
	end)
end

slot0_0.IsTip = function()
	local slot0_1
	slot0_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LINER)

	assert(slot0_1 and not slot0_1:isEnd(), "not exist liner act, type: " .. ActivityConst.ACTIVITY_TYPE_LINER)

	return underscore.any(slot0_1:GetEventGroupIds(), function (slot0)
		return slot0_0.IsTipWithGroupId(slot0_1, slot0)
	end)
end

slot0_0.IsUnlcok = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LINER)

	assert(slot0 and not slot0:isEnd(), "not exist liner act, type: " .. ActivityConst.ACTIVITY_TYPE_LINER)

	return slot0:GetCurIdx() > 7
end

return slot0_0
