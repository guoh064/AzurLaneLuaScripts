local slot0_0
slot0_0 = class("FushunAdventureView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "FushunAdventureUI"
end

slot0_0.getBGM = function(slot0)
	return FushunAdventureGameConst.BGM_NAME
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.game = FushunAdventureGame.New(slot0_1._go, slot0_1:GetMGHubData(), slot0_1:GetMGData())

	slot0_1.game:SetOnShowResult(function (slot0)
		if slot0_1:GetMGHubData().count > 0 then
			slot0_1:SendSuccess(0)
		end

		if slot0 > ((slot0_1:GetMGData():GetRuntimeData("elements") or {})[1] or 0) then
			slot0_1:StoreDataToServer({
				slot0
			})
		end
	end)
	slot0_1.game:SetOnLevelUpdate(function ()
		slot0_1:CheckAaward()
	end)
	onButton(slot0_1, findTF(slot0_1._go, "back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	slot0_1:CheckAaward()
end

slot0_0.CheckAaward = function(slot0)
	local slot1
	slot1 = slot0:GetMGHubData()
	slot3 = slot1.usedtime
	slot4 = slot1:getConfig("reward_need")

	if slot1.ultimate == 0 and slot4 <= slot3 then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

slot0_0.willExit = function(slot0)
	if slot0.game then
		slot0.game:Dispose()

		slot0.game = nil
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0)
	if slot0.game then
		slot0.game:RefreshLevels()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.game and slot0.game:IsStarting() then
		slot0.game:ShowPauseMsgbox()
	end
end

return slot0_0
