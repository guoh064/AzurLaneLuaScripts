local slot0, slot1_0
slot0 = class("MainCrusingActSequence")
slot1_0 = false

slot0.Execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)
	slot4 = {}

	if slot3_1 and not slot3_1:isEnd() then
		table.insert(slot4, function (slot0)
			slot0_1:CheckCrusingAct(slot3_1, slot0)
		end)

		if PlayerPrefs.GetInt("cursing_first_enter_scene:" .. slot3_1.id, 0) == 0 then
			table.insert(slot4, function (slot0)
				PlayerPrefs.SetInt("cursing_first_enter_scene:" .. slot3_1.id, 1)
				slot0_1:ShowWindow(slot0)
			end)
		end

		table.insert(slot4, function (slot0_2)
			local slot5, slot6, slot2_2
			if slot1_0 then
				slot0_2()

				return
			end

			slot2_2 = math.floor((slot3_1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()) / 86400)

			if PlayerPrefs.GetInt("crusing_last_remind_day_" .. slot2_2) == 1 then
				slot0_2()

				return
			end

			slot1_0 = true
			slot5 = i18n("cruise_title_" .. pg.battlepass_event_pt[slot3_1.id].map_name)

			if slot2_2 <= pg.gameset.world_cruise_due_days.key_value then
				slot6 = pg.MsgboxMgr.GetInstance()

				slot6:ShowMsgBox({
					hideNo = true,
					showStopRemind = true,
					toggleStatus = true,
					content = i18n("world_cruise_due_tips", slot5, slot2_2),
					onYes = function ()
						if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
							PlayerPrefs.SetInt("crusing_last_remind_day_" .. slot2_2, 1)
						end

						slot0_2()
					end,
					onClose = function ()
						if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
							PlayerPrefs.SetInt("crusing_last_remind_day_" .. slot2_2, 1)
						end

						slot0_2()
					end
				})
			else
				slot0_2()
			end
		end)
	end

	seriesAsync(slot4, slot1)
end

slot0.ShowWindow = function(slot0, slot1)
	pg.m02:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = getProxy(ContextProxy):getCurrentContext(),
		context = Context.New({
			mediator = CrusingWindowMediator,
			viewComponent = CrusingWindowLayer2,
			data = {
				onClose = slot1
			}
		})
	})
end

slot0.CheckCrusingAct = function(slot0, slot1, slot2)
	local slot4, slot5
	slot3 = PlayerPrefs.GetInt(string.format("crusing_%d_last_time", slot1.id), 3)
	slot4 = slot1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()
	slot5 = slot1:GetCrusingUnreceiveAward()

	if #slot5 > 0 and math.floor(slot4 / 86400) < slot3 then
		PlayerPrefs.SetInt(string.format("crusing_%d_last_time", slot1.id), math.floor(slot4 / 86400))
		slot0:ShowMsg(slot5, slot4, slot2)
	else
		slot2()
	end
end

slot0.ShowMsg = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot2 < 86400 then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("battlepass_acquire_attention", math.floor(slot2 / 86400), math.floor(slot2 % 86400 / 3600)),
			items = slot1,
			onYes = function ()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
			end,
			yesText = i18n("msgbox_text_forward"),
			onNo = function ()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
			end
		})
	else
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("battlepass_acquire_attention", math.floor(slot2 / 86400), math.floor(slot2 % 86400 / 3600)),
			items = slot1,
			onYes = function ()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
			end,
			yesText = i18n("msgbox_text_forward"),
			onNo = slot3
		})
	end
end

return slot0
