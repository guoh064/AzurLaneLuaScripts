local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("GuildMainScene", import("..base.BaseUI"))

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.getUIName = function(slot0)
	return "GuildMainUI"
end

slot0_0.getGroupName = function(slot0)
	return "group_GuildMainUI"
end

slot0_0.setGuildVO = function(slot0, slot1)
	slot0.guildVO = slot1

	if slot0.guildRes and slot0.guildRes:GetLoaded() then
		slot0.guildRes:Update(slot0.playerVO, slot1)
	end

	if slot0.themePage and slot0.themePage:GetLoaded() then
		slot0.themePage:UpdateGuild(slot0.guildVO)
	end
end

slot0_0.setPlayerVO = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.setChatMsgs = function(slot0, slot1)
	slot0.chatMsgs = slot1
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.setGuildEvent = function(slot0, slot1)
	slot0.guildEvent = slot1
end

slot0_0.UpdateRes = function(slot0)
	if slot0.guildRes and slot0.guildRes:GetLoaded() then
		slot0.guildRes:Update(slot0.playerVO, slot0.guildVO)
	end
end

slot0_0.OnReportUpdated = function(slot0)
	if slot0.themePage and slot0.themePage:GetLoaded() then
		slot0.themePage:RefreshReportBtn()
	end
end

slot1_0 = "main"
slot2_0 = "member"
slot3_0 = "apply"
slot4_0 = "office"
slot5_0 = "technology"
slot6_0 = "battle"
slot0_0.TOGGLE_TAG = {
	slot1_0,
	slot2_0,
	slot3_0,
	slot4_0,
	slot5_0,
	slot6_0
}
slot0_0.NOTIFY_TYPE_ALL = 0
slot0_0.NOTIFY_TYPE_MAIN = 1
slot0_0.NOTIFY_TYPE_APPLY = 2
slot0_0.NOTIFY_TYPE_OFFICE = 3
slot0_0.NOTIFY_TYPE_BATTLE = 4
slot0_0.NOTIFY_TYPE_TECH = 5

slot0_0.init = function(slot0)
	slot0._bg = slot0._tf:Find("bg")

	pg.GuildPaintingMgr.GetInstance():Enter(slot0._bg:Find("painting"))

	slot0._playerResOb = slot0._tf:Find("blur_panel/adapt/top/res")
	slot0.guildRes = GuildResPage.New(slot0._playerResOb, slot0.event)

	slot0.guildRes:RegisterView(slot0)

	slot0.toggleRoot = slot0._tf:Find("blur_panel/adapt/left_length/frame/scroll_rect/tagRoot")
	slot0.mainTip = slot0.toggleRoot:Find("main/tip")
	slot0.applyTip = slot0.toggleRoot:Find("apply/tip")
	slot0.officeTip = slot0.toggleRoot:Find("office/tip")
	slot0.techTip = slot0.toggleRoot:Find("technology/tip")
	slot0.battleTip = slot0.toggleRoot:Find("battle/tip")
	slot0.back = slot0._tf:Find("blur_panel/adapt/top/back")
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.mainTF = slot0._tf:Find("main")
	slot0.eyeTF = slot0._tf:Find("blur_panel/adapt/eye")
	slot0._leftLength = findTF(slot0.blurPanel, "adapt/left_length")
	slot0._topPanel = findTF(slot0.blurPanel, "adapt/top")
	slot0.topBg = slot0._tf:Find("blur_panel/top_bg")
	slot0.topBgWidth = slot0.topBg.rect.height
	slot0.topWidth = slot0._topPanel.rect.height
	slot0.letfWidth = -1 * (slot0._leftLength.rect.width + 300)
	slot0.logPage = GuildOfficeLogPage.New(slot0._tf, slot0.event)
	slot0.dynamicBg = GuildDynamicBG.New(slot0._tf:Find("dynamic_bg"))
	Input.multiTouchEnabled = false
end

slot0_0.preload = function(slot0, slot1)
	seriesAsync({
		function (slot0)
			pg.m02:sendNotification(GAME.GET_GUILD_REPORT, {
				callback = slot0
			})
		end,
		function (slot0)
			local slot1
			slot1 = getProxy(GuildProxy):getRawData():GetActiveEvent()

			if not slot1 then
				pg.m02:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
					force = false,
					callback = slot0
				})
			elseif slot1 and slot1:IsExpired() then
				pg.m02:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
					force = true,
					callback = slot0
				})
			else
				slot0()
			end
		end
	}, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot2_1
	slot1 = slot0_0.super.getResource(slot0)
	slot2_1 = {
		"ui/GuildResPanel",
		"furnitrues/guild/chair",
		"furnitrues/guild/chair1",
		"ui/guildmainui_atlas",
		"dutyicon",
		"guildpainting/guild_office_blue",
		"guildpainting/guild_office_red",
		"guildpainting/guild_event_boss_2",
		"guildpainting/guild_event_boss_3",
		"guildpainting/guild_event_boss_4",
		"guildtechnology",
		"ui/guildtechnologyredui_atlas",
		"ui/guildtechnologyblueui_atlas",
		"ui/guildtechnologyui_atlas",
		"commonbg/guild_event_bg",
		"guildevent/1",
		"guildevent/2",
		"guildevent/3",
		"guildevent/4",
		"guildevent/5",
		"guildevent/0_0",
		"guildevent/0",
		"guildevent/i_1",
		"guildevent/i_2",
		"guildevent/i_3",
		"guildevent/i_4",
		"guildevent/i_5",
		"ui/guildeventui_atlas",
		"guildeventicon",
		"ui/guildmissionui_atlas",
		"guildmission/midway",
		"guildmission/1_4"
	}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot4 = getProxy(GuildProxy):getRawData()

	if slot4 then
		slot3(slot4:getBgName())

		slot5 = getProxy(SettingsProxy):IsMellowStyle()
		slot6 = slot4:getFaction()

		if slot6 == GuildConst.FACTION_TYPE_BLHX then
			slot3(slot5 and "ui/GuildThemeBlueUI4Mellow" or "ui/GuildThemeBlueUI")
		elseif slot6 == GuildConst.FACTION_TYPE_CSZZ then
			slot3(slot5 and "ui/GuildThemeRedUI4Mellow" or "ui/GuildThemeRedUI")
		end
	end

	for slot9, slot10 in ipairs(pg.item_data_frame.all) do
		slot3("iconframe/" .. pg.item_data_frame[slot10].id)
	end

	if not slot0.memberShips then
		slot0.memberShips = getProxy(GuildProxy):getData():GetMemberShips(GuildConst.MAX_DISPLAY_MEMBER_SHIP)
	end

	if slot0.memberShips and #slot0.memberShips > 0 then
		for slot9, slot10 in ipairs(slot0.memberShips) do
			slot3("char/" .. slot10:getPainting())
		end
	end

	for slot9, slot10 in ipairs(slot2_1) do
		if not table.contains(slot1, slot10) then
			table.insert(slot1, slot10)
		end
	end

	return slot1
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.back, function ()
		slot0_1:emit(GuildMainMediator.ON_BACK)
	end, SOUND_BACK)

	slot0_1.hideFlag = false

	onButton(slot0_1, slot0_1.eyeTF, function ()
		slot0_1.hideFlag = not slot0_1.hideFlag

		slot0_1:EnterOrExitPreView()
	end, SFX_PANEL)
	slot0_1.guildRes:ExecuteAction("Update", slot0_1.playerVO, slot0_1.guildVO)
	slot0_1:initToggles()
	slot0_1:UpdateRes()
	pg.GuildLayerMgr.GetInstance():BlurTopPanel(slot0_1.blurPanel)

	if slot0_1.guildVO:shouldRefreshCaptial() then
		slot0_1:emit(GuildMainMediator.ON_FETCH_CAPITAL)
	end

	if not slot0_1.memberShips then
		slot0_1.memberShips = slot0_1.guildVO:GetMemberShips(GuildConst.MAX_DISPLAY_MEMBER_SHIP)
	end

	slot0_1.dynamicBg:Init(slot0_1.memberShips)
	slot0_1:UpdateNotices(slot0_0.NOTIFY_TYPE_ALL)
end

slot0_0.OnDeleteMember = function(slot0, slot1)
	slot0.dynamicBg:ExitShip(slot1:GetShip().name)
end

slot0_0.OnAddMember = function(slot0, slot1)
	slot3 = slot0.dynamicBg

	slot3:AddShip(slot1:GetShip(), function ()
	end)
end

slot0_0.EnterOrExitPreView = function(slot0_1)
	local slot1, slot2, slot3
	if LeanTween.isTweening(go(slot0_1._topPanel)) or LeanTween.isTweening(go(slot0_1._leftLength)) or LeanTween.isTweening(go(slot0_1.topBg)) then
		return
	end

	if slot0_1.themePage and slot0_1.themePage:GetLoaded() then
		slot0_1.themePage:EnterOrExitPreView(slot0_1.hideFlag)
	end

	slot1 = slot0_1.hideFlag and {
		0,
		slot0_1.topWidth
	}
	slot1 = slot1 or {
		slot0_1.topWidth,
		0
	}

	LeanTween.value(go(slot0_1._topPanel), slot1[1], slot1[2], 0.3):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1._topPanel, {
			y = slot0
		})
	end))

	slot2 = slot0_1.hideFlag and {
		0,
		slot0_1.letfWidth
	}
	slot2 = slot2 or {
		slot0_1.letfWidth,
		0
	}

	LeanTween.value(go(slot0_1._leftLength), slot2[1], slot2[2], 0.3):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1._leftLength, {
			x = slot0
		})
	end))

	slot3 = slot0_1.hideFlag and {
		0,
		slot0_1.topBgWidth
	}
	slot3 = slot3 or {
		slot0_1.topBgWidth,
		0
	}

	LeanTween.value(go(slot0_1.topBg), slot3[1], slot3[2], 0.3):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.topBg, {
			y = slot0
		})
	end))
end

slot0_0.UpdateBg = function(slot0_1)
	local slot1
	slot1 = slot0_1.guildVO:getBgName()

	if slot0_1.bgName ~= slot1 then
		LoadSpriteAsync(slot1, "", function (slot0)
			if not IsNil(slot0_1._tf) then
				setImageSprite(slot0_1._bg, slot0, false)
			end
		end)

		slot0_1.bgName = slot1
	end
end

slot0_0.UpdateNotices = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(GuildProxy)
	slot3 = slot0.guildVO

	if slot1 == slot0_0.NOTIFY_TYPE_ALL or slot1 == slot0_0.NOTIFY_TYPE_MAIN then
		setActive(slot0.mainTip, slot2:ShouldShowMainTip())
	end

	if slot1 == slot0_0.NOTIFY_TYPE_ALL or slot1 == slot0_0.NOTIFY_TYPE_APPLY then
		setActive(slot0.applyTip, slot2:ShouldShowApplyTip())
	end

	if slot1 == slot0_0.NOTIFY_TYPE_ALL or slot1 == slot0_0.NOTIFY_TYPE_OFFICE then
		print("=================================", slot3:ShouldShowOfficeTip())
		setActive(slot0.officeTip, slot3:ShouldShowOfficeTip())
	end

	if slot1 == slot0_0.NOTIFY_TYPE_ALL or slot1 == slot0_0.NOTIFY_TYPE_BATTLE then
		setActive(slot0.battleTip, slot2:ShouldShowBattleTip())
	end

	if slot1 == slot0_0.NOTIFY_TYPE_ALL or slot1 == slot0_0.NOTIFY_TYPE_TECH then
		setActive(slot0.techTip, slot3:ShouldShowTechTip())
	end
end

slot0_0.initTheme = function(slot0)
	local slot1
	slot1 = slot0.guildVO:getFaction()

	if not slot0.faction or slot0.faction ~= slot1 then
		if slot0.themePage then
			slot0.themePage:Destroy()
		end

		slot0.themePage = GuildThemePage.New(slot0.mainTF, slot0.event, slot0.contextData)

		slot0.themePage:RegisterView(slot0)
		slot0.themePage:ExecuteAction("Update", slot0.guildVO, slot0.playerVO, slot0.chatMsgs)

		slot0.faction = slot1
	else
		slot0.themePage:ActionInvoke("Update", slot0.guildVO, slot0.playerVO, slot0.chatMsgs)
	end
end

slot0_0.OpenMainPage = function(slot0)
	if not slot0.themePage or not slot0.themePage:GetLoaded() then
		slot0:initTheme()
	else
		slot0.themePage:Show()
	end
end

slot0_0.initToggles = function(slot0_1)
	local slot1, slot2, slot7
	slot0_1.contextData.toggles = {}

	for slot4, slot5_1 in ipairs(slot0_0.TOGGLE_TAG) do
		slot7 = slot0_1.toggleRoot
		slot0_1.contextData.toggles[slot5_1] = slot7:Find(slot5_1)

		assert(slot0_1.contextData.toggles[slot5_1], "transform canot be nil" .. slot5_1)
		onToggle(slot0_1, slot0_1.contextData.toggles[slot5_1], function (slot0)
			if slot0 then
				slot0_1:openPage(slot5_1)
				setActive(slot0_1._bg, slot5_1 ~= slot1_0)
			else
				slot0_1:closePage(slot5_1)
			end
		end, SFX_PANEL)
	end

	if LOCK_GUILD_BATTLE then
		setActive(slot0_1.contextData.toggles[slot6_0], false)
	end

	slot1 = slot0_1.guildVO:getDutyByMemberId(slot0_1.playerVO.id)

	setActive(slot0_1.contextData.toggles[slot3_0], slot1 == GuildConst.DUTY_COMMANDER or slot1 == GuildConst.DUTY_DEPUTY_COMMANDER)

	slot2 = slot0_1.contextData.page
	slot2 = slot2 or slot1_0
	slot0_1.contextData.page = nil

	assert(slot0_1.contextData.toggles[slot2])
	triggerToggle(slot0_1.contextData.toggles[slot2], true)
end

slot0_0.TriggerOfficePage = function(slot0)
	triggerToggle(slot0.contextData.toggles[slot4_0], true)
end

slot0_0.openPage = function(slot0, slot1)
	setActive(slot0.eyeTF, slot1 == slot1_0)

	if slot1 == slot4_0 or slot1 == slot5_0 then
		slot0.guildRes:Show()
	elseif slot1 == slot6_0 or slot1 == slot3_0 or slot1 == slot2_0 then
		slot0.guildRes:Hide()
	else
		slot0.guildRes:Hide()
	end

	if slot0.themePage and slot0.themePage:GetLoaded() and slot0.themePage.isShowChatWindow then
		slot0.themePage:ShowOrHideChatWindow(false)
	end

	if slot0.contextData.page == slot1 then
		return
	end

	if slot1 == slot1_0 then
		slot0:OpenMainPage()
		slot0:emit(GuildMainMediator.OPEN_MAIN)
	elseif slot1 == slot2_0 then
		slot0:emit(GuildMainMediator.OPEN_MEMBER)
	elseif slot1 == slot3_0 then
		slot0:emit(GuildMainMediator.OPEN_APPLY)
	elseif slot1 == slot4_0 then
		slot0:emit(GuildMainMediator.OPEN_OFFICE)
	elseif slot1 == slot5_0 then
		slot0:emit(GuildMainMediator.OPEN_TECH)
	elseif slot1 == slot6_0 then
		slot0:emit(GuildMainMediator.OPEN_BATTLE)
	end

	slot0:UpdateBg()

	slot0.contextData.page = slot1
end

slot0_0.closePage = function(slot0, slot1)
	if slot1 == slot1_0 then
		if slot0.themePage then
			slot0.themePage:ExecuteAction("Hide")
		end
	elseif slot1 == slot2_0 then
		slot0:emit(GuildMainMediator.CLOSE_MEMBER)
	elseif slot1 == slot3_0 then
		slot0:emit(GuildMainMediator.CLOSE_APPLY)
	elseif slot1 == slot4_0 then
		slot0:emit(GuildMainMediator.CLOSE_OFFICE)
	elseif slot1 == slot5_0 then
		slot0:emit(GuildMainMediator.CLOSE_TECH)
	elseif slot1 == slot6_0 then
		slot0:emit(GuildMainMediator.CLOSE_BATTLE)
	end
end

slot0_0.BlurView = function(slot0, slot1)
	local slot2
	slot2 = pg.UIMgr.GetInstance()

	slot2:OverlayPanel(slot1, {
		pbList = {
			slot1:Find("Image1/Image1")
		}
	})
end

slot0_0.UnBlurView = function(slot0, slot1, slot2)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot1, slot2)
end

slot0_0.Append = function(slot0, slot1, slot2)
	if slot0.themePage and slot0.themePage:GetLoaded() then
		slot0.themePage:Append(slot1, slot2)
	end
end

slot0_0.UpdateAllChat = function(slot0, slot1)
	if slot0.themePage and slot0.themePage:GetLoaded() then
		slot0.themePage:UpdateAllChat(slot1)
	end
end

slot0_0.UpdateAllLog = function(slot0, slot1)
	if slot0.themePage and slot0.themePage:GetLoaded() then
		slot0.themePage:UpdateAllChat(slot1)
	end
end

slot0_0.AppendLog = function(slot0, slot1, slot2)
	if slot0.themePage and slot0.themePage:GetLoaded() then
		slot0.themePage:AppendLog(slot1, slot2)
	end
end

slot0_0.openResourceLog = function(slot0)
	slot0.logPage:ExecuteAction("Show", slot0.guildVO)
end

slot0_0.willExit = function(slot0)
	slot0.dynamicBg:Dispose()
	slot0.logPage:Destroy()
	slot0.guildRes:Destroy()

	if slot0.themePage then
		slot0.themePage:Destroy()
	end

	pg.GuildLayerMgr.GetInstance():Clear()
	pg.GuildPaintingMgr.GetInstance():Exit()

	if slot0.contextData.page then
		slot0:closePage(slot0.contextData.page)
	end

	Input.multiTouchEnabled = true
end

slot0_0.insertEmojiToInputText = function(slot0, slot1)
	if slot0.themePage then
		slot0.themePage:InsertEmojiToInputText(slot1)
	end
end

return slot0_0
