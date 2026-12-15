slot0 = class("EscapeManorCollectPage", import("view.activity.CorePage.DOA.DOACoreActivityCollectPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.btnList = slot0.bg:Find("btn_list")
	slot0.itemPanel = slot0.bg:Find("item_panel")
	slot0.togglesTF = slot0.itemPanel:Find("toggles")
	slot0.content = slot0.itemPanel:Find("item_list/content")
	slot0.itemList = UIItemList.New(slot0.content, slot0.content:Find("tpl"))
	slot0.msgBox = EscapeManorCollectMsgBox.New(slot0._tf, slot0.event)
end

slot0.AddSpecialBtnListener = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.activity:getConfig("config_client")
	slot0_1.furnitureThemeBtn = slot0_1.btnList:Find("furniture_theme")

	if slot0_1.furnitureThemeBtn and slot1_1.furniture_theme_link then
		onButton(slot0_1, slot0_1.furnitureThemeBtn, function ()
			local slot0, slot3
			slot0 = slot1_1.furniture_theme_link
			slot3 = slot0[3]

			slot0_1:DoSkip(slot0[1], slot0[2])
		end, SFX_PANEL)
	end

	slot0_1.equipSkinBoxBtn = slot0_1.btnList:Find("equip_skin_box")

	if slot0_1.equipSkinBoxBtn and slot1_1.equipskin_box_link then
		local slot2_1
		slot2_1 = Drop.New({
			type = slot1_1.equipskin_box_link.drop_type,
			id = slot1_1.equipskin_box_link.drop_id
		})
		slot2_1 = slot2_1:getOwnedCount()

		onButton(slot0_1, slot0_1.equipSkinBoxBtn, function ()
			slot0_1.msgBox:ExecuteAction("Show", {
				drop_type = slot1_1.equipskin_box_link.drop_type,
				drop_id = slot1_1.equipskin_box_link.drop_id,
				count = slot2_1,
				skipable_list = slot1_1.equipskin_box_link.list
			})
		end, SFX_PANEL)
	end
end

slot0.UpdatePage = function(slot0, slot1)
	slot0.curPage = slot1
	slot0.showDataList = Clone(slot0.dataList)

	table.sort(slot0.showDataList, CompareFuncs({
		function (slot0)
			return slot0.count < slot0.config.count and 0 or 1
		end,
		function (slot0)
			return slot0.config.order
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0.itemList:align(#slot0.showDataList)
end

slot0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot3_1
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
	slot0_1:RefreshCountText(slot3_1, slot2)

	slot6 = slot3_1.count > 0 and slot3_1.config.count <= slot3_1.count
	GetOrAddComponent(slot2:Find("owner"), typeof(CanvasGroup)).alpha = slot6 and 0.5 or 1

	setActive(slot2:Find("new"), slot3_1.config.is_new == "1")

	if slot5.type == 4 then
		setActive(slot2:Find("got"), slot3_1.count >= 1)
	else
		setActive(slot2:Find("got"), slot6)
	end
end

return slot0
