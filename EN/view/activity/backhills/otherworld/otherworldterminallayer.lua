local slot0_0, slot1_0
slot0_0 = class("OtherworldTerminalLayer", import("view.base.BaseUI"))
slot0_0.PAGE_PERSONAL = 1
slot0_0.PAGE_ADVENTURE = 2
slot0_0.PAGE_GUARDIAN = 3
slot1_0 = slot0_0.PAGE_PERSONAL

slot0_0.getUIName = function(slot0)
	return "OtherworldTerminalUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
end

slot0_0.findUI = function(slot0)
	local slot1, slot2
	slot0.windowTF = slot0._tf:Find("window")
	slot0.togglesTF = slot0.windowTF:Find("toggles")
	slot0.adventureTipTF = slot0.togglesTF:Find("2/tip")

	setText(slot0.togglesTF:Find(slot0_0.PAGE_PERSONAL .. "/Text"), i18n("terminal_personal_title"))
	setText(slot0.togglesTF:Find(slot0_0.PAGE_ADVENTURE .. "/Text"), i18n("terminal_adventure_title"))
	setText(slot0.togglesTF:Find(slot0_0.PAGE_GUARDIAN .. "/Text"), i18n("terminal_guardian_title"))

	slot1 = slot0.windowTF:Find("pages")
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.OTHER_WORLD_TERMINAL_EVENT_ID)

	if slot2 and not slot2:isEnd() then
		slot0.personalPage = TerminalPersonalPage.New(slot1, slot0, {
			upgrade = slot0.contextData.upgrade
		})
	else
		slot0.personalPage = nil
	end

	slot0.adventurePage = TerminalAdventurePage.New(slot1, slot0)
	slot0.guardianPage = TerminalGuardianPage.New(slot1, slot0)
	slot0.pages = {
		[slot0_0.PAGE_PERSONAL] = slot0.personalPage,
		[slot0_0.PAGE_ADVENTURE] = slot0.adventurePage,
		[slot0_0.PAGE_GUARDIAN] = slot0.guardianPage
	}
end

slot0_0.addListener = function(slot0_1)
	local slot3
	slot3 = slot0_1.windowTF

	onButton(slot0_1, slot3:Find("close_btn"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("mask"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)

	slot3 = slot0_1.windowTF

	onButton(slot0_1, slot3:Find("help_btn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.otherworld_terminal_help.tip
		})
	end, SFX_CANCEL)
	eachChild(slot0_1.togglesTF, function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			local slot1
			if slot0 then
				slot1 = tonumber(slot0_2.name)

				if slot0_1.curPageIdx and slot0_1.curPageIdx == slot1 then
					return
				end

				if slot1 == slot0_0.PAGE_PERSONAL and not slot0_1.personalPage then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1.curPageIdx = slot1

				slot0_1:SwitchPage()
			end
		end)
	end)
end

slot0_0.didEnter = function(slot0)
	local slot1
	slot1 = slot0.contextData.page or slot1_0

	if slot1 == slot0_0.PAGE_PERSONAL and not slot0.personalPage then
		slot1 = slot0_0.PAGE_ADVENTURE
	end

	triggerToggle(slot0.togglesTF:Find(tostring(slot1)), true)
	slot0:UpdateAdventureTip()
end

slot0_0.SwitchPage = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		if slot4 == slot0.curPageIdx then
			slot5:ExecuteAction("Show")

			slot0.curPage = slot5
		else
			slot5:ExecuteAction("Hide")
		end
	end
end

slot0_0.UpdateAdventurePtAct = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_ADVENTURE]:ExecuteAction("UpdatePt", slot1)
end

slot0_0.UpdateAdventureTip = function(slot0)
	setActive(slot0.adventureTipTF, TerminalAdventurePage.IsTip())
end

slot0_0.UpdateAdventureTaskAct = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_ADVENTURE]:ExecuteAction("UpdateTask", slot1)
end

slot0_0.UpdateGuardianAct = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_GUARDIAN]:ExecuteAction("UpdateView", slot1)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()

		slot5 = nil
	end

	if slot0.contextData.onExit then
		slot0.contextData.onExit()

		slot0.contextData.onExit = nil
	end
end

return slot0_0
