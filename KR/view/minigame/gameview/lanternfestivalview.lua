local slot0_0
slot0_0 = class("LanternFestivalView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "LanternFestivalUI"
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.controller = LanternRiddlesController.New()

	slot0_1.controller.view:SetUI(slot0_1._tf)
	slot0_1.controller:SetCallBack(function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, function ()
		if slot0_1:GetMGHubData().count > 0 then
			slot0_1:SendSuccess(0)
		end
	end, function ()
		slot0_1:StoreDataToServer(slot0_1.controller:GetSaveData())
	end)
	slot0_1.controller:SetUp(slot0_1:PackData())
end

slot0_0.PackData = function(slot0)
	local slot1, slot2, slot3
	slot1 = 15
	slot2 = slot0:GetMGHubData()
	slot3 = slot0:GetMGData():GetRuntimeData("elements")
	slot4, slot5 = nil

	if slot3 and #slot3 > 0 then
		slot4 = _.slice(slot3, 1, slot1)
		slot5 = _.slice(slot3, slot1 + 1, slot2.usedtime)
	else
		slot4 = {}

		for slot9 = 1, slot1 do
			table.insert(slot4, 0)
		end

		slot5 = {}
	end

	return {
		finishCount = slot2.usedtime,
		unlockCount = slot2.count,
		nextTimes = slot4,
		finishList = slot5
	}
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	local slot2
	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		slot2 = slot0:GetMGHubData()
		slot4 = slot2.usedtime
		slot5 = slot2:getConfig("reward_need")

		if slot2.ultimate == 0 and slot5 <= slot4 then
			pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = slot2.id,
				cmd = MiniGameOPCommand.CMD_ULTIMATE,
				args1 = {}
			})
		end
	end
end

slot0_0.willExit = function(slot0)
	slot0.controller:Dispose()
end

return slot0_0
