local slot0_0
slot0_0 = class("AwardInfoMediator", import("..base.ContextMediator"))
slot0_0.ON_DROP = "AwardInfoMediator:ON_DROP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_DROP, function (slot0, slot1, slot2)
		local slot3
		if slot1.type == DROP_TYPE_EQUIP then
			slot0_1:addSubLayers(Context.New({
				mediator = EquipmentInfoMediator,
				viewComponent = EquipmentInfoLayer,
				data = {
					equipmentId = slot1:getConfig("id"),
					type = EquipmentInfoMediator.TYPE_DISPLAY,
					onRemoved = slot2
				}
			}))
		elseif slot1.type == DROP_TYPE_SPWEAPON then
			slot0_1:addSubLayers(Context.New({
				mediator = SpWeaponInfoMediator,
				viewComponent = SpWeaponInfoLayer,
				data = {
					spWeaponConfigId = slot1:getConfig("id"),
					type = SpWeaponInfoLayer.TYPE_DISPLAY,
					onRemoved = slot2
				}
			}))
		else
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				type = MSGBOX_TYPE_SINGLE_ITEM,
				drop = slot1,
				onNo = slot2,
				onYes = slot2
			})
		end
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.STORY_BEGIN,
		GAME.STORY_END,
		GAME.STORY_NEXT
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.STORY_BEGIN or slot2 == GAME.STORY_NEXT then
		slot0.viewComponent:ShowOrHideSpriteMask(false)
	elseif slot2 == GAME.STORY_END then
		slot0.viewComponent:ShowOrHideSpriteMask(true)
	end
end

return slot0_0
