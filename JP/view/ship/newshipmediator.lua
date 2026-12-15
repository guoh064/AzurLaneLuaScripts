local slot0_0
slot0_0 = class("NewShipMediator", import("..base.ContextMediator"))
slot0_0.ON_LOCK = "NewShipMediator:ON_LOCK"
slot0_0.ON_EXIT = "NewShipMediator:ON_EXIT"
slot0_0.ON_SKILLINFO = "NewShipMediator:ON_SKILLINFO"
slot0_0.ON_EVALIATION = "NewShipMediator:ON_EVALIATION"
slot0_0.ON_SKIP_BATCH = "NewShipMediator:ON_SKIP_BATCH"
slot0_0.SKIP_TYPE = {
	CHAPTER_AUTO_AWARD = 2,
	BUILD = 1
}

slot0_0.register = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1.contextData.ship
	slot0_1.fromRemould = slot0_1.contextData.fromRemould

	assert(slot1, "必须存在船")

	slot0_1.showTrans = slot1:isRemoulded()

	slot0_1.viewComponent:setShip(slot1)
	slot0_1:bind(slot0_0.ON_EXIT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(slot0_1.contextData.onExit or GAME.REMOVE_LAYERS, {
			context = getProxy(ContextProxy):getCurrentContext():getContextByMediator(slot0_1.class)
		})
	end)
	slot0_1:bind(slot0_0.ON_SKIP_BATCH, function (slot0, slot1)
		if slot1 == slot0_0.SKIP_TYPE.BUILD then
			getProxy(BuildShipProxy):setSkipBatchBuildFlag(true)
		elseif slot1 == slot0_0.SKIP_TYPE.CHAPTER_AUTO_AWARD then
			getProxy(ChapterAutoProxy):SetSkipBatchBuildFlag(true)
		end

		slot0_1:sendNotification(slot0_1.contextData.onExit or GAME.REMOVE_LAYERS, {
			context = getProxy(ContextProxy):getCurrentContext():getContextByMediator(slot0_1.class)
		})
	end)
	slot0_1:bind(slot0_0.ON_LOCK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.UPDATE_LOCK, {
			ship_id_list = slot1,
			is_locked = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SKILLINFO, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = SkillInfoMediator,
			viewComponent = SkillInfoLayer,
			data = {
				fromNewShip = true,
				skillOnShip = slot2,
				skillId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_EVALIATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FETCH_EVALUATION, slot1)
	end)

	slot3 = getProxy(PlayerProxy):getData()

	if slot1:getRarity() >= 4 and not slot3:GetCommonFlag(GAME_RESTOREVIEW_ALREADY) then
		pg.SdkMgr.GetInstance():StoreReview()
		slot0_1:sendNotification(GAME.COMMON_FLAG, {
			flagID = GAME_RESTOREVIEW_ALREADY
		})
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.UPDATE_LOCK_DONE,
		GAME.FETCH_EVALUATION_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.UPDATE_LOCK_DONE then
		slot0.viewComponent:UpdateLockButton(slot3:GetLockState())
		slot0.viewComponent:updateShip(slot3)
	elseif slot2 == GAME.FETCH_EVALUATION_DONE then
		if slot0.fromRemould then
			return
		end

		slot0:addSubLayers(Context.New({
			mediator = ShipEvaluationMediator,
			viewComponent = ShipEvaluationLayer,
			data = {
				groupId = slot3,
				showTrans = slot0.showTrans
			}
		}))
	end
end

return slot0_0
