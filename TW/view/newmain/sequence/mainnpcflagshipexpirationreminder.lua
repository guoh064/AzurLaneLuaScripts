local slot0_0
slot0_0 = class("MainNpcFlagShipExpirationReminder")

slot0_0.Execute = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2, slot3, slot4 = slot0:ShouldTip()

	if slot2 then
		slot0_0.Tip = true

		slot0:ShowMsgBox(slot3, slot4, slot1)
	else
		slot1()
	end
end

slot0_0.ShouldTip = function(slot0)
	local slot1, slot9, slot10
	if slot0_0.Tip then
		return false
	end

	slot1 = pg.gameset.npc_tip_time.key_value

	for slot7, slot8 in ipairs(getProxy(PlayerProxy):getRawData():GetCharacters()) do
		slot9 = getProxy(BayProxy):RawGetShipById(slot8)
		slot10 = slot0:GetActivityLeftDay(slot9)

		if slot9 and slot9:isActivityNpc() and slot10 <= slot1 then
			return true, slot9.activityNpc, slot10
		end
	end

	return false
end

slot0_0.GetActivityLeftDay = function(slot0, slot1)
	local slot2
	if not slot1 then
		return 0
	end

	slot2 = getProxy(ActivityProxy):RawGetActivityById(slot1.activityNpc)

	if not slot2 or slot2:isEnd() then
		return 0
	end

	return slot2:GetLeftDay()
end

slot0_0.ShowMsgBox = function(slot0, slot1, slot2, slot3)
	local slot5, slot4_1
	slot4_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_UR_EXCHANGE)

	if not slot4_1 or slot4_1:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		slot3()

		return
	end

	slot5 = pg.MsgboxMgr.GetInstance()

	slot5:ShowMsgBox({
		content = i18n("npc_time_tip", slot2),
		onYes = function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
				coreName = slot4_1:getConfig("page_core"),
				id = slot4_1.id
			})
		end,
		onNo = slot3,
		yesText = i18n("npc_time_skip_btn_txt")
	})
end

return slot0_0
