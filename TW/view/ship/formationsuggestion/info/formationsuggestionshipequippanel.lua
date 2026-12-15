local slot0_0
slot0_0 = class("FormationSuggestionShipEquipPanel", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	setText(slot0_1.uiCopyText, i18n("formation_suggestion_info_equip_copy"))
	setScrollText(slot0_1.uiSpUnownedText, i18n("equipcode_equipment_unowned"))
	onButton(slot0_1, slot0_1.uiCopyBtn, function ()
		local slot0
		slot0 = {}

		for slot4, slot5 in ipairs(slot0_1.equipDataList[1]) do
			table.insert(slot0, Equipment.New({
				id = slot5[1],
				config_id = slot5[1] + slot5[2],
				skinId = slot5[1]
			}))
		end

		UniPasteBoard.SetClipBoardString(buildEquipAndSpCode(slot0, SpWeapon.New({
			id = slot0_1.equipDataList[2][1][1] + slot0_1.equipDataList[2][1][2]
		})))
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_export_success"))
	end, SFX_PANEL)

	slot0_1.equipItemList = UIItemList.New(slot0_1.uiEquipParent, slot0_1.uiEquipItem)
end

slot0_0.SetData = function(slot0_1, slot1)
	local slot3, slot4, slot2_1, slot5_1
	slot0_1.equipDataList = slot1
	slot2_1 = slot1[1]

	slot0_1.equipItemList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot2_1[slot1 + 1]
			slot4 = EquipmentTools.HasEquipByGroup(pg.equip_data_template[slot3[1]].group)

			if slot4 then
				slot5_2 = slot3[1] + slot3[2]

				if not slot5_2 then
					slot5_2 = slot3[1]
				end
			end

			updateEquipment(slot2, Equipment.New({
				id = slot5_2,
				config_id = slot5_2,
				skinId = slot5_2
			}))
			setActive(findTF(slot2, "unOwned"), not slot4)
			setScrollText(findTF(slot2, "unOwned/Text"), i18n("equipcode_equipment_unowned"))
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
					mediator = EquipmentInfoMediator,
					viewComponent = EquipmentInfoLayer,
					data = {
						equipmentId = slot5_2,
						type = EquipmentInfoMediator.TYPE_DISPLAY
					}
				}))
			end)
		end
	end)
	slot0_1.equipItemList:align(#slot2_1)

	slot3 = slot1[2][1]
	slot4 = EquipmentTools.HasBaseSpWeapon(slot3[1])

	if slot4 then
		slot5_1 = slot3[1] + slot3[2]

		if not slot5_1 then
			slot5_1 = slot3[1]
		end
	end

	UpdateSpWeaponSlot(slot0_1.uiSpTf, SpWeapon.New({
		id = slot5_1
	}))
	setActive(slot0_1.uiSpUnownedGo, not slot4)
	onButton(slot0_1, slot0_1.uiSpTf, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			mediator = SpWeaponInfoMediator,
			viewComponent = SpWeaponInfoLayer,
			data = {
				spWeaponConfigId = slot5_1,
				type = SpWeaponInfoLayer.TYPE_DISPLAY
			}
		}))
	end)
end

slot0_0.willExit = function(slot0)
	slot0.equipItemList:Dispose()
	slot0:detach()
end

return slot0_0
