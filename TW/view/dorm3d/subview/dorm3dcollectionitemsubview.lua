slot0 = class("Dorm3dCollectionItemSubView", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))

slot0.Init = function(slot0)
	slot0:OnLoaded()
	slot0:OnInit()
end

slot0.OnLoaded = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf:Find("list/container")
	slot0_1.itemList = UIItemList.New(slot1, slot1:Find("tpl"))

	slot0_1.itemList:make(function (slot0, slot1_2, slot2_2)
		local slot4, slot6, slot7, slot10
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot5_2, slot8_2
			slot3_2 = slot0_1.ids[slot1_2]
			slot4 = pg.dorm3d_collection_template[slot3_2]
			slot5_2 = slot0_1.unlockDic[slot3_2]
			slot6 = ApartmentProxy.CheckUnlockConfig(slot4.unlock)
			slot7 = slot1_2

			for slot11 = 1, 2 do
				cloneTplTo(slot0_1.numContainer:Find("num_" .. slot7 % 10), slot2_2:Find("num"))

				slot7 = math.floor(slot7 / 10)
			end

			setActive(slot2_2:Find("content/lock"), not slot6)

			slot10 = slot2_2

			setActive(slot2_2.Find(slot10, "content/mark"), slot6 and not slot5_2)
			setText(slot2_2:Find("content/name"), slot5_2 and slot4.name or slot6 and i18n("dorm3d_collect_not_found", i18n(slot4.text)) or i18n("dorm3d_collect_locked", slot4.unlock[2]))

			slot8_2 = function(slot0_3)
				setTextColor(slot2_2:Find("content/name"), Color.NewHex(not slot5_2 and "a9a9a9" or slot0_3 and "2d1dfc" or "393a3c"))
				eachChild(slot2_2:Find("num"), function (slot0)
					setImageColor(slot0, Color.NewHex(slot0_3 and "2d1dfd" or "393a3c"))
				end)
			end

			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1:UpdateDisplay(slot1_2, slot3_2)
				end

				slot8_2(slot0)
			end, SFX_PANEL)
			slot8_2()
		end
	end)

	slot0_1.numContainer = slot0_1._tf:Find("list/number")
	slot0_1.rtInfo = slot0_1._tf:Find("info")
end

slot0.OnInit = function(slot0_1)
	local slot2
	slot0_1.dorm3dmainscene = pg.m02:retrieveMediator(Dorm3dRoomMediator.__cname):getViewComponent()
	slot2 = getProxy(ApartmentProxy):getRoom(slot0_1.contextData.roomId)
	slot0_1.unlockDic = slot2.collectItemDic
	slot0_1.ids = Clone(pg.dorm3d_collection_template.get_id_list_by_room_id[slot2:GetConfigID()] or {})

	table.sort(slot0_1.ids, CompareFuncs({
		function (slot0)
			return slot0_1.unlockDic[slot0] and 0 or 1
		end,
		function (slot0)
			return ApartmentProxy.CheckUnlockConfig(pg.dorm3d_collection_template[slot0].unlock) and 0 or 1
		end,
		function (slot0)
			return slot0
		end
	}))
	setText(slot0_1.rtInfo:Find("count"), string.format("<color=#2d1dfc>%d</color>/%d", table.getCount(slot0_1.unlockDic), #slot0_1.ids))
	slot0_1.itemList:align(#slot0_1.ids)
	triggerToggle(slot0_1.itemList.container:GetChild(0), true)
end

slot0.UpdateDisplay = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = pg.dorm3d_collection_template[slot2]
	slot4 = slot0_1.unlockDic[slot2]

	setActive(slot0_1.rtInfo:Find("empty"), not slot4)

	if not slot4 then
		local slot5_1
		slot5_1 = nil

		if not _.any(slot3.model, function (slot0)
			local slot1, slot2
			slot1 = nil
			slot2, slot5_1 = slot0_1.dorm3dmainscene:CheckSceneItemActiveByPath(slot0)

			return slot2
		end) then
			setText(slot0_1.rtInfo:Find("empty"), i18n("dorm3d_collect_block_by_furniture", Dorm3dFurniture.New({
				configId = slot5_1
			}):GetName()))
		else
			setText(slot0_1.rtInfo:Find("empty"), i18n("dorm3d_collect_nothing"))
		end
	end

	slot5 = slot0_1.rtInfo:Find("content")

	setActive(slot5, slot4)

	if not slot4 then
		return
	end

	GetImageSpriteFromAtlasAsync("dorm3dcollection/" .. slot3.icon, "", slot5:Find("icon"), true)
	setText(slot5:Find("name/Text"), slot3.name)
	setText(slot5:Find("desc"), slot3.desc)
	setActive(slot5:Find("favor"), slot3.award > 0)

	if slot3.award > 0 then
		setText(slot5:Find("favor/Text"), i18n("dorm3d_collect_favor_plus") .. pg.dorm3d_favor_trigger[slot3.award].num)
	end
end

return slot0
