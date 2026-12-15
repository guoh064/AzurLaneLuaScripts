local slot0_0
slot0_0 = class("AtelierCompositeMediator", import("view.base.ContextMediator"))
slot0_0.OPEN_FORMULA = "OPEN_FORMULA"

slot0_0.register = function(slot0_1)
	local slot1
	slot0_1:bind(GAME.COMPOSITE_ATELIER_RECIPE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.COMPOSITE_ATELIER_RECIPE, {
			formulaId = slot0_1.contextData.formulaId,
			items = slot1,
			repeats = slot2
		})
	end)
	slot0_1:bind(AtelierMaterialDetailMediator.SHOW_DETAIL, function (slot0, slot1)
		local slot3
		slot3 = nil

		slot0_1:addSubLayers(Context.New({
			mediator = AtelierMaterialDetailMediator,
			viewComponent = (slot1:GetVersion() ~= 1 or AtelierMaterialDetailLayer) and AtelierMaterialDetailYumiaLayer,
			data = {
				material = slot1
			}
		}))
	end)
	slot0_1.viewComponent:InitView()

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

	slot0_1.viewComponent:SetEnabled(AtelierTools.IsUnlockAtelier(slot1, slot0_1.contextData.versionIndex or 1))
	slot0_1.viewComponent:SetActivity(slot1)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.COMPOSITE_ATELIER_RECIPE_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		slot0_0.OPEN_FORMULA
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.COMPOSITE_ATELIER_RECIPE_DONE then
		slot0.viewComponent:OnCompositeResult(slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_ATELIER_LINK then
			slot0.viewComponent:SetActivity(slot3)
		end
	elseif slot2 == slot0_0.OPEN_FORMULA then
		slot0.viewComponent:OnReceiveFormualRequest(slot3)
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
