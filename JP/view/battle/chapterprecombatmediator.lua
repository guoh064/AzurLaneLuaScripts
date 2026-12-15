local slot0_0
slot0_0 = class("ChapterPreCombatMediator", import("..base.ContextMediator"))
slot0_0.ON_START = "ChapterPreCombatMediator:ON_START"
slot0_0.ON_SWITCH_SHIP = "ChapterPreCombatMediator:ON_SWITCH_SHIP"
slot0_0.ON_SWITCH_FLEET = "ChapterPreCombatMediator:ON_SWITCH_FLEET"
slot0_0.ON_OP = "ChapterPreCombatMediator:ON_OP"
slot0_0.ON_AUTO = "ChapterPreCombatMediator:ON_AUTO"
slot0_0.ON_SUB_AUTO = "ChapterPreCombatMediator:ON_SUB_AUTO"
slot0_0.GET_CHAPTER_DROP_SHIP_LIST = "ChapterPreCombatMediator:GET_CHAPTER_DROP_SHIP_LIST"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1:bind(slot0_0.GET_CHAPTER_DROP_SHIP_LIST, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GET_CHAPTER_DROP_SHIP_LIST, {
			chapterId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SWITCH_SHIP, function (slot0, slot1)
		slot2 = getProxy(ChapterProxy)
		slot3 = slot2:getActiveChapter()

		slot3.fleet:synchronousShipIndex(slot1)
		slot2:updateChapter(slot3, ChapterConst.DirtyFleet)
	end)
	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_SUB_AUTO, function (slot0, slot1)
		slot0_1:onAutoSubBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0)
		local slot1, slot2_2, slot3_2
		slot1 = getProxy(ChapterProxy):getActiveChapter()
		slot2_2 = slot1.fleet
		slot3_2 = slot1:getStageId(slot2_2.line.row, slot2_2.line.column)

		seriesAsync({
			function (slot0_3)
				local slot1
				slot1 = {}

				for slot5, slot6 in pairs(slot2_2.ships) do
					table.insert(slot1, slot6)
				end

				Fleet.EnergyCheck(slot1, slot2_2.name, function (slot0)
					if slot0 then
						slot0_3()
					end
				end)
			end,
			function (slot0)
				local slot3
				if getProxy(PlayerProxy):getRawData():GoldMax(1) then
					slot3 = pg.MsgboxMgr.GetInstance()

					slot3:ShowMsgBox({
						content = i18n("gold_max_tip_title") .. i18n("resource_max_tip_battle"),
						onYes = slot0
					})
				else
					slot0()
				end
			end
		}, function ()
			slot0_1:sendNotification(GAME.BEGIN_STAGE, {
				system = SYSTEM_SCENARIO,
				stageId = slot3_2
			})
		end)
	end)
	slot0_1:bind(slot0_0.ON_OP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CHAPTER_OP, slot1)
	end)

	slot1 = getProxy(ChapterProxy)
	slot2 = slot1:getActiveChapter()
	slot3 = slot2.fleet

	slot0_1.viewComponent:setSubFlag(slot1.getSubAidFlag(slot2, slot2:getStageId(slot3.line.row, slot3.line.column)))
	slot0_1.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getRawData())
	slot0_1:display()
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle
	})
end

slot0_0.onAutoSubBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = slot1.isOn,
		toggle = slot1.toggle
	})
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.BEGIN_STAGE_ERRO,
		GAME.CHAPTER_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getRawData())
	elseif slot2 == GAME.BEGIN_STAGE_ERRO then
		setActive(slot0_1.viewComponent._startBtn, true)

		if slot3 == 3 then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = true,
				content = i18n("battle_preCombatMediator_timeout"),
				onYes = function ()
					slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
				end
			})
		end
	elseif slot2 == GAME.CHAPTER_OP_DONE and (slot3.type == ChapterConst.OpStrategy or slot3.type == ChapterConst.OpRepair or slot3.type == ChapterConst.OpRequest) then
		slot0_1:display()
	end
end

slot0_0.display = function(slot0)
	slot0.viewComponent:updateChapter(getProxy(ChapterProxy):getActiveChapter())
end

return slot0_0
