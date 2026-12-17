local slot0_0
slot0_0 = class("WorldPortMediator", import("..base.ContextMediator"))
slot0_0.OnOpenBay = "WorldPortMediator.OnOpenBay"
slot0_0.OnTaskGoto = "WorldPortMediator.OnTaskGoto"
slot0_0.OnAccepetTask = "WorldPortMediator.OnAccepetTask"
slot0_0.OnSubmitTask = "WorldPortMediator.OnSubmitTask"
slot0_0.OnReqPort = "WorldPortMediator.OnReqPort"
slot0_0.OnBuyGoods = "WorldPortMediator.OnBuyGoods"
slot0_0.OnBuyNShopGoods = "WorldPortMediator.OnBuyNShopGoods"
slot0_0.RefreshItemList = "WorldPortMediator:RefreshItemList"
slot0_0.OnBulkPurchaseGoods = "WorldPortMediator:OnBulkPurchaseGoods"

slot0_0.register = function(slot0_1)
	local slot1
	slot0_1:bind(slot0_0.OnOpenBay, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMax = 1,
			selectedMin = 0,
			mode = DockyardScene.MODE_WORLD,
			hideTagFlags = ShipStatus.TAG_HIDE_WORLD
		})
	end)
	slot0_1:bind(slot0_0.OnTaskGoto, function (slot0, slot1)
		slot0_1.viewComponent:closeView()
		slot0_1:sendNotification(WorldMediator.OnTriggerTaskGo, {
			taskId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnAccepetTask, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.WORLD_TRIGGER_TASK, {
			taskId = slot1.id,
			portId = slot2
		})
	end)
	slot0_1:bind(slot0_0.OnSubmitTask, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_SUMBMIT_TASK, {
			taskId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.OnReqPort, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_PORT_REQ, {
			mapId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnBuyGoods, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_PORT_SHOPPING, {
			goodsList = {
				[slot1.id] = {
					buyCount = 1,
					vo = slot1
				}
			}
		})
	end)
	slot0_1:bind(slot0_0.OnBuyNShopGoods, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_PORT_NEW_SHOPPING, {
			goodsList = slot1
		})
	end)
	slot0_1:bind(slot0_0.RefreshItemList, function (slot0)
		slot0_1.viewComponent:updateShopGoodList()
	end)
	slot0_1.viewComponent:SetPlayer(getProxy(PlayerProxy):getRawData())

	slot1 = nowWorld()

	slot0_1.viewComponent:SetAtlas(slot1:GetAtlas())
	slot0_1.viewComponent:SetPort(slot1:GetActiveMap():GetPort())
	slot0_1:CheckTaskNotify(slot1:GetTaskProxy())
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[PlayerProxy.UPDATED] = function (slot0, slot1)
			slot0.viewComponent:SetPlayer(getProxy(PlayerProxy):getRawData())
		end,
		[GAME.WORLD_PORT_SHOPPING_DONE] = function (slot0, slot1)
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1:getBody().drops)
			slot0.viewComponent:UpdateCDTip()
		end,
		[GAME.WORLD_PORT_NEW_SHOPPING_DONE] = function (slot0, slot1)
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1:getBody().drops)
		end
	}
end

slot0_0.CheckTaskNotify = function(slot0, slot1)
	for slot6, slot7 in pairs(slot1:getTasks()) do
		if slot7:getState() == WorldTask.STATE_ONGOING and slot7.config.complete_condition == WorldConst.TaskTypeArrivePort then
			slot8 = WBank:Fetch(WorldMapOp)
			slot8.op = WorldConst.OpReqTask

			slot0:sendNotification(GAME.WORLD_MAP_OP, slot8)
		end
	end
end

return slot0_0
