slot0 = class("GuildEventInfoPage", import(".GuildEventBasePage"))

slot0.getUIName = function(slot0)
	return "GuildEventInfoPage"
end

slot0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.icon = slot0._tf:Find("frame/icon"):GetComponent(typeof(Image))
	slot0.goBtn = slot0._tf:Find("frame/go_btn")
	slot0.joinBtn = slot0._tf:Find("frame/join_btn")
	slot0.descTxt = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.consumeTF = slot0._tf:Find("frame/consume")
	slot0.consumeTxt = slot0._tf:Find("frame/consume/Text"):GetComponent(typeof(Text))
	slot0.cntTF = slot0._tf:Find("frame/cnt")
	slot0.cntTxt = slot0._tf:Find("frame/cnt/Text"):GetComponent(typeof(Text))
	slot0.nameTxt = slot0._tf:Find("frame/title/Text"):GetComponent(typeof(Text))
	slot0.scaleTxt = slot0._tf:Find("frame/title/scale"):GetComponent(typeof(Text))
	slot0.scaleCntTxt = slot0._tf:Find("frame/title/scale/Text"):GetComponent(typeof(Text))
	slot0.progressTF = slot0._tf:Find("frame/cnt/progress")
	slot0.progressTxt = slot0._tf:Find("frame/cnt/progress/Text"):GetComponent(typeof(Text))
	slot0.missionList = UIItemList.New(slot0._tf:Find("frame/events/icons"), slot0._tf:Find("frame/events/icons/tpl"))
	slot0.awardList = UIItemList.New(slot0._tf:Find("frame/award/displays"), slot0._tf:Find("frame/award/displays/item"))

	setText(slot0._tf:Find("frame/events/Text"), i18n("guild_word_may_happen_event"))
	setText(slot0._tf:Find("frame/award/Text"), i18n("guild_battle_award"))
	setText(slot0._tf:Find("frame/consume/label"), i18n("guild_word_consume"))
	setText(slot0._tf:Find("frame/cnt/label"), i18n("guild_join_event_cnt_label"))
	setText(slot0._tf:Find("frame/cnt/progress/label"), i18n("guild_join_event_progress_label"))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		local slot1, slot2, slot4
		if not GuildMember.IsAdministrator(slot0_1.guild:getSelfDuty()) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_commander_and_sub_op"))

			return
		end

		slot1 = slot0_1.gevent:GetName()
		slot2 = slot0_1.gevent:GetConsume()
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = slot0_1.guild:ShouldTipActiveEvent() and i18n("guild_start_event_consume_tip", slot2, slot1) or i18n("guild_start_event_consume_tip_extra", slot2, slot1, slot0_1.guild:GetActiveEventCnt()),
			onYes = function ()
				slot0_1:emit(GuildEventMediator.ON_ACTIVE_EVENT, slot0_1.gevent.id)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.joinBtn, function ()
		if not slot0_1.activeEvent then
			return
		end

		if slot0_1.activeEvent:IsLimitedJoin() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_join_event_max_cnt_tip"))

			return
		end

		slot0_1:JoinEvent()
	end, SFX_PANEL)
end

slot0.JoinEvent = function(slot0_1)
	local slot1, slot3
	slot1 = function()
		local slot0, slot1, slot2
		slot0, slot1 = slot0_1.activeEvent:GetMainMissionCntAndFinishCnt()

		if slot1 ~= 0 then
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("guild_join_event_exist_finished_mission_tip"),
				onYes = function ()
					slot0_1:emit(GuildEventMediator.ON_JOIN_EVENT)
				end
			})
		else
			slot0_1:emit(GuildEventMediator.ON_JOIN_EVENT)
		end
	end

	if slot0_1.activeEvent:GetLeftTime() <= 604800 then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("guild_tip_operation_time_is_not_ample"),
			onYes = slot1
		})
	else
		slot1()
	end
end

slot0.Refresh = function(slot0, slot1, slot2)
	slot0:UpdateData(slot1, slot2, slot0.extraData)
	slot0:UpdateBtnState()
end

slot0.OnShow = function(slot0)
	local slot1, slot2, slot3
	slot0.gevent = slot0.extraData.gevent
	slot1 = slot0.gevent
	slot0.icon.sprite = GetSpriteFromAtlas("guildevent/i_" .. slot1.id, "")

	setActive(slot0.icon.gameObject, true)

	slot0.descTxt.text = slot1:GetDesc()
	slot2 = slot0.guild:getCapital()
	slot3 = slot1:GetConsume()
	slot0.consumeTxt.text = "<color=" .. (slot2 < slot3 and COLOR_RED or COLOR_GREEN) .. ">" .. slot2 .. "</color>/" .. slot3
	slot0.nameTxt.text = slot1:GetName()
	slot0.scaleTxt.text = slot1:GetScaleDesc()
	slot0.scaleCntTxt.text = ""

	slot0:UpdateMissions(slot1)
	slot0:UpdateAwards(slot1)
	slot0:UpdateBtnState()
end

slot0.UpdateBtnState = function(slot0)
	local slot2, slot3
	slot0.activeEvent = slot0.guild:GetActiveEvent()

	setActive(slot0.goBtn, not slot0.activeEvent)
	setActive(slot0.consumeTF, not slot0.activeEvent)
	setActive(slot0.joinBtn, slot0.activeEvent)
	setActive(slot0.cntTF, slot0.activeEvent)
	setActive(slot0.progressTF, slot0.activeEvent)

	if slot0.activeEvent then
		slot2 = slot0.activeEvent:GetMaxJoinCnt()
		slot3 = slot2 - slot0.activeEvent:GetJoinCnt() + slot0.activeEvent:GetExtraJoinCnt()
		slot0.cntTxt.text = string.format("<color=%s>%d</color>/%d", slot3 <= 0 and COLOR_RED or COLOR_WHITE, slot3, slot2)
		slot6, slot7 = slot0.activeEvent:GetMainMissionCntAndFinishCnt()
		slot0.progressTxt.text = slot7 .. "/" .. slot6 + 1
	end
end

slot0.UpdateAwards = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1:GetDisplayAward()

	slot0_1.awardList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2_1[slot1 + 1]
			slot4_2 = {
				id = slot3[2],
				type = slot3[1],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.awardList:align(#slot2_1)
end

slot0.UpdateMissions = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot1:GetDisplayMission()

	slot0.missionList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot2:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("GuildEventIcon", slot2_1[slot1 + 1])
		end
	end)
	slot0.missionList:align(#slot2_1)
end

return slot0
