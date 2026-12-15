local slot0_0
slot0_0 = class("DecodeMiniGameView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "DecodeGameUI"
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.controller = DecodeGameController.New()

	slot0_1.controller.view:SetUI(slot0_1._tf)
	slot0_1.controller:SetCallback(function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, function (slot0)
		if slot0_1:GetMGHubData().count > 0 then
			slot0_1:StoreDataToServer(slot0_1.controller:GetSaveData())

			slot0_1.onGetAward = slot0

			slot0_1:SendSuccess(0)
		end
	end, function ()
		local slot0
		slot0 = slot0_1:GetMGHubData()

		if slot0.ultimate == 0 then
			pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = slot0.id,
				cmd = MiniGameOPCommand.CMD_ULTIMATE,
				args1 = {}
			})
		end
	end)
	slot0_1.controller:SetUp(slot0_1:PackData())
end

slot0_0.GetData = function(slot0, slot1)
	local slot2, slot4, slot5, slot6, slot7, slot3_1
	slot2 = PlayerPrefs.GetInt("DecodeGameMapId", 1)
	slot3_1 = slot1:GetRuntimeData("elements")

	slot4 = function()
		for slot3 = 1, 60 do
			if not table.contains(slot3_1, slot3) then
				table.insert(slot3_1, slot3)

				break
			end
		end
	end

	slot5 = function()
		table.remove(slot3_1, 1)
	end

	if #slot3_1 ~= slot0.usedtime then
		slot6 = slot0.usedtime - #slot3_1

		for slot10 = 1, slot6 do
			slot4()
		end

		slot7 = #slot3_1 - slot0.usedtime

		for slot11 = 1, slot7 do
			slot5()
		end
	end

	return {
		mapId = slot2,
		unlocks = slot3_1,
		canUseCnt = slot0.count,
		passwords = DecodeGameConst.MAPS_PASSWORD,
		isFinished = slot0.ultimate > 0
	}
end

slot0_0.PackData = function(slot0)
	return slot0_0.GetData(slot0:GetMGHubData(), slot0:GetMGData())
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE and slot0.onGetAward then
		slot0.onGetAward()

		slot0.onGetAward = nil
	end
end

slot0_0.willExit = function(slot0)
	PlayerPrefs.SetInt("DecodeGameMapId", slot0.controller.mapId or 1)
	PlayerPrefs.Save()
	slot0.controller:Dispose()
end

return slot0_0
