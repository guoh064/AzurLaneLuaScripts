slot0 = class("NewServerShopSingleWindow", import("..msgbox.ShopSingleWindow"))

slot0.InitWindow = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot3_1
	slot3_1 = {
		id = slot1_1:getConfig("goods")[1],
		type = slot1_1:getConfig("type"),
		count = slot1_1:getConfig("num")
	}

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot2_1 then
			slot2_1(slot1_1, 1, slot3_1:getConfig("name"))
		end

		slot0_1:Close()
	end, SFX_CANCEL)
	updateDrop(slot0_1.itemTF:Find("left/IconTpl"), slot3_1)
	UpdateOwnDisplay(slot0_1.itemOwnTF, slot3_1)
	RegisterDetailButton(slot0_1, slot0_1.itemDetailTF, slot3_1)

	slot4 = slot3_1.type == DROP_TYPE_SHIP
	slot5 = slot0_1.itemTF:Find("ship_group")

	SetActive(slot5, slot4)

	if slot4 then
		slot6 = tobool(getProxy(CollectionProxy):getShipGroup(pg.ship_data_template[slot3_1.id].group_type))

		SetActive(slot5:Find("unlocked"), slot6)
		SetActive(slot5:Find("locked"), not slot6)
	end

	slot0_1.descTF.text = slot3_1.desc or slot3_1:getConfig("desc")
	slot0_1.nameTF.text = slot3_1:getConfig("name")
end

return slot0
