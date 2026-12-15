local slot0_0, slot1_0, slot2_0
slot0_0 = class("EducateNewsLayer", import(".base.EducateBaseUI"))
slot1_0 = {
	[EducateSpecialEvent.TAG_ING] = "5ACEFE",
	[EducateSpecialEvent.TAG_COMING] = "CB99FF",
	[EducateSpecialEvent.TAG_END] = "7C7E81"
}
slot2_0 = {
	[EducateSpecialEvent.TAG_ING] = "393A3C",
	[EducateSpecialEvent.TAG_COMING] = "393A3C",
	[EducateSpecialEvent.TAG_END] = "7C7E81"
}

slot0_0.getUIName = function(slot0)
	return "EducateNewsUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	local slot7
	slot0.curTime = getProxy(EducateProxy):GetCurTime()
	slot0.finishEvents = getProxy(EducateProxy):GetEventProxy():GetFinishSpecEventIds()
	slot0.importEvents = {}
	slot0.otherEvents = {}
	slot1 = getProxy(EducateProxy):GetPersonalityId()

	for slot5, slot6 in ipairs(pg.child_event_special.all) do
		slot7 = EducateSpecialEvent.New(slot6)

		if slot7:IsShow() and slot7:InMonth(slot0.curTime.month) and slot7:IsUnlockSite() and slot7:IsMatch(slot1) then
			if slot7:IsImport() then
				table.insert(slot0.importEvents, slot7)
			elseif slot7:IsOther() then
				table.insert(slot0.otherEvents, slot7)
			end
		end
	end
end

slot0_0.findUI = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")
	slot0_1.tplTF = slot0_1.windowTF:Find("tpl")

	setActive(slot0_1.tplTF, false)

	slot0_1.importTF = slot0_1.windowTF:Find("scrollview/view/content/import_news")
	slot0_1.importUIList = UIItemList.New(slot0_1.importTF:Find("list"), slot0_1.tplTF)

	setText(slot0_1.importTF:Find("title/Text"), i18n("child_news_import_title"))
	setText(slot0_1.importTF:Find("empty/Text"), i18n("child_news_import_empty"))

	slot0_1.otherTF = slot0_1.windowTF:Find("scrollview/view/content/other_news")
	slot0_1.otherUIList = UIItemList.New(slot0_1.otherTF:Find("list"), slot0_1.tplTF)

	setText(slot0_1.otherTF:Find("title/Text"), i18n("child_news_other_title"))
	setText(slot0_1.otherTF:Find("empty/Text"), i18n("child_news_other_empty"))
end

slot0_0.addListener = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("anim_root/bg"), function ()
		slot0_1:_close()
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0)
	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 1
	})
	slot0:initNewsList()
	slot0:updateNewsList()
end

slot0_0.initNewsList = function(slot0_1)
	local slot1
	slot1 = slot0_1.importUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateEventItem(slot1, slot2, true)
		end
	end)

	slot1 = slot0_1.otherUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateEventItem(slot1, slot2, false)
		end
	end)
end

slot0_0.updateEventItem = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6_1
	slot4 = slot3 and slot0.importEvents[slot1 + 1]
	slot4 = slot4 or slot0.otherEvents[slot1 + 1]
	slot5 = slot4:GetTag(slot0.finishEvents, slot0.curTime.week)
	slot6_1 = EducateSpecialEvent.TAG2NAME[slot5]

	setImageColor(slot2:Find("block"), Color.NewHex(slot1_0[slot5]))
	setText(slot2:Find("name"), slot4:getConfig("main_desc"))
	setTextColor(slot2:Find("name"), Color.NewHex(slot2_0[slot5]))
	eachChild(slot2:Find("name/tags"), function (slot0)
		setActive(slot0, slot0.name == slot6_1)
	end)
	setText(slot2:Find("time/Text"), slot4:GetTimeDesc())
end

slot0_0.updateNewsList = function(slot0_1)
	local slot1
	slot1 = CompareFuncs({
		function (slot0)
			return slot0:GetTag(slot0_1.finishEvents, slot0_1.curTime.week)
		end,
		function (slot0)
			return slot0.id
		end
	})

	table.sort(slot0_1.importEvents, slot1)
	table.sort(slot0_1.otherEvents, slot1)
	setActive(slot0_1.importTF:Find("empty"), #slot0_1.importEvents <= 0)
	setActive(slot0_1.otherTF:Find("empty"), #slot0_1.otherEvents <= 0)
	slot0_1.importUIList:align(#slot0_1.importEvents)
	slot0_1.otherUIList:align(#slot0_1.otherEvents)
end

slot0_0._close = function(slot0)
	slot0.anim:Play("anim_educate_newsUI_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
