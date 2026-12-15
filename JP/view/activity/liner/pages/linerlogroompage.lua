local slot0_0
slot0_0 = class("LinerLogRoomPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "LinerLogRoomPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.leftTF = slot0._tf:Find("left")
	slot0.rightTF = slot0._tf:Find("right")
	slot0.togglesTF = slot0._tf:Find("toggles")
	slot0.anim = slot0._tf:Find("view"):GetComponent(typeof(Animation))
	slot1 = slot0._tf:Find("view/content")
	slot5 = "4"
	slot0.itemTFs = {
		slot1:Find("1"),
		slot1:Find("2"),
		slot1:Find("3"),
		slot1:Find(slot5)
	}

	for slot5, slot6 in pairs(slot0.itemTFs) do
		slot6:Find("empty"):GetComponent(typeof(Image)):SetNativeSize()
	end

	slot0.awardTF = slot0._tf:Find("award/mask/IconTpl")
	slot0.awardDesc = slot0._tf:Find("award/Text")

	setText(slot0.awardDesc, i18n("liner_room_award_tip"))

	slot0.goBtn = slot0._tf:Find("award/go")
	slot0.getBtn = slot0._tf:Find("award/get")
	slot0.gotTF = slot0._tf:Find("award/got")
end

slot0_0.OnInit = function(slot0_1)
	local slot4, slot5
	slot0_1:UpdateActivity()
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(LinerLogBookMediator.GET_ROOM_AWARD, slot0_1.activity.id, slot0_1.curIdx, slot0_1.groups[slot0_1.curIdx]:GetDrop())
	end, SFX_CONFIRM)

	slot4 = function()
		slot0_1:emit(LinerLogBookMediator.ON_CLOSE)
	end

	slot5 = SFX_CONFIRM

	onButton(slot0_1, slot0_1.goBtn, slot4, slot5)

	slot0_1.groupIds = slot0_1.activity:getConfig("config_data")[2]
	slot0_1.groups = {}

	for slot4, slot5 in ipairs(slot0_1.groupIds) do
		slot0_1.groups[slot4] = LinerRoomGroup.New(slot5)
	end

	slot0_1.toggleUIList = UIItemList.New(slot0_1.togglesTF, slot0_1.togglesTF:Find("tpl"))

	slot0_1.toggleUIList:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventInit then
			local slot3_2
			slot3_2 = slot1 + 1
			slot2.name = slot3_2
			slot4 = "PAGE " .. string.format("%02d", slot3_2)

			setText(slot2:Find("Text"), slot4)
			setText(slot2:Find("selected/Text"), slot4)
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

	slot0.finishRoomIds = slot0.activity:GetExploredRoomIds()
end

slot0_0.FlushPage = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot8, slot10, slot11, slot12, slot3_1
	slot0_1.anim:Play()
	slot0_1.toggleUIList:align(#slot0_1.groupIds)

	slot1 = false
	slot2 = slot0_1.groups[slot0_1.curIdx]:GetIds()

	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot0_1.itemTFs[slot6]

		if slot8 then
			setActive(slot8, true)

			slot10 = slot8:Find("desc")
			slot11 = slot0_1.groups[slot0_1.curIdx]:GetRoom(slot7)

			setText(slot8:Find("name/Text"), slot11:GetName())
			setImageSprite(slot8:Find("icon"), GetSpriteFromAtlas("ui/linermainui_atlas", "area" .. slot7, true))

			slot12 = table.contains(slot0_1.finishRoomIds, slot7)

			if not slot12 then
				slot1 = true
			end

			setText(slot10, slot12 and slot11:GetDesc() or "")
			setActive(slot8:Find("empty"), not slot12)
		end
	end

	for slot6 = #slot2 + 1, #slot0_1.itemTFs do
		setActive(slot0_1.itemTFs[slot6], false)
	end

	slot3_1 = slot0_1.groups[slot0_1.curIdx]:GetDrop()

	updateDrop(slot0_1.awardTF, slot3_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot4 = slot0_1.activity:IsGotRoomAward(slot0_1.curIdx)
	slot5 = not slot4 and not slot1

	setActive(slot0_1.goBtn, not slot4 and not slot5)
	setActive(slot0_1.gotTF, slot4)
	setActive(slot0_1.awardTF:Find("mask"), slot4)
	setActive(slot0_1.getBtn, slot5)
	slot0_1:Show()
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.IsTipWithGroupId = function(slot0, slot1)
	local slot3_1
	if slot0:IsGotRoomAward(table.indexof(slot0:GetRoomGroupIds(), slot1)) then
		return false
	end

	slot3_1 = slot0:GetExploredRoomIds()

	return underscore.all(pg.activity_liner_room_group[slot1].ids, function (slot0)
		return table.contains(slot3_1, slot0)
	end)
end

slot0_0.IsTip = function()
	local slot0_1
	slot0_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LINER)

	assert(slot0_1 and not slot0_1:isEnd(), "not exist liner act, type: " .. ActivityConst.ACTIVITY_TYPE_LINER)

	return underscore.any(slot0_1:GetRoomGroupIds(), function (slot0)
		return slot0_0.IsTipWithGroupId(slot0_1, slot0)
	end)
end

return slot0_0
