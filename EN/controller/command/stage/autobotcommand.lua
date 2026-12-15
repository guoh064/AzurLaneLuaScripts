local slot0_0
slot0_0 = class("AutoBotCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot4_1
	slot2 = slot1:getBody()
	slot3 = slot2.isActiveBot
	slot4_1 = slot2.toggle
	slot5 = slot2.system
	slot6 = slot0_0.GetAutoBotMark(slot5)

	slot0:sendNotification(BattleMediator.UPDATE_AUTO_COUNT, {
		isOn = slot3
	})

	if slot0_0.autoBotSatisfied() then
		if PlayerPrefs.GetInt("autoBotIsAcitve" .. slot6, 0) ~= not slot3 then
			PlayerPrefs.SetInt("autoBotIsAcitve" .. slot6, not slot3 and 1 or 0)
			slot0_0.activeBotHelp(not slot3)
		end
	elseif not slot3 then
		if slot4_1 then
			onDelayTick(function ()
				GetComponent(slot4_1, typeof(Toggle)).isOn = false
			end, 0.1)
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_limit_tip"))
	end

	if slot3 then
		slot7 = getProxy(ChapterProxy)

		if slot7 then
			slot8 = slot7:GetContinuousData(SYSTEM_SCENARIO)

			if slot8 then
				slot8:MarkClickStopAutoFlag()
			end
		end

		slot0:sendNotification(GAME.AUTO_SUB, {
			isActiveSub = true,
			system = slot5
		})
	end
end

slot0_0.autoBotSatisfied = function()
	local slot0, slot1
	slot1 = ChapterProxy
	slot0 = getProxy(slot1)

	return slot0 and slot0:getChapterById(AUTO_ENABLE_CHAPTER):isClear()
end

slot0_0.activeBotHelp = function(slot0)
	local slot1, slot2
	slot1 = getProxy(PlayerProxy)

	if not slot0 then
		if slot0_0.autoBotHelp then
			pg.MsgboxMgr.GetInstance():hide()
		end

		return
	end

	if slot1.botHelp then
		return
	end

	slot0_0.autoBotHelp = true

	if getProxy(SettingsProxy):isTipAutoBattle() then
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			toggleStatus = true,
			showStopRemind = true,
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_auto"),
			custom = {
				{
					text = "text_iknow",
					sound = SFX_CANCEL,
					onCallback = function ()
						if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
							getProxy(SettingsProxy):setAutoBattleTip()
						end
					end
				}
			},
			onClose = function ()
				slot0_0.autoBotHelp = false

				if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
					getProxy(SettingsProxy):setAutoBattleTip()
				end
			end
		})
	end

	slot1.botHelp = true
end

slot0_0.GetAutoBotMark = function(slot0)
	if slot0 == SYSTEM_WORLD or slot0 == SYSTEM_WORLD_BOSS then
		return "_" .. SYSTEM_WORLD
	elseif slot0 == SYSTEM_GUILD then
		return "_" .. SYSTEM_GUILD
	else
		return ""
	end
end

return slot0_0
