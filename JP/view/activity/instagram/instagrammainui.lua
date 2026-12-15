local slot0_0
slot0_0 = class("InstagramMainUI", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "InstagramMainUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot7
	slot1 = {
		"ui/InstagramChatBackgrounds_atlas"
	}

	for slot5, slot6 in ipairs(getProxy(InstagramChatProxy):GetChatList()) do
		if slot6.type == 1 then
			slot7 = "unknown"

			if slot6.skinId == 0 then
				slot7 = slot6:GetPainting()
			else
				for slot11, slot12 in ipairs(slot6.skins) do
					if slot12.id == slot6.skinId then
						slot7 = slot12.painting
					end
				end
			end

			table.insert(slot1, "painting/" .. slot7)
			table.insert(slot1, "paintingface/" .. slot7)
		end
	end

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.preload = function(slot0, slot1_1)
	pg.m02:sendNotification(GAME.REQ_OLD_INSTAGRAM_DATA, {
		callback = function ()
			slot1_1()
		end
	})
end

slot0_0.init = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.helpBtn = slot0._tf:Find("mainPanel/helpBtn")
	slot0.chatBtn = slot0._tf:Find("mainPanel/left/chatBtn")
	slot0.juusBtn = slot0._tf:Find("mainPanel/left/juusBtn")
	slot0.musicPlayerView = MainMusicPlayerView.New(slot0._tf, slot0.event)

	slot0.musicPlayerView:Load(slot0._tf:Find("MusicPlayer").gameObject)
	slot0.musicPlayerView:ActionInvoke("Hide")
	slot0:ChangeChatTip()
	slot0:ChangeJuusTip()
	slot0:BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0)
	slot0:SetUp()
	slot0:FlushMusicPlayer()

	if slot0.contextData.current then
		SetActive(slot0.chatBtn:Find("choose"), slot0.contextData.current == "chat")
		SetActive(slot0.juusBtn:Find("choose"), slot0.contextData.current == "juus")
	else
		triggerButton(slot0.chatBtn)
	end

	slot0:InitEasterEgg()
end

slot0_0.FlushMusicPlayer = function(slot0)
	local slot1
	slot1 = pg.BgmMgr.GetInstance():GetNow() == "MainMusicPlayer"

	if tobool(slot0.musicPlayerView:isShowing()) ~= slot1 then
		if slot1 then
			slot0.musicPlayerView:ExecuteAction("Show", false)
		else
			slot0.musicPlayerView:ExecuteAction("Hide")
		end
	end
end

slot0_0.SetUp = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:OnClose()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.music_juus.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.chatBtn, function ()
		slot0_1.contextData.current = "chat"

		if isActive(slot0_1.juusBtn:Find("choose")) then
			slot0_1:emit(InstagramMainMediator.CLOSE_JUUS_DETAIL)
		end

		SetActive(slot0_1.chatBtn:Find("choose"), slot0_1.contextData.current == "chat")
		SetActive(slot0_1.juusBtn:Find("choose"), slot0_1.contextData.current == "juus")
		slot0_1:emit(InstagramMainMediator.OPEN_CHAT)
		slot0_1:emit(InstagramMainMediator.CLOSE_JUUS)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.juusBtn, function ()
		slot0_1.contextData.current = "juus"

		SetActive(slot0_1.chatBtn:Find("choose"), slot0_1.contextData.current == "chat")
		SetActive(slot0_1.juusBtn:Find("choose"), slot0_1.contextData.current == "juus")
		slot0_1:emit(InstagramMainMediator.OPEN_JUUS)
		slot0_1:emit(InstagramMainMediator.CLOSE_CHAT)
	end, SFX_PANEL)
end

slot0_0.OnClose = function(slot0)
	if isActive(slot0.juusBtn:Find("choose")) then
		slot0:emit(InstagramMainMediator.INS_BACK_PRESSED)
	else
		slot0:emit(InstagramMainMediator.JUUS_BACK_PRESSED)
	end
end

slot0_0.ChangeJuusTip = function(slot0)
	SetActive(slot0.juusBtn:Find("tip"), getProxy(InstagramProxy):ShouldShowTip())
end

slot0_0.ChangeChatTip = function(slot0)
	SetActive(slot0.chatBtn:Find("tip"), getProxy(InstagramChatProxy):ShouldShowTip() and getProxy(InstagramProxy):ShouldShowOfficialAccountsTip())
end

slot0_0.willExit = function(slot0)
	slot0.musicPlayerView:Destroy()
	slot0:ExitEasterEgg()
end

slot0_0.InitEasterEgg = function(slot0)
	if EasterEggTools.IsEnabled(EasterEggTools.GetActivity(), EasterEggConst.SCENE.InstagramMainUI) then
		slot0.easterEggView = EasterEggView.New(findTF(slot0._tf, "mainPanel/easterEggBtn"), slot0, EasterEggConst.SCENE.InstagramMainUI)
		slot3 = nil
		slot4 = slot0.easterEggView

		slot4:SetEasterEggCallBack(function (slot0, slot1)
			slot1()
		end, function (slot0)
			slot0()
		end)
	end
end

slot0_0.ShowEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:ShowEasterEgg()
	end
end

slot0_0.HideEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:HideEasterEgg()
	end
end

slot0_0.ExitEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:willExit()
	end
end

return slot0_0
