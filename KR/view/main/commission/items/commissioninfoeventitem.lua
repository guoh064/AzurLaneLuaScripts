local slot0_0
slot0_0 = class("CommissionInfoEventItem", import(".CommissionInfoItem"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.lockTF = slot0._tf:Find("lock")

	setActive(slot0.lockTF, false)
	setText(slot0.lockTF:Find("Text"), i18n("commission_label_unlock_event_tip"))
end

slot0_0.CanOpen = function(slot0)
	return getProxy(PlayerProxy):getData().level >= 12
end

slot0_0.Init = function(slot0)
	local slot1
	slot1 = slot0:CanOpen()

	setActive(slot0.lockTF, not slot1)
	setGray(slot0.toggle, not slot1, true)
	setActive(slot0.foldFlag, slot1)
	setActive(slot0.goBtn, slot1)

	slot0.ptBonus = EventPtBonus.New(slot0.toggle:Find("bonusPt"))

	slot0_0.super.Init(slot0)
end

slot0_0.GetList = function(slot0)
	assert(slot0.list, "why ???")
	table.sort(slot0.list, CompareFuncs({
		function (slot0)
			return -slot0:GetState()
		end
	}))

	return slot0.list, 4
end

slot0_0.OnFlush = function(slot0)
	slot0.list, slot3, slot4, slot5 = getProxy(EventProxy):GetEventListForCommossionInfo()
	slot0.finishedCounter.text = slot3
	slot0.ongoingCounter.text = slot4
	slot0.leisureCounter.text = slot5

	setActive(slot0.finishedCounterContainer, slot3 > 0)
	setActive(slot0.ongoingCounterContainer, slot4 > 0)
	setActive(slot0.leisureCounterContainer, slot5 > 0)
	setActive(slot0.goBtn, slot3 == 0)
	setActive(slot0.finishedBtn, slot3 > 0)
end

slot0_0.UpdateList = function(slot0)
	slot0_0.super.UpdateList(slot0)
	slot0:UpdateActList()
end

slot0_0.UpdateActList = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT)

	if slot1 and not slot1:isEnd() then
		slot2 = getProxy(EventProxy):GetEventByActivityId(slot1.id)

		if slot2 then
			slot3 = cloneTplTo(slot0.uilist.item, slot0.uilist.container)

			slot3:SetAsFirstSibling()
			slot0:UpdateEventInfo(slot3, slot2)
			setActive(slot3:Find("unlock"), true)
			setActive(slot3:Find("lock"), false)
			slot0:UpdateStyle(slot3, true)
		end
	end
end

slot0_0.GetChapterByCount = function(slot0, slot1)
	local slot2
	slot2 = pg.chapter_template

	for slot6, slot7 in pairs(slot2.all) do
		if slot2[slot7].collection_team == slot1 then
			return slot2[slot7]
		end
	end
end

slot0_0.UpdateListItem = function(slot0, slot1, slot2, slot3)
	local slot5, slot6
	slot5 = getProxy(EventProxy).maxFleetNums < slot1

	if slot5 then
		slot6 = slot0:GetChapterByCount(slot1)

		assert(slot6, slot1)

		if getProxy(SettingsProxy):IsMellowStyle() then
			setText(slot3:Find("lock/Text"), i18n("commission_open_tip", slot6.chapter_name))
		else
			setText(slot3:Find("lock/Text"), i18n("commission_no_open") .. "\n" .. i18n("commission_open_tip", slot6.chapter_name))
		end
	else
		slot0:UpdateEventInfo(slot3, slot2)
	end

	setActive(slot3:Find("unlock"), not slot5)
	setActive(slot3:Find("lock"), slot5)
	slot0:UpdateStyle(slot3, false, slot2)
end

slot0_0.UpdateEventInfo = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot2_1 and slot2_1:GetState()
	slot3 = slot3 or EventInfo.StateNone

	if slot3 == EventInfo.StateNone then
		setText(slot1_1:Find("unlock/name_bg/Text"), i18n("commission_idle"))
		onButton(slot0_1, slot1_1:Find("unlock/leisure/go_btn"), function ()
			slot0_1:OnSkip()
		end, SFX_PANEL)
		onButton(slot0_1, slot1_1, function ()
			triggerButton(slot1_1:Find("unlock/leisure/go_btn"))
		end, SFX_PANEL)
	elseif slot3 == EventInfo.StateFinish then
		setText(slot1_1:Find("unlock/name_bg/Text"), slot2_1.template.title)
		onButton(slot0_1, slot1_1:Find("unlock/finished/finish_btn"), function ()
			slot0_1:emit(CommissionInfoMediator.FINISH_EVENT, slot2_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot1_1, function ()
			triggerButton(slot1_1:Find("unlock/finished/finish_btn"))
		end, SFX_PANEL)
	elseif slot3 == EventInfo.StateActive then
		setText(slot1_1:Find("unlock/name_bg/Text"), slot2_1.template.title)
		slot0_1:AddTimer(slot2_1, slot1_1:Find("unlock/ongoging/time"):GetComponent(typeof(Text)))
	end

	setActive(slot1_1:Find("unlock/leisure"), slot3 == EventInfo.StateNone)
	setActive(slot1_1:Find("unlock/ongoging"), slot3 == EventInfo.StateActive)
	setActive(slot1_1:Find("unlock/finished"), slot3 == EventInfo.StateFinish)
end

slot0_0.AddTimer = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot0_1:RemoveTimer(slot1_1)

	slot3_1 = slot1_1.finishTime + 2
	slot0_1.timers[slot1_1.id] = Timer.New(function ()
		local slot0
		slot0 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 <= 0 then
			slot0_1.timers[slot1_1.id]:Stop()

			slot0_1.timers[slot1_1.id] = nil

			slot0_1:OnFlush()
			slot0_1:UpdateList()
		else
			slot2_1.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		end
	end, 1, -1)

	slot0_1.timers[slot1_1.id]:Start()
	slot0_1.timers[slot1_1.id].func()
end

slot0_0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1.id] then
		slot0.timers[slot1.id]:Stop()

		slot0.timers[slot1.id] = nil
	end
end

slot0_0.UpdateStyle = function(slot0, slot1_1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot4 = slot3 and slot3:GetState() or EventInfo.StateNone
	slot5 = "icon_1"
	slot6 = "icon_4"
	slot7 = "icon_3"

	if slot2_1 then
		slot7 = "icon_6"
		slot6 = "icon_6"
		slot5 = "icon_5"
	end

	slot8 = function(slot0, slot1)
		local slot2, slot3
		slot2 = slot1_1:Find(string.format("unlock/%s/icon", slot0))
		slot3 = GetSpriteFromAtlas("ui/commissioninfoui_atlas", slot1)
		slot2.localScale = slot2_1 and Vector3.one or Vector3(1.2, 1.2, 1.2)
		slot2:GetComponent(typeof(Image)).sprite = slot3

		slot2:GetComponent(typeof(Image)):SetNativeSize()
	end

	slot8("leisure", slot5)
	slot8("ongoging", slot6)
	slot8("finished", slot7)

	slot9 = "event_ongoing"

	if slot2_1 then
		slot9 = "event_bg_act"
	end

	if getProxy(SettingsProxy):IsMellowStyle() then
		slot9 = "frame_unlock"
		slot1_1:Find("unlock/ongoging"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/CommissionInfoUI4Mellow_atlas", slot9)
		slot1_1:Find("unlock/finished"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/CommissionInfoUI4Mellow_atlas", slot9)
	else
		slot1_1:Find("unlock/ongoging"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/commissioninfoui_atlas", slot9)
		slot1_1:Find("unlock/finished"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/commissioninfoui_atlas", slot9)
	end

	slot11 = 0.996078431372549
	slot10 = Color.New(slot11, 0.7568627450980392, 0.9725490196078431, 1)
	slot11 = slot2_1 and slot10 or Color.New(0.6039215686274509, 0.7843137254901961, 0.9607843137254902, 1)
	slot1_1:Find("unlock/ongoging/print"):GetComponent(typeof(Image)).color = slot11
	slot1_1:Find("unlock/finished/print"):GetComponent(typeof(Image)).color = slot11

	setActive(slot1_1:Find("unlock/act"), slot4 == EventInfo.StateNone and slot2_1)
end

slot0_0.OnSkip = function(slot0)
	slot0:emit(CommissionInfoMediator.ON_ACTIVE_EVENT)
end

slot0_0.OnFinishAll = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = {}
	slot2_1 = 0

	_.each(slot0_1.list, function (slot0_2)
		if slot0_2:GetState() == EventInfo.StateFinish then
			table.insert(slot1_1, function (slot0)
				slot0_1:emit(CommissionInfoMediator.FINISH_EVENT, slot0_2, slot2_1, slot0)
			end)
		end
	end)

	slot3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT)

	if slot3 and not slot3:isEnd() then
		local slot4_1
		slot4_1 = getProxy(EventProxy):GetEventByActivityId(slot3.id)

		if slot4_1 and slot4_1:GetState() == EventInfo.StateFinish then
			table.insert(slot1_1, function (slot0)
				slot0_1:emit(CommissionInfoMediator.FINISH_EVENT, slot4_1, slot2_1, slot0)
			end)
		end
	end

	slot2_1 = #slot1_1

	seriesAsync(slot1_1)
end

return slot0_0
