local slot0_0
slot0_0 = class("GuildMemberLayer", import("..base.BaseUI"))

slot0_0.setGuildVO = function(slot0, slot1)
	slot0.guildVO = slot1

	slot0:setMemberVOs(slot1:getSortMember())
end

slot0_0.setMemberVOs = function(slot0, slot1)
	slot0.memberVOs = slot1
end

slot0_0.setPlayerVO = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.SetRanks = function(slot0, slot1)
	slot0.ranks = slot1
end

slot0_0.getUIName = function(slot0)
	return "GuildMemberUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.buttonsPanel = slot1:Find("buttons_panel")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("buttons_panel")
	slot0_1.toggleGroup = slot1:GetComponent(typeof(ToggleGroup))
	slot1 = slot0_1._tf
	slot0_1.chatPanel = slot1:Find("chat")

	setActive(slot0_1.chatPanel, false)
	setActive(slot0_1.buttonsPanel, false)

	slot2 = slot0_1._tf
	slot2 = slot0_1._tf
	slot2 = slot0_1._tf
	slot2 = slot0_1._tf
	slot0_1.btns = {
		slot2:Find("buttons_panel/info_btn"),
		slot2:Find("buttons_panel/duty_btn"),
		slot2:Find("buttons_panel/fire_btn"),
		slot2:Find("buttons_panel/impeach_btn")
	}
	slot1 = slot0_1._tf
	slot0_1.helpBtn = slot1:Find("help")
	slot0_1.pages = {
		GuildMemberInfoPage.New(slot0_1._tf, slot0_1.event),
		GuildAppiontPage.New(slot0_1._tf, slot0_1.event),
		GuildFirePage.New(slot0_1._tf, slot0_1.event),
		GuildImpeachPage.New(slot0_1._tf, slot0_1.event)
	}
	slot0_1.contextData.rankPage = GuildRankPage.New(slot0_1._tf, slot0_1.event)
	slot0_1.listPage = GuildMemberListPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.listPage.OnClickMember = function(slot0)
		slot0_1:LoadPainting(slot0)
	end

	slot0_1.buttonPos = slot0_1.buttonsPanel.localPosition
end

slot0_0.didEnter = function(slot0_1)
	local slot7, slot1_1
	slot1_1 = function()
		if slot0_1.page then
			setActive(slot0_1.btns[table.indexof(slot0_1.pages, slot0_1.page)]:Find("sel"), false)
		end
	end

	for slot5_1, slot6_1 in ipairs(slot0_1.btns) do
		onButton(slot0_1, slot6_1, function ()
			local slot1, slot0_2
			if slot5_1 == 2 and slot0_1.memberVO:IsRecruit() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_trainee_duty_change_tip"))

				return
			end

			if slot0_1.page and not slot0_1.page:GetLoaded() then
				return
			end

			slot0_2 = slot0_1.pages[slot5_1]
			slot1 = pg.UIMgr.GetInstance()

			slot1:LoadingOn()
			slot0_2:ExecuteAction("Show", slot0_1.guildVO, slot0_1.playerVO, slot0_1.memberVO, function ()
				if slot0_1.page then
					slot0_1.page:Hide()
				end

				slot1_1()
				setActive(slot6_1:Find("sel"), true)

				slot0_1.page = slot0_2

				pg.UIMgr.GetInstance():LoadingOff()
			end)
		end, SFX_PANEL)

		slot7 = slot0_1.pages[slot5_1]

		slot7:SetCallBack(function (slot0)
			slot0_1.buttonsPanel.localPosition = slot0

			setParent(slot0_1.buttonsPanel, pg.UIMgr.GetInstance().OverlayMain)
		end, function ()
			slot1_1()
			setParent(slot0_1.buttonsPanel, slot0_1._tf)

			slot0_1.buttonsPanel.localPosition = slot0_1.buttonPos
		end)
	end

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.guild_member_tip.tip
		})
	end, SFX_PANEL)
	slot0_1.listPage:ExecuteAction("SetUp", slot0_1.guildVO, slot0_1.memberVOs, slot0_1.ranks)
end

slot0_0.LoadPainting = function(slot0, slot1)
	local slot2, slot3, slot4
	slot0.memberVO = slot1
	slot2 = slot1.duty
	slot3 = slot0.guildVO:getDutyByMemberId(slot0.playerVO.id)

	setActive(slot0.buttonsPanel, true)

	slot4 = slot1:GetManifesto()

	if HXSet.isHxPropose() then
		slot4 = ""
	end

	if not slot4 or slot4 == "" then
		setActive(slot0.chatPanel, false)
	else
		setActive(slot0.chatPanel, true)
		setText(slot0.chatPanel:Find("Text"), slot4)
	end

	slot5 = nil

	if HXSet.isHxPropose() then
		pg.GuildPaintingMgr.GetInstance():Update(slot0.guildVO:GetOfficePainting(), Vector3(-643, -160, 0))
	else
		pg.GuildPaintingMgr.GetInstance():Update(Ship.New({
			configId = slot1.icon,
			skin_id = slot1.skinId
		}):getPainting(), Vector3(-484, 0, 0), true)
	end

	setActive(slot0.btns[4], slot3 == GuildConst.DUTY_DEPUTY_COMMANDER and slot2 == GuildConst.DUTY_COMMANDER and slot1:isLongOffLine())

	slot6 = (slot3 == GuildConst.DUTY_DEPUTY_COMMANDER or slot3 == GuildConst.DUTY_COMMANDER) and slot3 < slot2

	setButtonEnabled(slot0.btns[2], slot6)
	setGray(slot0.btns[2], not slot6, true)

	slot7 = (slot3 == GuildConst.DUTY_DEPUTY_COMMANDER or slot3 == GuildConst.DUTY_COMMANDER) and slot3 < slot2

	setButtonEnabled(slot0.btns[3], slot7)
	setGray(slot0.btns[3], not slot7, true)
end

slot0_0.RefreshMembers = function(slot0)
	if slot0.listPage:GetLoaded() then
		slot0.listPage:Flush(slot0.guildVO, slot0.memberVOs, slot0.ranks)
	end
end

slot0_0.ActiveDefaultMenmber = function(slot0)
	if slot0.listPage:GetLoaded() then
		slot0.listPage:TriggerFirstCard()
	end
end

slot0_0.UpdateRankList = function(slot0, slot1, slot2)
	slot0.ranks[slot1] = slot2

	if slot0.contextData.rankPage and slot0.contextData.rankPage:GetLoaded() then
		slot0.contextData.rankPage:ExecuteAction("OnUpdateRankList", slot1, slot2)
	end
end

slot0_0.ShowInfoPanel = function(slot0, slot1)
	slot0.pages[1]:ExecuteAction("Flush", slot1)
end

slot0_0.onBackPressed = function(slot0)
	for slot4, slot5 in ipairs(slot0.pages) do
		if slot5:GetLoaded() and slot5:isShowing() then
			slot5:Hide()

			return
		end
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	slot0.contextData.rankPage:Destroy()

	slot0.listPage.OnClickMember = nil

	slot0.listPage:Destroy()

	for slot4, slot5 in ipairs(slot0.pages) do
		slot5:Destroy()
	end

	if isActive(pg.MsgboxMgr.GetInstance()._go) then
		triggerButton(pg.MsgboxMgr.GetInstance()._closeBtn)
	end
end

return slot0_0
