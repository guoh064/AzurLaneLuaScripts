local slot0_0
slot0_0 = class("EducateCharDockScene", import("view.base.BaseUI"))
slot0_0.ON_CLOSE_VIEW = "EducateCharDockScene.ON_CLOSE_VIEW"
slot0_0.ON_SELECT = "EducateCharDockScene.ON_SELECT"
slot0_0.ON_CONFIRM = "EducateCharDockScene.ON_CONFIRM"
slot0_0.ON_SELECTED = "EducateCharDockScene.ON_SELECTED"
slot0_0.MSG_CLEAR_TIP = "EducateCharDockScene.MSG_CLEAR_TIP"

slot0_0.getUIName = function(slot0)
	return "EducateCharDockUI"
end

slot0_0.getResource = function(slot0, slot1)
	return ResPathSupport.MergeLuaArr({
		"ui/educatechardockui",
		"ui/educatedockui_atlas",
		"ui/educatecharprofileui_atlas",
		"cue/story-richang-8.b"
	}, (function ()
		local slot0, slot6
		slot0 = {}

		for slot4, slot5 in ipairs(pg.secretary_special_ship.all) do
			slot6 = pg.secretary_special_ship[slot5].painting

			if slot6 then
				table.insert(slot0, "painting/" .. slot6)
				table.insert(slot0, "paintingface/" .. slot6)
			end
		end

		return slot0
	end)())
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/top/back")
	slot0.homeBtn = slot0._tf:Find("adapt/top/home")
	slot0.selectPage = EducateCharSelectPage.New(slot0._tf:Find("adapt/pages"), slot0.event)
	slot0.groupPage = EducateCharGroupPage.New(slot0._tf:Find("adapt/pages/groupPage"), slot0.event, slot0.contextData)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1.contextData.tbSkinId then
			slot0_1:closeView()

			return
		end

		if slot0_1.selectPage and slot0_1.selectPage:GetLoaded() and slot0_1.selectPage:isShowing() then
			slot0_1.selectPage:Back(function ()
				slot0_1.groupPage:Show()
				slot0_1.groupPage:InitList()
				slot0_1.selectPage:Hide()
			end)

			return
		end

		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	slot0_1:bind(slot0_0.ON_CLOSE_VIEW, function ()
		slot0_1:closeView()
	end)
	slot0_1:bind(slot0_0.ON_SELECT, function (slot0, slot1, slot2)
		slot0_1.groupPage:Hide()
		slot0_1.selectPage:ExecuteAction("Update", slot1, slot2)
	end)
	slot0_1:bind(slot0_0.ON_SELECTED, function (slot0, slot1)
		slot0_1:emit(EducateCharDockMediator.ON_SELECTED, slot1)
	end)
	slot0_1:bind(slot0_0.ON_CONFIRM, function (slot0, slot1)
		if slot0_1.contextData.tbSkinId then
			slot0_1:closeView()

			return
		end

		slot0_1.groupPage:Show()
		slot0_1.selectPage:Hide()
		slot0_1.groupPage:FlushList(slot1)
	end)
	slot0_1.groupPage:Update()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.selectPage and slot0.selectPage:GetLoaded() and slot0.selectPage:isShowing() then
		triggerButton(slot0.backBtn)

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.selectPage then
		slot0.selectPage:Destroy()

		slot0.selectPage = nil
	end

	if slot0.groupPage then
		slot0.groupPage:Destroy()

		slot0.groupPage = nil
	end
end

return slot0_0
