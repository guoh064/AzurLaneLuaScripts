local slot0_0, slot1_0, slot2_0
slot0_0 = class("LinerLogBookLayer", import("view.base.BaseUI"))
slot0_0.PAGE_SCHEDULE = 1
slot0_0.PAGE_ROOM = 2
slot0_0.PAGE_EVENT = 3
slot1_0 = {
	"liner_log_schedule_title",
	"liner_log_room_title",
	"liner_log_event_title"
}
slot2_0 = slot0_0.PAGE_SCHEDULE

slot0_0.getUIName = function(slot0)
	return "LinerLogBookUI"
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.anim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.togglesTF = slot0_1._tf:Find("frame/toggles")
	slot1 = slot0_1._tf:Find("frame/pages")
	slot0_1.schedulePage = LinerLogSchedulePage.New(slot1, slot0_1)
	slot0_1.roomPage = LinerLogRoomPage.New(slot1, slot0_1)
	slot0_1.eventPage = LinerLogEventPage.New(slot1, slot0_1)
	slot0_1.pages = {
		[slot0_0.PAGE_SCHEDULE] = slot0_1.schedulePage,
		[slot0_0.PAGE_ROOM] = slot0_1.roomPage,
		[slot0_0.PAGE_EVENT] = slot0_1.eventPage
	}
	slot0_1.reasoningPage = LinerReasoningPage.New(slot0_1._tf:Find("pages"), slot0_1)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("frame/close"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("mask"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	eachChild(slot0_1.togglesTF, function (slot0_2)
		setText(slot0_2:Find("Text"), i18n(slot1_0[tonumber(slot0_2.name)]))
		onButton(slot0_1, slot0_2, function ()
			local slot0
			slot0 = tonumber(slot0_2.name)

			if slot0 == slot0_0.PAGE_EVENT and not LinerLogEventPage.IsUnlcok() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("liner_event_lock"))
			else
				if slot0_1.curPageIdx and slot0_1.curPageIdx == slot0 then
					return
				end

				slot0_1.curPageIdx = slot0

				slot0_1:SwitchPage()
				slot0_2:SetAsLastSibling()
				slot0_1:UpdateToggles()
			end
		end)
	end)
	triggerButton(slot0_1._tf:Find(tostring(slot0_1.contextData.page or slot2_0), slot0_1.togglesTF), true)
	slot0_1:UpdateTips()
end

slot0_0.UpdateToggles = function(slot0_1)
	local slot2
	slot2 = slot0_1.togglesTF

	setActive(slot2:Find("3/lock"), not LinerLogEventPage.IsUnlcok())
	eachChild(slot0_1.togglesTF, function (slot0)
		setActive(slot0:Find("selected"), tonumber(slot0.name) == slot0_1.curPageIdx)
	end)
end

slot0_0.SwitchPage = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		if slot4 == slot0.curPageIdx then
			slot5:ExecuteAction("FlushPage")

			slot0.curPage = slot5
		else
			slot5:ExecuteAction("Hide")
		end
	end
end

slot0_0.UpdateView = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		slot5:ExecuteAction("UpdateActivity")
	end

	slot0.curPage:ExecuteAction("FlushPage")
	slot0:UpdateTips()
end

slot0_0.UpdateTips = function(slot0_1)
	eachChild(slot0_1.togglesTF, function (slot0)
		setActive(slot0:Find("tip"), slot0_1.pages[tonumber(slot0.name)].IsTip())
	end)
end

slot0_0.OnStartReasoning = function(slot0, slot1, slot2)
	slot0.reasoningPage:ExecuteAction("ShowOptions", slot1, slot2)
end

slot0_0.onBackPressed = function(slot0)
	slot0.anim:Play("anim_liner_logbook_out")
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)

	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()

		slot5 = nil
	end

	slot0.reasoningPage:Destroy()

	slot0.reasoningPage = nil

	if slot0.contextData.onExit then
		slot0.contextData.onExit()

		slot0.contextData.onExit = nil
	end
end

slot0_0.IsTip = function()
	return LinerLogSchedulePage.IsTip() or LinerLogRoomPage.IsTip() or LinerLogEventPage.IsTip()
end

return slot0_0
