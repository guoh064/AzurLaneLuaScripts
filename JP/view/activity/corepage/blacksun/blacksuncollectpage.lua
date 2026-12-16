local slot0_0
slot0_0 = class("BlackSunCollectPage", import("view.activity.CorePage.ShadowCity.ShadowCityCollectPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.msgBox = BlackSunCollectMsgBox.New(slot0._tf, slot0.event)
end

slot0_0.GetTogglesDropTypes = function(slot0)
	return {
		DROP_TYPE_SHIP,
		DROP_TYPE_EQUIPMENT_SKIN,
		{
			DROP_TYPE_FURNITURE,
			DROP_TYPE_VITEM,
			DROP_TYPE_ICON_FRAME
		}
	}
end

slot0_0.UpdatePage = function(slot0, slot1)
	slot0_0.super.super.UpdatePage(slot0, slot1)
	setActive(slot0.itemPanel:Find("full_scroll_bar"), false)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot3_1
	slot3_1 = slot0_1.showDataList[slot1 + 1]
	slot4 = slot2:Find("icon_mask/icon")
	slot5 = {
		type = slot3_1.config.type,
		id = slot3_1.config.drop_id
	}

	updateDrop(slot4, slot5)
	onButton(slot0_1, slot4, function ()
		slot0_1:OnClickItem(slot3_1)
	end, SFX_PANEL)

	slot7 = slot2:Find("name_mask/name")

	changeToScrollText(slot7, Drop.New({
		type = slot3_1.config.type,
		id = slot3_1.config.drop_id
	}):getName())

	if slot5.type == DROP_TYPE_SHIP and slot5.id ~= 801101 then
		slot3_1.count = #getProxy(BayProxy):findShipsByGroup(Ship.getGroupIdByConfigId(slot3_1.config.drop_id))

		setActive(slot2:Find("got"), slot3_1.count >= 1)
	else
		slot6 = setActive
		slot7 = slot2:Find("got")
		slot8 = slot3_1.config.count > 0 and slot3_1.config.count <= slot3_1.count

		slot6(slot7, slot8)
	end

	slot0_1:RefreshCountText(slot3_1, slot2)

	GetOrAddComponent(slot2:Find("owner"), typeof(CanvasGroup)).alpha = slot3_1.count > 0 and slot3_1.config.count <= slot3_1.count and 0.5 or 1

	setActive(slot2:Find("new"), slot3_1.config.is_new == "1")
end

slot0_0.BuildDatas = function(slot0)
	local slot7
	slot1 = pg.activity_limit_item_guide.get_id_list_by_activity[slot0.activity.id] or {}
	slot0.dataList = {}

	for slot5, slot6 in ipairs(slot1) do
		slot7 = {
			id = slot6
		}
		slot7.config = slot0.guideConfig[slot7.id]
		slot7.count = slot0.activity:getKVPList(1, slot7.id)

		if slot7.config.count_storage == 1 then
			slot7.count = Drop.New({
				type = slot7.config.type,
				id = slot7.config.drop_id
			}):getOwnedCount()
		end

		if slot7.config.drop_id == 801101 then
			slot7.count = 0

			for slot13, slot14 in ipairs(getProxy(BayProxy):findShipsByGroup(Ship.getGroupIdByConfigId(slot7.config.drop_id))) do
				if not slot14:isActivityNpc() then
					slot7.count = slot7.count + 1
				end
			end
		end

		table.insert(slot0.dataList, slot7)
	end
end

return slot0_0
