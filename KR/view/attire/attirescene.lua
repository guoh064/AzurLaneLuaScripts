local slot0_0
slot0_0 = class("AttireScene", import("..base.BaseUI"))
slot0_0.PAGE_ICONFRAME = 1
slot0_0.PAGE_CHATFRAME = 2
slot0_0.PAGE_ACHIEVEMENT = 3

slot0_0.getUIName = function(slot0)
	return "AttireUI"
end

slot0_0.getResource = function(slot0)
	local slot2_1
	slot2_1 = function(slot0, slot1)
		if noEmptyStr(slot1) and not table.contains(slot0, slot1) then
			table.insert(slot0, slot1)
		end
	end

	return ResPathSupport.MergeLuaArr({
		"ui/attireui",
		"ui/attireiconframeui",
		"ui/attirechatframeui",
		"ui/attireachievementui",
		"ui/attirecombatuiui",
		"ui/attireloadingpicui"
	}, (function ()
		local slot0, slot1, slot7, slot8
		slot0 = getProxy(AttireProxy):getAllData()
		slot1 = {}

		for slot5, slot6 in ipairs(pg.item_data_frame.all) do
			slot7 = slot0.iconFrames[slot6]

			if slot7 then
				slot2_1(slot1, slot7:getIcon())
			end
		end

		for slot5, slot6 in ipairs(pg.item_data_chat.all) do
			slot7 = slot0.chatFrames[slot6]

			if slot7 then
				slot2_1(slot1, slot7:getIcon())
			end
		end

		for slot5, slot6 in ipairs(pg.item_data_battleui.all) do
			slot7 = slot0.combatUIStyles[slot6]

			if slot7 then
				slot8 = slot7:getConfig("icon")

				if noEmptyStr(slot8) then
					slot2_1(slot1, "combatuistyle/" .. slot8)
				end
			end
		end

		return slot1
	end)(), (function ()
		local slot1, slot2, slot3, slot4, slot5, slot0_2
		slot0_2 = {}

		slot1 = function(slot0)
			local slot1
			if not slot0 then
				return
			end

			if slot0:isLoverLetter() then
				slot2_1(slot0_2, string.lower(slot0:GetPrefabName()))
				table.insertto(slot0_2, ResPathSupport.GetPaintingSquareIconListByPaintingName(slot0:GetPainting()))
			else
				slot1 = slot0:getConfig("icon")

				slot2_1(slot0_2, "medal/" .. slot1)
				slot2_1(slot0_2, "medal/s_" .. slot1)
			end
		end

		slot2 = getProxy(AttireProxy):getDataAndTrophys()
		slot3 = pairs
		slot4 = slot2.trophys or {}

		for slot6, slot7 in slot3(slot4) do
			if slot7:isClaimed() and not slot7:isHide() then
				slot1(slot7)
			end
		end

		slot3 = ipairs
		slot4 = slot2.loveTrophys or {}

		for slot6, slot7 in slot3(slot4) do
			if slot7:isClaimed() and not slot7:isHide() then
				slot1(slot7)
			end
		end

		slot4 = ipairs
		slot5 = getProxy(PlayerProxy):getData().displayTrophyList or {}

		for slot7, slot8 in slot4(slot5) do
			slot1(slot8 > 1000000000 and LoveLetterTrophy.New({
				id = slot8
			}) or Trophy.New({
				id = slot8
			}))
		end

		return slot0_2
	end)(), CombatPreviewLayer.PushAllResource())
end

slot0_0.setAttires = function(slot0, slot1)
	slot0.rawAttireVOs = slot1

	slot0:updateTips(getProxy(AttireProxy):needTip(slot1))
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back_btn")
	slot1 = slot0._tf
	slot0.blurPanel = slot1:Find("blur_panel")
	slot0.toggles = {
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/iconframe"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/chatframe"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/achievement"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/combatUI"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/loadingpic")
	}
	slot0.panels = {
		AttireIconFramePanel.New(slot0._tf, slot0.event, slot0.contextData),
		AttireChatFramePanel.New(slot0._tf, slot0.event, slot0.contextData),
		AttireAchievementPanel.New(slot0._tf, slot0.event, slot0.contextData),
		AttireCombatUIPanel.New(slot0._tf, slot0.event, slot0.contextData),
		AttireLoadingPicPanel.New(slot0._tf, slot0.event, slot0.contextData)
	}
end

slot0_0.didEnter = function(slot0_1)
	local slot5, slot4_1
	slot4_1 = function()
		slot0_1:emit(slot0_0.ON_BACK)
	end

	slot5 = SOUND_BACK

	onButton(slot0_1, slot0_1.backBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:switchPage(slot4_1)
			end
		end, SFX_PANEL)
	end

	triggerToggle(slot0_1.toggles[slot0_1.contextData.index or slot0_0.PAGE_ICONFRAME], true)
end

slot0_0.switchPage = function(slot0, slot1)
	if slot0.page then
		slot0.panels[slot0.page]:ActionInvoke("Hide")
	end

	slot0.page = slot1

	slot0.panels[slot0.page]:Load()
	slot0.panels[slot0.page]:ActionInvoke("Show")
	slot0:updateCurrPage()
end

slot0_0.updateCurrPage = function(slot0)
	assert(slot0.page)
	slot0.panels[slot0.page]:ActionInvoke("Update", slot0.rawAttireVOs, slot0.playerVO)
end

slot0_0.updateTips = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		setActive(slot0.toggles[slot5]:Find("tip"), slot6)
	end
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.panels[slot0.page].onBackPressed or not slot0.panels[slot0.page]:onBackPressed() then
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.panels) do
		slot5:Destroy()
	end
end

return slot0_0
