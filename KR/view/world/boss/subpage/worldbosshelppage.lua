local slot0_0
slot0_0 = class("WorldBossHelpPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "WorldBossHelpUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.friendBtn = slot0._tf:Find("window/sliders/content/friend")
	slot0.friendRequested = slot0.friendBtn:Find("requested")
	slot0.friendMark = slot0.friendBtn:Find("mark")
	slot0.friendSupportTimeTxt = slot0.friendBtn:Find("requested/Text"):GetComponent(typeof(Text))
	slot0.guildBtn = slot0._tf:Find("window/sliders/content/guild")
	slot0.guildRequested = slot0.guildBtn:Find("requested")
	slot0.guildMark = slot0.guildBtn:Find("mark")
	slot0.guildSupportTimeTxt = slot0.guildBtn:Find("requested/Text"):GetComponent(typeof(Text))
	slot0.worldBtn = slot0._tf:Find("window/sliders/content/world")
	slot0.worldRequested = slot0.worldBtn:Find("requested")
	slot0.worldMark = slot0.worldBtn:Find("mark")
	slot0.worldSupportTimeTxt = slot0.worldBtn:Find("requested/Text"):GetComponent(typeof(Text))
	slot0.timers = {}
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("cancel_btn"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/top/btnBack"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.friendBtn, function ()
		slot0_1.friendFlag = not slot0_1.friendFlag

		setActive(slot0_1.friendMark, slot0_1.friendFlag)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.guildBtn, function ()
		slot0_1.guildFlag = not slot0_1.guildFlag

		setActive(slot0_1.guildMark, slot0_1.guildFlag)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.worldBtn, function ()
		if nowWorld():GetBossProxy():WorldSupported() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_ask_help"))

			return
		end

		slot0_1.worldFlag = not slot0_1.worldFlag

		setActive(slot0_1.worldMark, slot0_1.worldFlag)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("confirm_btn"), function ()
		slot0_1:emit(WorldBossMediator.ON_SURPPORT, {
			slot0_1.friendFlag,
			slot0_1.guildFlag,
			slot0_1.worldFlag
		})
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Reset = function(slot0)
	slot0.friendFlag = false
	slot0.guildFlag = false
	slot0.worldFlag = false
end

slot0_0.Update = function(slot0, slot1)
	slot0.boss = slot1

	slot0:Reset()
	slot0:UpdateFriendRequestItem()
	slot0:UpdateGuildRequetItem()
	slot0:UpdateWorldRequetItem()
	slot0:Show()
end

slot0_0.UpdateFriendRequestItem = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.boss
	slot2 = nowWorld():GetBossProxy()
	slot3 = slot2:FriendSupported()

	setButtonEnabled(slot0_1.friendBtn, not slot3)
	setActive(slot0_1.friendRequested, slot3)
	setActive(slot0_1.friendMark, false)
	slot0_1:RemoveRequestTimer(slot0_1.friendSupportTimeTxt)

	if slot3 then
		slot0_1:AddRequestTimer(slot2:GetNextFriendSupportTime(), slot0_1.friendSupportTimeTxt, function ()
			slot0_1:UpdateFriendRequestItem()
		end)
	end
end

slot0_0.UpdateGuildRequetItem = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.boss
	slot2 = nowWorld():GetBossProxy()
	slot3 = slot2:GuildSupported()

	setButtonEnabled(slot0_1.guildBtn, not slot3)
	setActive(slot0_1.guildRequested, slot3)
	setActive(slot0_1.guildMark, false)
	slot0_1:RemoveRequestTimer(slot0_1.guildSupportTimeTxt)

	if slot3 then
		slot0_1:AddRequestTimer(slot2:GetNextGuildSupportTime(), slot0_1.guildSupportTimeTxt, function ()
			slot0_1:UpdateGuildRequetItem()
		end)
	end
end

slot0_0.UpdateWorldRequetItem = function(slot0_1)
	local slot1, slot2
	slot1 = nowWorld():GetBossProxy()
	slot2 = slot1:WorldSupported()

	setActive(slot0_1.worldRequested, slot2)
	setActive(slot0_1.worldMark, false)
	slot0_1:RemoveRequestTimer(slot0_1.worldSupportTimeTxt)

	if slot2 then
		slot0_1:AddRequestTimer(slot1:GetNextWorldSupportTime(), slot0_1.worldSupportTimeTxt, function ()
			slot0_1:UpdateWorldRequetItem()
		end)
	end
end

slot0_0.AddRequestTimer = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = nowWorld():GetBossProxy()
	slot0_1.timers[slot2_1] = Timer.New(function ()
		local slot1
		slot1 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 > 0 then
			slot2_1.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)
		else
			slot2_1.text = ""

			slot0_1:RemoveRequestTimer(slot2_1)
			slot3_1()
		end
	end, 1, -1)

	slot0_1.timers[slot2_1]:Start()
	slot0_1.timers[slot2_1].func()
end

slot0_0.RemoveRequestTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0_0.RemoveRequestTimers = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
	slot0:RemoveRequestTimers()
end

return slot0_0
