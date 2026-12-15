local slot0_0
slot0_0 = class("NewEducateMainMediator", import("view.newEducate.base.NewEducateContextMediator"))
slot0_0.OPEN_COLLECT_LAYER = "NewEducateMainMediator.OPEN_COLLECT_LAYER"
slot0_0.ON_SELECT_MIND = "NewEducateMainMediator.ON_SELECT_MIND"
slot0_0.ON_UPGRADE_FAVOR = "NewEducateMainMediator.ON_UPGRADE_FAVOR"
slot0_0.ON_TRIGGER_MAIN_EVENT = "NewEducateMainMediator.ON_TRIGGER_MAIN_EVENT"
slot0_0.ON_REQ_TALENTS = "NewEducateMainMediator.ON_REQ_TALENTS"
slot0_0.ON_REQ_CHOOSE = "NewEducateMainMediator.ON_REQ_CHOOSE"
slot0_0.ON_REQ_TOPICS = "NewEducateMainMediator.ON_REQ_TOPICS"
slot0_0.ON_SELECT_TOPIC = "NewEducateMainMediator.ON_SELECT_TOPIC"
slot0_0.ON_ENTER_ASSESS = "NewEducateMainMediator.ON_ENTER_ASSESS"
slot0_0.ON_SET_ASSESS_RANK = "NewEducateMainMediator.ON_SET_ASSESS_RANK"
slot0_0.ON_STAGE_CHANGE = "NewEducateMainMediator.ON_STAGE_CHANGE"
slot0_0.ON_NEXT_PLAN = "NewEducateMainMediator.ON_NEXT_PLAN"
slot0_0.ON_REQ_MAP = "NewEducateMainMediator.ON_REQ_MAP"
slot0_0.ON_REQ_ENDINGS = "NewEducateMainMediator.ON_REQ_ENDINGS"
slot0_0.ON_RESET = "NewEducateMainMediator.ON_RESET"
slot0_0.ON_SELECT_ENDING = "NewEducateMainMediator.ON_SELECT_ENDING"
slot0_0.ON_START_ENDLESS = "NewEducateMainMediator.ON_START_ENDLESS"
slot0_0.ON_CLEAR_NODE_CHAIN = "NewEducateMainMediator.ON_CLEAR_NODE_CHAIN"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_COLLECT_LAYER, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = NewEducateCollectEntranceMediator,
			viewComponent = NewEducateCollectEntranceLayer
		}))
	end)
	slot0_1:bind(slot0_0.ON_SELECT_MIND, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_SEL_MIND, {
			id = slot0_1.contextData.char.id,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_UPGRADE_FAVOR, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_UPGRADE_FAVOR, {
			id = slot0_1.contextData.char.id,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TRIGGER_MAIN_EVENT, function (slot0)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_MAIN_EVENT, {
			id = slot0_1.contextData.char.id
		})
	end)
	slot0_1:bind(slot0_0.ON_REQ_TALENTS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_TALENTS, {
			id = slot0_1.contextData.char.id,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_REQ_CHOOSE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_CHOOSE, {
			id = slot0_1.contextData.char.id,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_REQ_TOPICS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_TOPICS, {
			id = slot0_1.contextData.char.id,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_TOPIC, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_SEL_TOPIC, {
			id = slot0_1.contextData.char.id,
			topicId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_NEXT_PLAN, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_NEXT_PLAN, {
			rePlay = true,
			id = slot0_1.contextData.char.id
		})
	end)
	slot0_1:bind(slot0_0.ON_ENTER_ASSESS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_ENTER_ASSESS, {
			id = slot0_1.contextData.char.id,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SET_ASSESS_RANK, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_ASSESS, {
			id = slot0_1.contextData.char.id,
			rank = slot1,
			endlessFail = slot2,
			callback = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_STAGE_CHANGE, function (slot0)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_CHANGE_PHASE, {
			id = slot0_1.contextData.char.id
		})
	end)
	slot0_1:bind(slot0_0.ON_REQ_MAP, function (slot0)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_MAP, {
			id = slot0_1.contextData.char.id
		})
	end)
	slot0_1:bind(slot0_0.ON_REQ_ENDINGS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_ENDINGS, {
			id = slot0_1.contextData.char.id,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_RESET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_RESET, {
			id = slot0_1.contextData.char.id,
			difficulty = slot0_1.contextData.char.difficulty,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_ENDING, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_SEL_ENDING, {
			isMain = true,
			id = slot0_1.contextData.char.id,
			endingId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_START_ENDLESS, function (slot0)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_CHANGE_PHASE, {
			id = slot0_1.contextData.char.id
		})
	end)
	slot0_1:bind(slot0_0.ON_CLEAR_NODE_CHAIN, function (slot0)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_CLEAR_NODE_CHAIN, {
			id = slot0_1.contextData.char.id
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		NewEducateProxy.RESOURCE_UPDATED,
		NewEducateProxy.ATTR_UPDATED,
		NewEducateProxy.PERSONALITY_UPDATED,
		NewEducateProxy.TALENT_UPDATED,
		NewEducateProxy.STATUS_UPDATED,
		NewEducateProxy.TAROT_UPDATED,
		NewEducateProxy.NEXT_ROUND,
		GAME.NEW_EDUCATE_SEL_TOPIC_DONE,
		GAME.NEW_EDUCATE_NODE_START,
		GAME.NEW_EDUCATE_NEXT_NODE,
		GAME.NEW_EDUCATE_CHECK_FSM,
		GAME.NEW_EDUCATE_CHECK_PRIORITY_FSM,
		GAME.NEW_EDUCATE_GET_EXTRA_DROP_DONE,
		GAME.NEW_EDUCATE_UPGRADE_FAVOR_DONE,
		GAME.NEW_EDUCATE_REFRESH_DONE,
		GAME.NEW_EDUCATE_ENTER_ASSESS_DONE,
		GAME.NEW_EDUCATE_ASSESS_DONE,
		GAME.NEW_EDUCATE_CHANGE_PHASE_DONE,
		GAME.NEW_EDUCATE_NEXT_PLAN_DONE,
		GAME.NEW_EDUCATE_GET_MAP_DONE,
		GAME.NEW_EDUCATE_SEL_MIND_DONE,
		GAME.NEW_EDUCATE_SEL_ENDING_DONE,
		GAME.NEW_EDUCATE_SET_CALL_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == NewEducateProxy.RESOURCE_UPDATED then
		slot0_1.viewComponent:OnResUpdate()
	elseif slot2 == NewEducateProxy.ATTR_UPDATED then
		slot0_1.viewComponent:OnAttrUpdate()
	elseif slot2 == NewEducateProxy.PERSONALITY_UPDATED then
		slot0_1.viewComponent:OnPersonalityUpdate(slot3_1.number, slot3_1.oldTag)
	elseif slot2 == NewEducateProxy.TALENT_UPDATED then
		slot0_1.viewComponent:OnTalentUpdate()
	elseif slot2 == NewEducateProxy.STATUS_UPDATED then
		slot0_1.viewComponent:OnStatusUpdate()
	elseif slot2 == NewEducateProxy.TAROT_UPDATED then
		slot0_1.viewComponent:OnTarotUpdate()
	elseif slot2 == NewEducateProxy.NEXT_ROUND then
		slot0_1.viewComponent:OnNextRound()
	elseif slot2 == GAME.NEW_EDUCATE_NODE_START then
		slot0_1.viewComponent:OnNodeStart(slot3_1.node)
	elseif slot2 == GAME.NEW_EDUCATE_NEXT_NODE then
		slot0_1.viewComponent:OnNextNode(slot3_1)
	elseif slot2 == GAME.NEW_EDUCATE_CHECK_FSM then
		slot0_1.viewComponent:CheckFSM()
	elseif slot2 == GAME.NEW_EDUCATE_CHECK_PRIORITY_FSM then
		slot0_1:CheckPriorityState()
	elseif slot2 == GAME.NEW_EDUCATE_GET_EXTRA_DROP_DONE then
		if #slot3_1.drops == 0 then
			slot0_1:AddResultLayer(slot3_1)
		else
			slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
				items = slot3_1.drops,
				removeFunc = function ()
					slot0_1:AddResultLayer(slot3_1)
				end
			})
		end
	elseif slot2 == GAME.NEW_EDUCATE_UPGRADE_FAVOR_DONE then
		slot0_1.viewComponent:UpdateFavorInfo()
		slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
			isFavor = true,
			items = slot3_1.drops,
			removeFunc = function ()
				slot0_1.viewComponent:CheckFavorUpgrade(slot3_1.callback)
			end
		})
	elseif slot2 == GAME.NEW_EDUCATE_REFRESH_DONE then
		slot0_1.viewComponent:OnReset()
	elseif slot2 == GAME.NEW_EDUCATE_SEL_TOPIC_DONE then
		slot0_1:StartNodeWithCheckDrops(slot3_1)
	elseif slot2 == GAME.NEW_EDUCATE_ENTER_ASSESS_DONE then
		if #slot3_1.drops == 0 then
			existCall(slot3_1.callback)
		else
			slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
				items = slot3_1.drops,
				removeFunc = slot3_1.callback
			})
		end
	elseif slot2 == GAME.NEW_EDUCATE_ASSESS_DONE then
		seriesAsync({
			function (slot0)
				if #slot3_1.drops == 0 then
					slot0()
				else
					slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
						items = slot3_1.drops,
						removeFunc = slot0
					})
				end
			end
		}, function (slot0)
			if slot3_1.node ~= 0 then
				slot0_1.viewComponent:OnNodeStart(slot3_1.node)
			else
				slot0_1.viewComponent:SeriesCheck()
			end
		end)
	elseif slot2 == GAME.NEW_EDUCATE_CHANGE_PHASE_DONE then
		slot0_1.viewComponent:AddNewRoundDrops(slot3_1.drops)
		slot0_1:CheckFirstNodeExist(slot3_1.node)
	elseif slot2 == GAME.NEW_EDUCATE_NEXT_PLAN_DONE then
		slot4 = function()
			if slot3_1.isFristNode then
				slot0_1.viewComponent:OnNodeStart(slot3_1.node)
			else
				slot0_1.viewComponent:OnNextNode(slot3_1)
			end
		end

		if #slot3_1.drops == 0 then
			slot4()
		else
			slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
				items = slot3_1.drops,
				removeFunc = slot4
			})
		end
	elseif slot2 == GAME.NEW_EDUCATE_GET_MAP_DONE then
		if #slot3_1.drops == 0 then
			slot0_1.viewComponent:CheckFSM()
		else
			slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
				items = slot3_1.drops,
				removeFunc = function ()
					slot0_1.viewComponent:CheckFSM()
				end
			})
		end
	elseif slot2 == GAME.NEW_EDUCATE_SEL_MIND_DONE then
		slot0_1:StartNodeWithCheckDrops(slot3_1)
	elseif slot2 == GAME.NEW_EDUCATE_SEL_ENDING_DONE then
		if slot3_1.isMain then
			slot0_1.viewComponent:OnSelDone(slot3_1.id)
		end
	elseif slot2 == GAME.NEW_EDUCATE_SET_CALL_DONE then
		slot0_1.viewComponent:UpdateCallName()
	end
end

slot0_0.CheckFirstNodeExist = function(slot0, slot1)
	if slot1 == 0 then
		slot0.viewComponent:SeriesCheck()
	else
		slot0.viewComponent:OnNodeStart(slot1)
	end
end

slot0_0.StartNodeWithCheckDrops = function(slot0_1, slot1_1)
	if #slot1_1.drops == 0 then
		slot0_1.viewComponent:OnNodeStart(slot1_1.node)
	else
		slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
			items = slot1_1.drops,
			removeFunc = function ()
				slot0_1.viewComponent:OnNodeStart(slot1_1.node)
			end
		})
	end
end

slot0_0.AddResultLayer = function(slot0_1, slot1)
	if #slot1.scheduleDrops > 0 then
		slot0_1:addSubLayers(Context.New({
			viewComponent = NewEducateScheduleResultLayer,
			mediator = NewEducateScheduleResultMediator,
			data = {
				drops = slot1.scheduleDrops,
				onExit = function ()
					slot0_1.viewComponent:CheckFSM()
				end
			}
		}))
	else
		slot0_1.viewComponent:CheckFSM()
	end
end

return slot0_0
