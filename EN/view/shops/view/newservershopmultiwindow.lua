slot0 = class("NewServerShopMultiWindow", import("..msgbox.ShopMultiWindow"))

slot0.InitWindow = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot3_1, slot8_1, slot9_1
	slot3_1 = {
		id = slot1_1:getConfig("goods")[1],
		type = slot1_1:getConfig("type"),
		count = slot1_1:getConfig("num")
	}
	slot4, slot5, slot6 = slot1_1:CheckTimeLimit()

	setActive(slot0_1.timeLimitTF, slot4)

	if slot4 and slot5 then
		slot8_1 = getProxy(ActivityProxy):getActivityById(Item.getConfigData(slot3_1.id).link_id)

		setText(slot0_1.timeLimitTF:Find("Text"), i18n(slot8_1:IsMaintenanceFinish() and "eventshop_time_hint" or "eventshop_time_hint2", pg.TimeMgr.GetInstance():STimeDescS(slot8_1.stopTime, "%m.%d")))
	end

	slot8_1 = math.max(math.floor(Drop.New({
		type = slot1_1:getConfig("resource_category"),
		id = slot1_1:getConfig("resource_type")
	}):getOwnedCount() / slot1_1:getConfig("resource_num")), 1)

	if slot1_1:getConfig("goods_purchase_limit") ~= 0 then
		slot8_1 = math.min(slot8_1, math.max(0, slot1_1:GetPurchasableCnt()))
	end

	slot9_1 = function(slot0)
		slot0 = math.min(math.max(slot0, 1), slot8_1)
		slot0_1.countTF.text = slot0
		slot0_1.curCount = slot0
		slot0_1.itemCountTF.text = slot0 * slot1_1:getConfig("num")
	end

	slot9_1(1)
	updateDrop(slot0_1.topItem:Find("left/IconTpl"), slot3_1)
	UpdateOwnDisplay(slot0_1.ownerTF, slot3_1)
	RegisterDetailButton(slot0_1, slot0_1.detailTF, slot3_1)

	slot0_1.nameTF.text = slot3_1:getConfig("name")
	slot0_1.descTF.text = slot3_1.desc or slot3_1:getConfig("desc")

	updateDrop(slot0_1.bottomItem, slot3_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot2_1 then
			slot2_1(slot1_1, slot0_1.curCount, slot3_1:getConfig("name"))
		end

		slot0_1:Close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftBtn, function ()
		slot9_1(slot0_1.curCount - 1)
	end)
	onButton(slot0_1, slot0_1.rightBtn, function ()
		slot9_1(slot0_1.curCount + 1)
	end)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		slot9_1(slot8_1)
	end)
end

return slot0
