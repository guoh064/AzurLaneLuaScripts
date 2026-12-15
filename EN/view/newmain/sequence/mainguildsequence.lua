slot0 = class("MainGuildSequence")

slot0.Ctor = function(slot0)
	slot0.ignores = {}
	slot0.refreshTime = pg.TimeMgr.GetInstance():GetServerTime()
end

slot0.Execute = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(GuildProxy):getRawData()

	if not slot2 then
		slot1()

		return
	end

	slot3 = slot2:GetActiveEvent()

	if not slot3 or not slot3:IsParticipant() then
		slot1()

		return
	end

	slot4, slot5 = slot3:AnyMissionFirstFleetCanFroamtion()

	if slot4 and slot5 and table.contains(slot0.ignores, slot5.id) then
		slot1()

		return
	end

	if slot4 then
		slot0:Notify(slot1)
	elseif pg.TimeMgr.GetInstance():GetServerTime() - slot0.refreshTime > 900 then
		slot0:RefreshEvent(slot3, false, slot1)
	else
		slot0:Notify(slot1)
	end
end

slot0.RefreshEvent = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4_1
	slot4_1 = slot1_1:GetUnlockMission()

	if slot4_1 and (not slot2 or slot4_1.id ~= slot2.id) then
		pg.m02:sendNotification(GAME.GUILD_REFRESH_MISSION, {
			force = true,
			id = slot4_1.id,
			callback = function ()
				slot0_1:RefreshEvent(slot1_1, slot4_1, slot3_1)
			end
		})

		slot0_1.refreshTime = pg.TimeMgr.GetInstance():GetServerTime()
	else
		slot0_1:Notify(slot3_1)
	end
end

slot0.Notify = function(slot0_1, slot1)
	local slot2
	slot2 = pg.GuildMsgBoxMgr.GetInstance()

	slot2:Notification({
		condition = function ()
			local slot2, slot3
			slot2, slot3 = getProxy(GuildProxy):getRawData():GetActiveEvent():AnyMissionFirstFleetCanFroamtion()

			if slot2 and not table.contains(slot0_1.ignores, slot3.id) then
				table.insert(slot0_1.ignores, slot3.id)

				return true
			end

			return false
		end,
		content = i18n("guild_operation_event_occurrence"),
		OnYes = function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD, {
				page = "battle"
			})
		end,
		OnNo = slot1
	})
end

slot0.Dispose = function(slot0)
	slot0.ignores = {}
	slot0.refreshTime = nil
end

return slot0
