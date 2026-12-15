local slot0_0
slot0_0 = class("ManualsScene", import("..base.BaseUI"))
slot0_0.PAGE = {
	SUMMARY = "summary",
	GUIDE = "guide"
}

slot0_0.getUIName = function(slot0)
	return "ManualsUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/refluxui_atlas"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.init = function(slot0_1)
	setText(slot0_1.uiRemindText, i18n("manuals_dont_remind_today"))

	slot0_1.pages = {
		[slot0_0.PAGE.SUMMARY] = RefluxSummaryView.New(slot0_1.uiPageContainer, slot0_1.event, slot0_1.contextData),
		[slot0_0.PAGE.GUIDE] = RefluxGuideView.New(slot0_1.uiPageContainer, slot0_1.event, slot0_1.contextData)
	}

	eachChild(slot0_1.uiToggleContainer, function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(tostring(slot0_2.name))
			end
		end, SFX_PANEL)
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.uiRemindToggle, function (slot0)
		getProxy(RefluxProxy):SetStopRemind(slot0)
	end)
	triggerToggle(slot0_1.uiRemindToggle, getProxy(RefluxProxy):GetStopRemind())
	triggerToggle(slot0_1.uiToggleContainer:Find(slot0_1.contextData.curPageName or tostring(slot0_0.PAGE.SUMMARY)), true)
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot0.contextData.curPageName = slot1

	for slot5, slot6 in pairs(slot0.pages) do
		if slot5 == slot0.contextData.curPageName then
			slot6:ExecuteAction("Show")
		else
			slot6:ExecuteAction("Hide")
		end
	end
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()

		slot5 = nil
	end

	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
