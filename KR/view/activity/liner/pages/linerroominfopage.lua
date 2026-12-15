local slot0_0
slot0_0 = class("LinerRoomInfoPage", import("view.base.BaseSubView"))
slot0_0.TYPEWRITE_SPEED = 0.03
slot0_0.TYPE_EXPLORE = 1
slot0_0.TYPE_EVENT = 2
slot0_0.MODE_EVENT_DESC = 1
slot0_0.MODE_OPTION_DESC = 2
slot0_0.MODE_ROOM_DESC = 3
slot0_0.TIME_DIFF_LIST = {
	1,
	2,
	3,
	4,
	5,
	6,
	12,
	13,
	14
}
slot0_0.ICON_LIST = {
	2,
	5,
	6,
	12,
	13,
	14
}

slot0_0.getUIName = function(slot0)
	return "LinerRoomInfoPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.dotTF = slot0._tf:Find("frame/bottom/name/Image")
	slot0.nameTF = slot0._tf:Find("frame/bottom/name/Text")
	slot0.iconTF = slot0._tf:Find("frame/bottom/icon/mask/Image")
	slot0.descTF = slot0._tf:Find("frame/bottom/Text")
	slot0.nextTF = slot0._tf:Find("frame/bottom/next")
	slot0.typewrite = GetComponent(slot0.descTF, typeof(Typewriter))

	slot0.typewrite:setSpeed(slot0_0.TYPEWRITE_SPEED)

	slot0.optionsTF = slot0._tf:Find("frame/options")
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("mask"), function ()
		slot0_1:OnClick()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/bottom"), function ()
		slot0_1:OnClick()
	end, SFX_PANEL)

	slot0_1.typewrite.endFunc = function()
		if slot0_1.curIndex == #slot0_1.descList then
			switch(slot0_1.mode, {
				[slot0_0.MODE_EVENT_DESC] = function ()
					setActive(slot0_1.optionsTF, true)
					slot0_1:ShowOptionsAnim()
				end,
				[slot0_0.MODE_OPTION_DESC] = function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("liner_event_get_tip", slot0_1.eventName))
				end,
				[slot0_0.MODE_ROOM_DESC] = function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("liner_room_get_tip", slot0_1.room:GetName()))
				end
			})
		end

		slot0_1.isWriting = false
		slot0_1.curIndex = slot0_1.curIndex + 1
	end

	slot3 = slot0_1.optionsTF
	slot0_1.optionsUIList = UIItemList.New(slot0_1.optionsTF, slot3:Find("tpl"))
	slot1 = slot0_1.optionsUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot1 + 1
			slot4_2 = slot0_1.events[slot3_2]

			setText(slot2:Find("Text"), slot4_2:GetOptionName())
			onButton(slot0_1, slot2, function ()
				if table.contains(slot0_1.finishEventIds, slot4_2.id) then
					return
				end

				slot0_1.isClickEvent = true

				slot0_1:emit(LinerMediator.CLICK_EVENT, {
					actId = slot0_1.activity.id,
					roomId = slot0_1.room.id,
					eventId = slot4_2.id,
					callback = function ()
						slot0_1.eventName = slot4_2:GetTitle()

						slot0_1:SetContent(slot4_2:GetOptionDisplay(), slot0_0.MODE_OPTION_DESC)
						table.insert(slot0_1.finishEventIds, slot4_2.id)
						table.remove(slot0_1.events, slot3_2)
						slot0_1.optionsUIList:align(#slot0_1.events)
					end
				})
			end, SFX_CONFIRM)
		end
	end)
end

slot0_0.ShowInfo = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot6
	slot0_1.activity = slot1
	slot0_1.curTime = slot0_1.activity:GetCurTime()
	slot0_1.room = LinerRoom.New(slot2)
	slot0_1.callback = slot3

	setText(slot0_1.nameTF, slot0_1.room:GetName())

	slot4 = tostring(slot2)

	setLocalScale(slot0_1.iconTF, {
		x = 0.7,
		y = 0.7
	})

	if table.contains(slot0_0.TIME_DIFF_LIST, slot2) then
		slot4 = slot4 .. "_" .. slot0_1.curTime:GetBgType()
	end

	if table.contains(slot0_0.ICON_LIST, slot2) then
		slot4 = "icon_" .. slot4

		setLocalScale(slot0_1.iconTF, {
			x = 1,
			y = 1
		})
	end

	setImageSprite(slot0_1.iconTF, GetSpriteFromAtlas("ui/linermainui_atlas", slot4), true)

	slot6 = slot0_1.curTime:GetType()

	switch(slot6, {
		[LinerTime.TYPE.EXPLORE] = function ()
			slot0_1:ShowRoomInfos()
		end,
		[LinerTime.TYPE.EVENT] = function ()
			slot0_1:ShowEventInfos()
		end
	})
	slot0_1:Show()
end

slot0_0.ShowRoomInfos = function(slot0)
	setImageColor(slot0.dotTF, Color.NewHex("FE9400"))
	setActive(slot0.optionsTF, false)
	slot0:emit(LinerMediator.CLICK_ROOM, slot0.activity.id, slot0.room.id)
	slot0:SetContent(slot0.room:GetDescList(), slot0_0.MODE_ROOM_DESC)
end

slot0_0.ShowEventInfos = function(slot0)
	local slot1
	setImageColor(slot0.dotTF, Color.NewHex("4E5BFF"))

	slot1 = ""
	slot0.events = {}
	slot0.finishEventIds = slot0.activity:GetCurEventInfo()[slot0.room.id] or {}

	for slot5, slot6 in ipairs(slot0.curTime:GetParamInfo()) do
		if slot6[1] == slot0.room.id then
			slot1 = HXSet.hxLan(slot6[3])

			for slot10, slot11 in ipairs(slot6[4]) do
				if not table.contains(slot0.finishEventIds, slot11) then
					table.insert(slot0.events, LinerEvent.New(slot11))
				end
			end
		end
	end

	slot0:SetContent({
		slot1
	}, slot0_0.MODE_EVENT_DESC)
	setActive(slot0.optionsTF, false)
end

slot0_0.ShowOptionsAnim = function(slot0_1)
	local slot1
	slot1 = {}

	for slot5 = 1, #slot0_1.events do
		table.insert(slot1, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				slot0_1.optionsUIList:align(#slot0_1.events)
				slot0_2()
			end, 0.066, nil)
		end)
	end

	seriesAsync(slot1, function ()
	end)
end

slot0_0.SetContent = function(slot0, slot1, slot2)
	slot0.mode = slot2
	slot0.curIndex = 1
	slot0.descList = slot1

	slot0:SetOnePage()
end

slot0_0.SetOnePage = function(slot0)
	slot0.isWriting = true

	setActive(slot0.nextTF, slot0.curIndex < #slot0.descList)
	setText(slot0.descTF, slot0.descList[slot0.curIndex])
	slot0.typewrite:Play()
end

slot0_0.OnClick = function(slot0)
	if slot0.isWriting then
		return
	end

	if slot0.curIndex <= #slot0.descList then
		slot0:SetOnePage()

		return
	end

	if slot0.events and #slot0.events > 0 then
		return
	end

	slot0:Hide()

	if slot0.callback and (slot0.isClickEvent or slot0.curTime:GetType() == LinerTime.TYPE.EXPLORE) then
		slot0.callback()

		slot0.callback = nil
		slot0.isClickEvent = nil
	end
end

return slot0_0
