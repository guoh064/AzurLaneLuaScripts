slot0 = class("CurlingGamePage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.progressTpl = slot0._tf:Find("ProgressTpl")
	slot0.progressTplContainer = slot0._tf:Find("ProgressList")
	slot0.progressUIItemList = UIItemList.New(slot0.progressTplContainer, slot0.progressTpl)
	slot0.goBtn = slot0._tf:Find("GoBtn")
end

slot0.OnDataSetting = function(slot0)
	slot2 = getProxy(MiniGameProxy):GetHubByHubId(slot0.activity:getConfig("config_id"))
	slot0.needCount = slot2:getConfig("reward_need")
	slot0.leftCount = slot2.count
	slot0.playedCount = slot2.usedtime
	slot0.isGotAward = slot2.ultimate > 0
	slot0.curDay = slot0.leftCount + slot0.playedCount
end

slot0.OnFirstFlush = function(slot0_1)
	slot0_1.progressUIItemList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1
			slot3 = slot2:Find("Unlocked")
			slot4 = slot2:Find("Finished")

			setActive(slot2:Find("Current"), slot1 == slot0_1.playedCount)

			if slot1 <= slot0_1.curDay then
				setActive(slot3, slot0_1.playedCount < slot1)
				setActive(slot4, slot1 <= slot0_1.playedCount and slot1 ~= slot0_1.needCount)
			else
				setActive(slot3, false)
				setActive(slot4, false)
			end
		end
	end)
	slot0_1.progressUIItemList:align(slot0_1.needCount)
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 33)
	end, SFX_PANEL)
	slot0_1:tryGetFinalAward()
end

slot0.OnUpdateFlush = function(slot0)
end

slot0.OnDestroy = function(slot0)
end

slot0.tryGetFinalAward = function(slot0)
	local slot2
	slot2 = getProxy(MiniGameProxy):GetHubByHubId(slot0.activity:getConfig("config_id"))
	slot5 = slot2.ultimate > 0

	if slot2:getConfig("reward_need") <= slot2.usedtime and not slot5 then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot2.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

return slot0
