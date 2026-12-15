local slot0_0
slot0_0 = class("BattleFailTipMediator", import("..base.ContextMediator"))
slot0_0.CHAPTER_RETREAT = "BattleFailTipMediator:CHAPTER_RETREAT"
slot0_0.GO_NAVALTACTICS = "BattleFailTipMediator:GO_NAVALTACTICS"
slot0_0.GO_HIGEST_CHAPTER = "BattleFailTipMediator:GO_HIGEST_CHAPTER"
slot0_0.GO_DOCKYARD_EQUIP = "BattleFailTipMediator:GO_DOCKYARD_EQUIP"
slot0_0.GO_DOCKYARD_SHIP = "BattleFailTipMediator:GO_DOCKYARD_SHIP"

slot0_0.register = function(slot0)
	slot0:initData()
	slot0:bindEvent()
end

slot0_0.initData = function(slot0)
	slot0.mainShips = slot0.contextData.mainShips
	slot0.battleSystem = slot0.contextData.battleSystem
end

slot0_0.bindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.CHAPTER_RETREAT, function (slot0, slot1)
		local slot3, slot4, slot5
		slot3 = getProxy(ChapterProxy):getActiveChapter()
		slot4 = nil
		slot4 = (not slot3 or slot3:getShips()) and slot0_1.mainShips
		slot5 = {}

		for slot9, slot10 in ipairs(slot4) do
			slot5[#slot5 + 1] = slot10.id
		end

		slot0_1.tempShipIDList = slot5

		slot0_1:sendNotification(GAME.CHAPTER_OP, {
			type = ChapterConst.OpRetreat
		})
	end)
	slot0_1:bind(slot0_0.GO_HIGEST_CHAPTER, function (slot0)
		local slot2, slot3
		slot0_1:removeContextBeforeGO()

		slot2, slot3 = getProxy(ChapterProxy):getHigestClearChapterAndMap()

		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.LEVEL, {
			targetChapter = slot2,
			targetMap = slot3
		})
	end)
	slot0_1:bind(slot0_0.GO_DOCKYARD_EQUIP, function (slot0)
		local slot1
		slot0_1:removeContextBeforeGO()

		if not slot0_1.tempShipIDList then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0_1.mainShips) do
				slot1[#slot1 + 1] = slot6.id
			end

			slot0_1.tempShipIDList = slot1
		end

		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.DOCKYARD, {
			priorEquipUpShipIDList = slot0_1.tempShipIDList,
			priorMode = DockyardScene.PRIOR_MODE_EQUIP_UP,
			mode = DockyardScene.MODE_OVERVIEW,
			onClick = function (slot0, slot1)
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
					openEquipUpgrade = true,
					shipId = slot0.id,
					shipVOs = slot1,
					page = ShipViewConst.PAGE.EQUIPMENT
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.GO_DOCKYARD_SHIP, function (slot0)
		local slot1
		slot0_1:removeContextBeforeGO()

		if not slot0_1.tempShipIDList then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0_1.mainShips) do
				slot1[#slot1 + 1] = slot6.id
			end

			slot0_1.tempShipIDList = slot1
		end

		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.DOCKYARD, {
			priorEquipUpShipIDList = slot0_1.tempShipIDList,
			priorMode = DockyardScene.PRIOR_MODE_SHIP_UP,
			mode = DockyardScene.MODE_OVERVIEW,
			onClick = function (slot0, slot1)
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
					shipId = slot0.id,
					shipVOs = slot1,
					page = ShipViewConst.PAGE.INTENSIFY
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.GO_NAVALTACTICS, function (slot0)
		slot0_1:removeContextBeforeGO()
		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.NAVALTACTICS)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.CHAPTER_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot5, slot6, slot7
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.CHAPTER_OP_DONE then
		if slot0.viewComponent.lastClickBtn == BattleFailTipLayer.PowerUpBtn.ShipLevelUp then
			slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

			if slot5 then
				slot6 = slot5:getContextByMediator(ChapterPreCombatMediator)

				if slot6 then
					slot5:removeChild(slot6)
				end

				slot7 = slot5:getContextByMediator(BattleResultMediator)

				if slot7 then
					slot5:removeChild(slot7)
				end
			end

			slot7, slot8 = getProxy(ChapterProxy):getHigestClearChapterAndMap()

			slot0:sendNotification(GAME.GO_BACK, {
				targetChapter = slot7,
				targetMap = slot8
			})
		elseif slot0.viewComponent.lastClickBtn == BattleFailTipLayer.PowerUpBtn.EquipLevelUp then
			slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

			if slot5 then
				slot6 = slot5:getContextByMediator(ChapterPreCombatMediator)

				if slot6 then
					slot5:removeChild(slot6)
				end

				slot7 = slot5:getContextByMediator(BattleResultMediator)

				if slot7 then
					slot5:removeChild(slot7)
				end
			end

			slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.DOCKYARD, {
				priorEquipUpShipIDList = slot0.tempShipIDList,
				priorMode = DockyardScene.PRIOR_MODE_EQUIP_UP,
				mode = DockyardScene.MODE_OVERVIEW,
				onClick = function (slot0, slot1)
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
						openEquipUpgrade = true,
						shipId = slot0.id,
						shipVOs = slot1,
						page = ShipViewConst.PAGE.EQUIPMENT
					})
				end
			})
		elseif slot0.viewComponent.lastClickBtn == BattleFailTipLayer.PowerUpBtn.SkillLevelUp then
			slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

			if slot5 then
				slot6 = slot5:getContextByMediator(ChapterPreCombatMediator)

				if slot6 then
					slot5:removeChild(slot6)
				end

				slot7 = slot5:getContextByMediator(BattleResultMediator)

				if slot7 then
					slot5:removeChild(slot7)
				end
			end

			slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.NAVALTACTICS)
		elseif slot0.viewComponent.lastClickBtn == BattleFailTipLayer.PowerUpBtn.ShipBreakUp then
			slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

			if slot5 then
				slot6 = slot5:getContextByMediator(ChapterPreCombatMediator)

				if slot6 then
					slot5:removeChild(slot6)
				end

				slot7 = slot5:getContextByMediator(BattleResultMediator)

				if slot7 then
					slot5:removeChild(slot7)
				end
			end

			slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.DOCKYARD, {
				priorEquipUpShipIDList = slot0.tempShipIDList,
				priorMode = DockyardScene.PRIOR_MODE_SHIP_UP,
				mode = DockyardScene.MODE_OVERVIEW,
				onClick = function (slot0, slot1)
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
						shipId = slot0.id,
						shipVOs = slot1,
						page = ShipViewConst.PAGE.INTENSIFY
					})
				end
			})
		end

		slot0.tempShipIDList = nil
	end
end

slot0_0.removeContextBeforeGO = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = getProxy(ContextProxy)
	slot2 = slot0.battleSystem

	if slot2 == SYSTEM_SCENARIO then
		slot3 = slot1:getContextByMediator(LevelMediator2)

		if slot3 then
			slot4 = slot3:getContextByMediator(ChapterPreCombatMediator)

			if slot4 then
				slot3:removeChild(slot4)
			end

			slot5 = slot3:getContextByMediator(BattleResultMediator)

			if slot5 then
				slot3:removeChild(slot5)
			end
		end
	elseif slot2 == SYSTEM_ROUTINE or slot2 == SYSTEM_SUB_ROUTINE then
		slot3 = slot1:getContextByMediator(DailyLevelMediator)

		if slot3 then
			slot4 = slot3:getContextByMediator(PreCombatMediator)

			if slot4 then
				slot3:removeChild(slot4)
			end

			slot5 = slot3:getContextByMediator(BattleResultMediator)

			if slot5 then
				slot3:removeChild(slot5)
			end
		end
	elseif slot2 == SYSTEM_DUEL then
		slot3 = slot1:getContextByMediator(MilitaryExerciseMediator)

		if slot3 then
			slot4 = slot3:getContextByMediator(ExercisePreCombatMediator)

			if slot4 then
				slot3:removeChild(slot4)
			end

			slot5 = slot3:getContextByMediator(BattleResultMediator)

			if slot5 then
				slot3:removeChild(slot5)
			end
		end
	elseif slot2 == SYSTEM_HP_SHARE_ACT_BOSS then
		slot3, slot4 = slot1:getContextByMediator(ActivityBossPreCombatMediator)

		if slot3 then
			slot4:removeChild(slot3)
		end
	end
end

return slot0_0
