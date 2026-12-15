slot0 = class("MainOverDueEquipmentSequence", import(".MainSublayerSequence"))

slot0.Execute = function(slot0, slot1)
	local slot2
	slot2 = getProxy(EquipmentProxy):getTimeLimitShipList()

	if #slot2 > 0 then
		slot0:ShowMsgBox({
			item2Row = true,
			itemList = slot2,
			content = i18n("time_limit_equip_destroy_on_ship"),
			onYes = slot1,
			onNo = slot1
		})
	else
		slot1()
	end
end

slot0.ShowMsgBox = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.MsgboxMgr.GetInstance()

	slot2:ShowMsgBox({
		hideNo = true,
		type = MSGBOX_TYPE_ITEM_BOX,
		items = slot1_1.itemList,
		content = slot1_1.content,
		item2Row = slot1_1.item2Row,
		itemFunc = function (slot0)
			slot0_1:ShowItemBox(slot0, function ()
				slot0_1:ShowMsgBox(slot1_1)
			end)
		end
	})
end

slot0.ShowItemBox = function(slot0, slot1, slot2)
	local slot3
	if slot1.type == DROP_TYPE_EQUIP then
		slot0:AddSubLayers(Context.New({
			mediator = EquipmentInfoMediator,
			viewComponent = EquipmentInfoLayer,
			data = {
				equipmentId = slot1:getConfig("id"),
				type = EquipmentInfoMediator.TYPE_DISPLAY,
				onRemoved = slot2
			}
		}))
	elseif slot1.type == DROP_TYPE_SPWEAPON then
		slot0:AddSubLayers(Context.New({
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
end

return slot0
