local slot0_0
slot0_0 = class("ShipBluePrintMediator", import("..base.ContextMediator"))
slot0_0.ON_CLICK_SPEEDUP_BTN = "ShipBluePrintMediator:ON_CLICK_SPEEDUP_BTN"
slot0_0.ON_START = "ShipBluePrintMediator:ON_START"
slot0_0.ON_FINISHED = "ShipBluePrintMediator:ON_FINISHED"
slot0_0.ON_ITEM_UNLOCK = "ShipBluePrintMediator:ON_ITEM_UNLOCK"
slot0_0.ON_FINISH_TASK = "ShipBluePrintMediator:ON_FINISH_TASK"
slot0_0.ON_MOD = "ShipBluePrintMediator:ON_MOD"
slot0_0.ON_PURSUING = "ShipBluePrintMediator:ON_PURSUING"
slot0_0.ON_TASK_OPEN = "ShipBluePrintMediator:ON_TASK_OPEN"
slot0_0.ON_CHECK_TAKES = "ShipBluePrintMediator:ON_CHECK_TAKES"
slot0_0.SHOW_SKILL_INFO = "ShipBluePrintMediator:SHOW_SKILL_INFO"
slot0_0.SET_TECHNOLOGY_VERSION = "ShipBluePrintMediator:SET_TECHNOLOGY_VERSION"
slot0_0.SIMULATION_BATTLE = "ShipBluePrintMediator:SIMULATION_BATTLE"
slot0_0.QUICK_EXCHAGE_BLUEPRINT = "ShipBluePrintMediator:QUICK_EXCHAGE_BLUEPRINT"
slot0_0.FINISH_PHANTOM_QUEST = "ShipBluePrintMediator.FINISH_PHANTOM_QUEST"
slot0_0.OPEN_PHANTOM_LAYER = "ShipBluePrintMediator.OPEN_PHANTOM_LAYER"

slot0_0.register = function(slot0_1)
	local slot1_1
	PlayerPrefs.SetString("technology_day_mark", pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d", true))

	slot1_1 = getProxy(TechnologyProxy)

	if slot0_1.contextData.shipId then
		slot0_1.contextData.shipBluePrintVO = slot1_1:getBluePrintById(getProxy(BayProxy):getShipById(slot0_1.contextData.shipId).groupId)
	elseif slot0_1.contextData.shipGroupId then
		slot0_1.contextData.shipBluePrintVO = slot1_1:getBluePrintById(slot0_1.contextData.shipGroupId)
	end

	slot0_1:bind(slot0_0.ON_CLICK_SPEEDUP_BTN, function ()
		slot0_1:addSubLayers(Context.New({
			viewComponent = TecSpeedUpLayer,
			mediator = TecSpeedUpMediator
		}))
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BUILD_SHIP_BLUEPRINT, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_FINISHED, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FINISH_SHIP_BLUEPRINT, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_ITEM_UNLOCK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ITEM_LOCK_SHIP_BLUPRINT, {
			id = slot1,
			itemId = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_FINISH_TASK, function (slot0, slot1_2)
		local slot2, slot4
		slot2 = Task.New({
			id = slot1_2
		})

		if slot2:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				content = i18n("blueprint_commit_tip", getDropInfo({
					{
						DROP_TYPE_ITEM,
						tonumber(slot2:getConfig("target_id")),
						slot2:getConfig("target_num")
					}
				})),
				onYes = function ()
					slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1_2)
				end
			})
		elseif slot2:getConfig("sub_type") == TASK_SUB_TYPE_PLAYER_RES then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				content = i18n("blueprint_commit_tip", getDropInfo({
					{
						DROP_TYPE_RESOURCE,
						tonumber(slot2:getConfig("target_id")),
						slot2:getConfig("target_num")
					}
				})),
				onYes = function ()
					slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1_2)
				end
			})
		else
			slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1_2)
		end
	end)
	slot0_1:bind(slot0_0.ON_MOD, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.MOD_BLUEPRINT, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_PURSUING, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.PURSUING_BLUEPRINT, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_OPEN, function (slot0, slot1)
		if not getProxy(TaskProxy):isFinishPrevTasks(slot1) then
			return
		end

		slot0_1:sendNotification(GAME.TRIGGER_TASK, slot1)
	end)
	slot0_1:bind(slot0_0.ON_CHECK_TAKES, function (slot0, slot1)
		local slot2, slot3
		slot2 = getProxy(TechnologyProxy)
		slot3 = slot2:getBluePrintById(slot1)

		if slot3:isFinishedAllTasks() then
			slot3:finish()
			slot2:updateBluePrint(slot3)
		end
	end)
	slot0_1:bind(slot0_0.SHOW_SKILL_INFO, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = SkillInfoMediator,
			viewComponent = SkillInfoLayer,
			data = {
				skillOnShip = slot2,
				skillId = slot1,
				onExit = slot3
			}
		}))
	end)
	slot0_1:bind(slot0_0.SET_TECHNOLOGY_VERSION, function (slot0, slot1)
		slot1_1:setVersion(slot1)
	end)
	slot0_1:bind(slot0_0.SIMULATION_BATTLE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_SIMULATION,
			stageId = slot1
		})
	end)
	slot0_1:bind(slot0_0.QUICK_EXCHAGE_BLUEPRINT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.QUICK_EXCHANGE_BLUEPRINT, slot1)
	end)
	slot0_1:bind(slot0_0.FINISH_PHANTOM_QUEST, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.FINISH_PHANTOM_QUEST, {
			bluePrintId = slot1,
			questId = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_PHANTOM_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = DockyardMediator,
			viewComponent = DockyardScene,
			data = {
				mode = DockyardScene.MODE_SHIP_PHANTOM,
				techVersion = slot1
			},
			onRemoved = function ()
				slot0_1.viewComponent:changeEffectVisible(true)
				slot0_1.viewComponent:updateMod()
			end
		}))
		slot0_1.viewComponent:changeEffectVisible(false)
	end)
	slot0_1.viewComponent:setShipBluePrints(slot1_1:getBluePrints())
	slot0_1.viewComponent:setShipVOs(getProxy(BayProxy):getRawData())
	slot0_1.viewComponent:setVersion(slot1_1:getVersion())
	slot0_1.viewComponent:setTaskVOs(getProxy(TaskProxy):getTasksForBluePrint())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BUILD_SHIP_BLUEPRINT_DONE,
		TechnologyProxy.BLUEPRINT_UPDATED,
		TaskProxy.TASK_ADDED,
		TaskProxy.TASK_UPDATED,
		TaskProxy.TASK_REMOVED,
		TaskProxy.TASK_DELETE,
		GAME.SUBMIT_TASK_DONE,
		GAME.FINISH_SHIP_BLUEPRINT_DONE,
		GAME.ITEM_LOCK_SHIP_BLUPRINT_DONE,
		GAME.STOP_BLUEPRINT_DONE,
		GAME.MOD_BLUEPRINT_DONE,
		BayProxy.SHIP_ADDED,
		BayProxy.SHIP_UPDATED,
		GAME.BEGIN_STAGE_DONE,
		GAME.MOD_BLUEPRINT_ANIM_LOCK,
		GAME.PURSUING_RESET_DONE,
		GAME.QUICK_EXCHANGE_BLUEPRINT_DONE,
		GAME.FINISH_PHANTOM_QUEST_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == TechnologyProxy.BLUEPRINT_UPDATED then
		slot0_1.viewComponent:updateShipBluePrintVO(slot3)
	elseif slot2 == GAME.EXCHANG_BLUEPRINT_DONE then
		slot0_1.viewComponent:clearSelected()
		slot0_1.viewComponent:updateExchangeItems()
		slot0_1.viewComponent:updateBuildInfo()
	elseif slot2 == TaskProxy.TASK_ADDED or TaskProxy.TASK_UPDATED == slot2 or TaskProxy.TASK_REMOVED == slot2 or TaskProxy.TASK_DELETE == slot2 then
		slot0_1.viewComponent:setTaskVOs(getProxy(TaskProxy):getTasksForBluePrint())
		slot0_1.viewComponent:updateTaskList()
		slot0_1.viewComponent:updateTasksProgress()
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot4 = slot0_1.contextData.shipBluePrintVO

		if slot4 and slot4:isDeving() and slot4:isFinishedAllTasks() then
			slot5 = getProxy(TechnologyProxy)
			slot6 = slot5:getBluePrintById(slot4.id)

			slot6:finish()
			slot5:updateBluePrint(slot6)
		end
	elseif slot2 == GAME.FINISH_SHIP_BLUEPRINT_DONE or slot2 == GAME.ITEM_LOCK_SHIP_BLUPRINT_DONE then
		slot0_1:addSubLayers(Context.New({
			mediator = NewShipMediator,
			viewComponent = NewShipLayer,
			data = {
				ship = slot3.ship,
				canSkipBatch = slot3.canSkipBatch
			},
			onRemoved = function ()
				pg.NewStoryMgr.GetInstance():Play("FANGAN2", function ()
					if not pg.NewStoryMgr.GetInstance():IsPlayed("PHANTOM_HELP") then
						pg.NewGuideMgr.GetInstance():Play("PHANTOM_HELP")
						pg.m02:sendNotification(GAME.STORY_UPDATE, {
							storyId = "PHANTOM_HELP"
						})
					end
				end)
			end
		}))
	elseif GAME.STOP_BLUEPRINT_DONE == slot2 then
		slot0_1.viewComponent:clearTimers(slot3.id)
	elseif GAME.MOD_BLUEPRINT_DONE == slot2 then
		slot0_1.viewComponent:doModAnim(slot3.oldBluePrint, slot3.newBluePrint)
		slot0_1.viewComponent:updateAllPursuingCostTip()
	elseif slot2 == BayProxy.SHIP_ADDED or BayProxy.SHIP_UPDATED == slot2 then
		slot0_1.viewComponent:setShipVOs(getProxy(BayProxy):getRawData())
	elseif GAME.BUILD_SHIP_BLUEPRINT_DONE == slot2 then
		slot0_1.viewComponent:buildStartAni("researchStartWindow")
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == GAME.MOD_BLUEPRINT_ANIM_LOCK then
		slot0_1.viewComponent.noUpdateMod = true
	elseif slot2 == GAME.PURSUING_RESET_DONE then
		-- Nothing
	elseif slot2 == GAME.QUICK_EXCHANGE_BLUEPRINT_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3, function ()
			slot0_1.viewComponent:updateShipBluePrintVO()
		end)
	elseif slot2 == GAME.FINISH_PHANTOM_QUEST_DONE then
		slot0_1.viewComponent:updatePhantomQuest()
	end
end

return slot0_0
