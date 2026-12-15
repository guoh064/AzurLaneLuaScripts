local slot0_0
slot0_0 = class("ShipProfileMediator", import("...base.ContextMediator"))
slot0_0.CLICK_ROTATE_BTN = "ShipProfileMediator:CLICK_ROTATE_BTN"
slot0_0.OPEN_CRYPTOLALIA = "ShipProfileMediator:OPEN_CRYPTOLALIA"
slot0_0.OPEN_EQUIP_CODE_SHARE = "ShipProfileMediator.OPEN_EQUIP_CODE_SHARE"
slot0_0.OPEN_PAINTING_SHOW = "ShipProfileMediator.OPEN_PAINTING_SHOW"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = getProxy(CollectionProxy)
	slot2 = getProxy(ShipSkinProxy)
	slot0_1.showTrans = slot0_1.contextData.showTrans
	slot0_1.groupId = slot0_1.contextData.groupId
	slot4 = slot0_1.viewComponent

	slot4:setShipGroup(slot1:getShipGroup(slot0_1.groupId))

	slot4 = slot0_1.viewComponent

	slot4:setShowTrans(slot0_1.showTrans)

	slot4 = slot0_1.viewComponent

	slot4:setOwnedSkinList(slot2:getSkinList())
	slot0_1:bind(slot0_0.OPEN_CRYPTOLALIA, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CRYPTOLALIA, {
			groupId = slot1
		})
	end)
	slot0_1:bind(slot0_0.CLICK_ROTATE_BTN, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = ShipRotateMediator,
			viewComponent = ShipRotateLayer,
			data = {
				shipGroup = slot1,
				showTrans = slot2,
				skin = slot3
			},
			onRemoved = function ()
				setActive(slot0_1.viewComponent.blurPanel, true)
				setActive(slot0_1.viewComponent._tf, true)
			end
		}))
	end)
	slot0_1:bind(ShipProfileScene.SHOW_SKILL_INFO, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = SkillInfoMediator,
			viewComponent = SkillInfoLayer,
			data = {
				skillOnShip = slot2,
				skillId = slot1
			}
		}))
	end)
	slot0_1:bind(ShipProfileScene.SHOW_EVALUATION, function (slot0, slot1, slot2)
		if slot2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("npc_evaluation_tip"))

			return
		end

		slot0_1:sendNotification(GAME.FETCH_EVALUATION, slot1)
	end)
	slot0_1:bind(ShipProfileScene.WEDDING_REVIEW, function (slot0, slot1)
		slot0_1.viewComponent:onWeddingReview(true)
		slot0_1:addSubLayers(Context.New({
			mediator = ProposeMediator,
			viewComponent = ProposeUI,
			data = {
				review = true,
				group = slot1.group,
				skinID = slot1.skinID,
				finishCallback = function ()
					slot0_1.viewComponent:onWeddingReview(false)
				end
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIP_CODE_SHARE, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = EquipCodeShareMediator,
			viewComponent = EquipCodeShareLayer,
			data = {
				shipGroupId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_PAINTING_SHOW, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = PaintingShowMediator,
			viewComponent = PaintingShowScene,
			data = {
				skinId = slot1,
				callback = slot2
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.FETCH_EVALUATION_DONE,
		CollectionProxy.GROUP_INFO_UPDATE,
		ShipSkinProxy.SHIP_SKINS_UPDATE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.FETCH_EVALUATION_DONE then
		slot0:addSubLayers(Context.New({
			mediator = ShipEvaluationMediator,
			viewComponent = ShipEvaluationLayer,
			data = {
				groupId = slot3,
				showTrans = slot0.showTrans
			}
		}))
	elseif slot2 == CollectionProxy.GROUP_INFO_UPDATE then
		slot4 = slot3

		if slot0.groupId == slot4 then
			slot0.viewComponent:setShipGroup(getProxy(CollectionProxy):getShipGroup(slot4))
			slot0.viewComponent:FlushHearts()
		end
	elseif slot2 == ShipSkinProxy.SHIP_SKINS_UPDATE then
		slot0.viewComponent:setOwnedSkinList(getProxy(ShipSkinProxy):getSkinList())
	end
end

return slot0_0
