EventConst = require("view/event/EventConst")
slot0 = class("EventMediator", import("..base.ContextMediator"))

slot0.register = function(slot0_1)
	slot0_1:bind(EventConst.EVENT_LIST_UPDATE, function (slot0)
		slot0_1:updateEventList(true)
	end)
	slot0_1:bind(EventConst.EVENT_OPEN_DOCK, function (slot0, slot1)
		local slot4, slot5, slot6, slot7
		if not slot0_1.contextData.selectedEventId then
			return
		end

		slot4 = {}

		for slot8, slot9 in pairs(getProxy(BayProxy):getRawData()) do
			if not table.contains(slot1.template.ship_type, slot9:getShipType()) or slot9:isActivityNpc() then
				table.insert(slot4, slot8)
			end
		end

		slot5, slot6, slot7 = slot0_1:getDockCallbackFuncs(slot1)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 1,
			useBlackBlock = true,
			selectedMax = 6,
			ignoredIds = slot4,
			selectedIds = slot1 and slot1.shipIds or {},
			onShip = slot5,
			confirmSelect = slot6,
			onSelected = slot7,
			leftTopInfo = i18n("word_operation"),
			hideTagFlags = ShipStatus.TAG_HIDE_EVENT,
			blockTagFlags = ShipStatus.TAG_BLOCK_EVENT
		})
	end)
	slot0_1:bind(EventConst.EVENT_FLUSH_ALL, function (slot0)
		slot0_1:sendNotification(GAME.EVENT_FLUSH_ALL)
	end)
	slot0_1:bind(EventConst.EVENT_START, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EVENT_START, {
			event = slot1
		})
	end)
	slot0_1:bind(EventConst.EVENT_GIVEUP, function (slot0, slot1_2)
		local slot2
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			content = i18n("event_confirm_giveup"),
			onYes = function ()
				slot0_1:sendNotification(GAME.EVENT_GIVEUP, {
					id = slot1_2.id
				})
			end
		})
	end)
	slot0_1:bind(EventConst.EVENT_FINISH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EVENT_FINISH, {
			id = slot1.id
		})
	end)
	slot0_1:updateEventList(false, slot0_1.contextData.eventList)
	getProxy(EventProxy):FlushIfDirty()
end

slot0.listNotificationInterests = function(slot0)
	return {
		GAME.EVENT_LIST_UPDATE,
		GAME.EVENT_FINISH_UPDATE,
		GAME.EVENT_SHOW_AWARDS,
		GAME.ON_RECONNECTION
	}
end

slot0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.EVENT_LIST_UPDATE then
		slot0_1:updateEventList(true)
	elseif slot2 == GAME.EVENT_FINISH_UPDATE then
		slot0_1:updateEventList(true)
	elseif slot2 == GAME.ON_RECONNECTION then
		getProxy(EventProxy):FlushIfDirty()
	elseif slot2 == GAME.EVENT_SHOW_AWARDS then
		local slot4_1
		slot4_1 = nil
		slot4_1 = coroutine.wrap(function ()
			if #slot3_1.oldShips > 0 then
				slot0_1.viewComponent:emit(BaseUI.ON_SHIP_EXP, {
					title = pg.collection_template[slot3_1.eventId].title,
					oldShips = slot3_1.oldShips,
					newShips = slot3_1.newShips,
					isCri = slot3_1.isCri
				}, slot4_1)
				coroutine.yield()
			end

			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
		end)

		slot4_1()
	end
end

slot0.updateEventList = function(slot0, slot1, slot2)
	local slot4, slot5, slot6
	slot3 = getProxy(BayProxy)
	slot4 = getProxy(EventProxy)
	slot5 = false
	slot4.virgin = slot5
	slot5 = slot2 or slot4:getEventList()

	if not slot2 then
		slot0:keepEditingShips(slot0.contextData.eventList, slot5)
	end

	slot0.contextData.eventList = slot5

	slot0.viewComponent:setEventList(slot0.contextData.eventList)

	if slot1 then
		slot0.viewComponent:updateAll(slot1)
	end

	if getProxy(SettingsProxy):ShouldShowEventActHelp() and _.any(slot0.contextData.eventList, function (slot0)
		return slot0:IsActivityType()
	end) then
		getProxy(SettingsProxy):MarkEventActHelpFlag()

		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_act_event.tip
		})
	end
end

slot0.keepEditingShips = function(slot0, slot1, slot2)
	local slot4, slot5, slot3_1, slot6_1
	slot3_1 = slot0.contextData.selectedEventId

	if not slot1 or not slot3_1 then
		return
	end

	slot4 = underscore.detect(slot1, function (slot0)
		return slot0.id == slot3_1
	end)
	slot5 = underscore.detect(slot2, function (slot0)
		return slot0.id == slot3_1
	end)

	if not slot4 or not slot5 or slot4:GetState() ~= EventInfo.StateNone or slot5:GetState() ~= EventInfo.StateNone or #slot4.shipIds == 0 then
		return
	end

	slot6_1 = getProxy(EventProxy)
	slot6_1 = slot6_1:getActiveShipIds()

	slot5:setShipIds(underscore.filter(slot4.shipIds, function (slot0)
		return not table.contains(slot6_1, slot0)
	end))
end

slot0.getDockCallbackFuncs = function(slot0, slot1_1)
	return function (slot0, slot1, slot2)
		slot3, slot4 = ShipStatus.ShipStatusCheck("inEvent", slot0, slot1)

		if not slot3 then
			return slot3, slot4
		end

		slot5 = getProxy(BayProxy)

		for slot9, slot10 in ipairs(slot2) do
			if slot0:isSameKind(slot5:getShipById(slot10)) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		slot1_1:setShipIds(slot0)
	end
end

return slot0
