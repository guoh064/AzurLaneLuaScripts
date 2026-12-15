local slot0_0
slot0_0 = class("NewEducateContextMediator", import("view.base.ContextMediator"))

slot0_0.onRegister = function(slot0_1)
	slot0_0.super.onRegister(slot0_1)
	slot0_1:bind(NewEducateBaseUI.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(NewEducateBaseUI.CHANGE_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.CHANGE_SCENE, slot1, ...)
	end)
	slot0_1:bind(NewEducateBaseUI.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(NewEducateBaseUI.ON_DROP, function (slot0, slot1)
		if #slot1.items == 0 then
			existCall(slot1.removeFunc)

			return
		end

		slot0_1:addSubLayers(Context.New({
			mediator = NewEducateDropMediator,
			viewComponent = NewEducateDropLayer,
			data = slot1
		}))
	end)
	slot0_1:bind(NewEducateBaseUI.ON_ITEM, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = NewEducateMsgBoxLayer,
			mediator = NewEducateMsgBoxMediator,
			data = setmetatable({
				type = NewEducateMsgBoxLayer.TYPE.ITEM
			}, {
				__index = slot1
			})
		}))
	end)
	slot0_1:bind(NewEducateBaseUI.ON_BOX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = NewEducateMsgBoxLayer,
			mediator = NewEducateMsgBoxMediator,
			data = setmetatable({
				type = NewEducateMsgBoxLayer.TYPE.BOX
			}, {
				__index = slot1
			})
		}))
	end)
	slot0_1:bind(NewEducateBaseUI.ON_SHOP, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = NewEducateMsgBoxLayer,
			mediator = NewEducateMsgBoxMediator,
			data = setmetatable({
				type = NewEducateMsgBoxLayer.TYPE.SHOP
			}, {
				__index = slot1
			})
		}))
	end)
	slot0_1:bind(NewEducateBaseUI.ON_PRIORITY_STATE, function (slot0, slot1)
		slot0_1:CheckPriorityState(slot1)
	end)

	slot0_1.contextData.char = getProxy(NewEducateProxy):GetCurChar()
end

slot0_0.CheckPriorityState = function(slot0_1, slot1_1)
	local slot2, slot3, slot5
	slot2 = slot0_1.contextData.char:GetFSM()

	if not slot2:CheckPriorityStystem() then
		slot0_1:sendNotification(GAME.NEW_EDUCATE_CHECK_FSM)

		return
	end

	slot3 = slot2:GetPriorityState()
	slot5 = slot3:GetSystemNo()

	switch(slot5, {
		[NewEducatePriorityFSM.SYSTEM.CHOOSE] = function ()
			slot0_1:PriorityChooseHandler(slot1_1)
		end,
		[NewEducatePriorityFSM.SYSTEM.UPGRADE_ENTRY] = function ()
			slot0_1:PriorityUpEntryHandler(slot1_1)
		end,
		[NewEducatePriorityFSM.SYSTEM.REPLACE_TAROT] = function ()
			slot0_1:PriorityReplaceTarotHandler(slot1_1)
		end
	}, function ()
		assert(false, "不合法PriorityFSM状态")
	end)
end

slot0_0.PriorityChooseHandler = function(slot0_1, slot1)
	slot0_1:addSubLayers(Context.New({
		viewComponent = NewEducateChooseLayer,
		mediator = NewEducateChooseMediator,
		data = {
			onExit = function ()
				slot0_1:CheckPriorityState()
			end
		}
	}))
end

slot0_0.PriorityUpEntryHandler = function(slot0_1, slot1)
	slot0_1:addSubLayers(Context.New({
		viewComponent = NewEducateTarotEntryLayer,
		mediator = NewEducateTarotEntryMediator,
		data = {
			type = slot1 and slot1.type or NewEducateTarotEntryLayer.TYPE.DROP,
			onExit = function ()
				slot0_1:CheckPriorityState()
			end
		}
	}))
end

slot0_0.PriorityReplaceTarotHandler = function(slot0_1, slot1)
	slot0_1:addSubLayers(Context.New({
		viewComponent = NewEducateReplaceTarotLayer,
		mediator = NewEducateReplaceTarotMediator,
		data = {
			onExit = function ()
				slot0_1:CheckPriorityState()
			end
		}
	}))
end

return slot0_0
