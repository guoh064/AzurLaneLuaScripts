local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("IslandCollectionPanel", import("view.base.BaseSubView"))
slot1_0 = 3
slot2_0 = "#ff7d36"
slot3_0 = "#39BFFF"

slot0_0.getUIName = function(slot0)
	return "IslandAutomaticCollectionPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uiShipList = UIItemList.New(slot0.uiShipContent, slot0.uiShipTpl)
	slot0.uiTipList = UIItemList.New(slot0.uiTipContent, slot0.uiTipTpl)
end

slot0_0.ExistHandCollection = function(slot0)
	local slot9, slot10
	slot2 = getProxy(IslandProxy):GetIsland():GetBuildingAgency()

	for slot7, slot8 in ipairs({
		IslandProductConst.MinePlaceId,
		IslandProductConst.FellingPlaceId
	}) do
		slot9 = slot2:GetBuilding(slot8)
		slot10 = slot9 and slot9:GetBuildingCollectData()
		slot10 = slot10 or nil

		if slot10 then
			for slot15, slot16 in pairs(slot10:GetCollectSlotDatasDic()) do
				if slot16:GetCanCollectTimeStamps() == 0 then
					return true
				end
			end
		end
	end

	return false
end

slot0_0.ExistGather = function(slot0)
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	for slot5, slot6 in ipairs(slot0.gatherDataList) do
		if slot6.state == 0 or slot6.state == 1 and slot6.refresh_time < slot1 then
			return true
		end
	end

	return false
end

slot0_0.CheckHasCollectData = function(slot0, slot1)
	if slot1 == IslandAutoCollectHelper.SelectType.HandCollection then
		return slot0:ExistHandCollection()
	elseif slot1 == IslandAutoCollectHelper.SelectType.Gather then
		return slot0:ExistGather()
	elseif slot1 == IslandAutoCollectHelper.SelectType.Both then
		return slot0:ExistHandCollection() or slot0:ExistGather()
	end

	return false
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.uiSelectConfirm, function ()
		slot0_1.contextData:ShowMsgBox({
			content = i18n("collect_chapter_is_activation"),
			onYes = function (slot0, slot1)
				if slot0_1:CheckHasCollectData(slot0) == false then
					pg.TipsMgr.GetInstance():ShowTips(i18n("island_chara_gather_no_target"))

					return
				end

				slot0_1:AfterSelectType(slot0)
				slot1()
			end,
			type = IslandMsgBox.TYPE_COMMON_AUTO_CONFIRM
		})
	end)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1.curType = IslandAutoCollectHelper.SelectType.None

		slot0_1:Flush()
	end)

	slot1 = slot0_1.uiShipList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitShipItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateShipItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.uiTipList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)
	setText(slot0_1.uiSelectConfirmText, i18n("island_chara_gather_range"))
	setText(slot0_1.uiConfirmText, i18n("island_chara_gather_start"))
	setText(slot0_1.uiBackText, i18n("word_back"))
end

slot0_0.InitShipItem = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot1 + 1

	onButton(slot0_1, slot2:Find("unlock/btn"), function ()
		slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandShipSelectPage", {
			{
				attrType = IslandShipAttr.COLLECT_KEY,
				confirmFunc = function (slot0)
					slot0_1:AfterShipSelect(slot3_1, slot0[1])
				end,
				autoCollectionSelectShip = slot0_1.selectShips
			}
		})
	end)
	onButton(slot0_1, slot2:Find("unlock/ship/delete"), function ()
		slot0_1.selectShips[slot3_1] = nil

		slot0_1:Flush()
	end)
end

slot0_0.UpdateShipItem = function(slot0, slot1, slot2)
	local slot4, slot5, slot8
	slot3 = slot0.curType == IslandAutoCollectHelper.SelectType.None

	setActive(slot2:Find("lock"), slot3)
	setActive(slot2:Find("unlock"), not slot3)

	if slot3 then
		return
	end

	slot4 = slot1 + 1
	slot5 = slot0.selectShips[slot4]
	slot6 = slot5 ~= nil and true or false

	setActive(slot2:Find("unlock/ship"), slot6)
	setActive(slot2:Find("unlock/add"), not slot6)
	setActive(slot2:Find("unlock/add"), not slot6)

	if not slot5 then
		return
	end

	LoadImageSpriteAsync("squareicon/" .. IslandShip.StaticGetPrefab(slot5), "", slot2:Find("unlock/ship/mask/icon"))

	slot8 = slot0.expAddlist[slot4]

	if not slot8 then
		setActive(slot2:Find("unlock/ship/exp"), false)

		return
	end

	setActive(slot2:Find("unlock/ship/exp"), true)
	setText(slot2:Find("unlock/ship/exp/addExp"), string.format("EXP+%d", slot8))
end

slot0_0.AfterShipSelect = function(slot0, slot1, slot2)
	slot0.selectShips[slot1] = slot2

	slot0:Flush()
end

slot0_0.InitItem = function(slot0, slot1, slot2)
	setText(slot2:Find("name"), IslandAutoCollectHelper.CostTipList[slot1 + 1])
end

slot0_0.UpdateItem = function(slot0, slot1, slot2)
	setText(slot2:Find("num"), slot0.costTipList[slot1 + 1])
end

slot0_0.Flush = function(slot0_1)
	setActive(slot0_1.uiSelectConfirm, slot0_1.curType == IslandAutoCollectHelper.SelectType.None)
	setActive(slot0_1.uiConfirmBtn, slot0_1.curType ~= IslandAutoCollectHelper.SelectType.None)
	setActive(slot0_1.uiBackBtn, slot0_1.curType ~= IslandAutoCollectHelper.SelectType.None)
	slot0_1:RefreshData()

	if slot0_1.curType ~= IslandAutoCollectHelper.SelectType.None then
		setActive(slot0_1.uiConfirmBtn.transform:Find("blue"), slot0_1.cheackEnough)
		setActive(slot0_1.uiConfirmBtn.transform:Find("gray"), not slot0_1.cheackEnough)

		if slot0_1.cheackEnough then
			onButton(slot0_1, slot0_1.uiConfirmBtn, function ()
				local slot0
				slot0 = {}

				for slot4, slot5 in pairs(slot0_1.selectShips) do
					table.insert(slot0, slot5)
				end

				pg.m02:sendNotification(GAME.ISLAND_TAKE_AUTO_COLLECTION, {
					type = slot0_1.curType,
					ship_list = slot0,
					gatherData = slot0_1.gatherDataList
				})
			end)
		else
			removeOnButton(slot0_1.uiConfirmBtn)
		end
	end

	slot0_1.uiShipList:align(slot1_0)
	slot0_1.uiTipList:align(#IslandAutoCollectHelper.CostTipList)
end

slot0_0.GetCostData = function(slot0)
	local slot1, slot2, slot3, slot12, slot13
	slot1 = 0
	slot2 = 0
	slot3 = 0
	slot0.autoCostList = {}

	if slot0.curType == IslandAutoCollectHelper.SelectType.HandCollection or slot0.curType == IslandAutoCollectHelper.SelectType.Both then
		slot6 = getProxy(IslandProxy):GetIsland():GetBuildingAgency()

		for slot10, slot11 in ipairs({
			IslandProductConst.MinePlaceId,
			IslandProductConst.FellingPlaceId
		}) do
			slot12 = slot6:GetBuilding(slot11)
			slot13 = slot12 and slot12:GetBuildingCollectData()
			slot13 = slot13 or nil
			slot14 = slot0.buildCostDic[slot11]

			if slot13 then
				for slot19, slot20 in pairs(slot13:GetCollectSlotDatasDic()) do
					if slot20:GetCanCollectTimeStamps() == 0 and slot0:CheckIsDefauotSlot(slot11, slot20.id) then
						table.insert(slot0.autoCostList, {
							energyCost = slot14.energyCost,
							coinCost = slot14.coinCost,
							expAdd = slot14.expCost
						})
					end
				end
			end
		end
	end

	if slot0.curType == IslandAutoCollectHelper.SelectType.Gather or slot0.curType == IslandAutoCollectHelper.SelectType.Both then
		slot4 = pg.TimeMgr.GetInstance():GetServerTime()

		for slot8, slot9 in ipairs(slot0.gatherDataList) do
			if slot9.state == 0 or slot9.state == 1 and slot9.refresh_time < slot4 then
				slot10 = pg.island_wild_gather[slot9.id]

				table.insert(slot0.autoCostList, {
					energyCost = slot10.auto_parameters[2],
					coinCost = slot10.auto_parameters[1],
					expAdd = slot10.auto_parameters[3]
				})
			end
		end
	end

	for slot7, slot8 in ipairs(slot0.autoCostList) do
		slot1 = slot1 + slot8.energyCost
		slot2 = slot2 + slot8.coinCost
		slot3 = slot3 + slot8.expAdd
	end

	return slot1, slot2, slot3
end

slot0_0.GetGatherReducePercent = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.selectShips) do
		slot1 = slot1 + IslandAutoCollectHelper.GetAttributeReducePercent(slot6)
	end

	return slot1
end

slot0_0.GetShipCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.selectShips) do
		slot1 = slot1 + 1
	end

	return slot1
end

slot0_0.RefreshData = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot14, slot15, slot17, slot18
	slot0.costTipList = {}
	slot0.expAddlist = {}
	slot0.cheackEnough = false
	slot1, slot2, slot3 = slot0:GetCostData()
	slot4, slot5 = nil

	if slot0.curType == IslandAutoCollectHelper.SelectType.None then
		slot4 = "/"
		slot5 = "/"
	elseif slot0:GetShipCount() == 0 then
		slot4 = slot1
		slot5 = slot2
	else
		slot6 = slot0:GetGatherReducePercent()
		slot1 = math.floor(slot1 * (1 - slot6 * 0.01))
		slot7 = slot1
		slot8 = 0

		for slot12 = 1, 3 do
			slot13 = slot0.selectShips[slot12]

			if slot13 then
				slot17 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot13):GetCurrentEnergy()
				slot18 = 0
				slot18 = slot17 <= slot7 and slot17 or slot7
				slot7 = slot7 - slot18
				slot8 = slot8 + slot17
				slot0.expAddlist[slot12] = math.floor(slot18 / slot1 * slot3)
			end
		end

		slot9 = slot1 <= slot8
		slot10 = slot9 and slot3_0
		slot4 = string.format("<color=%s>%d</color>/%d(-%d%%)", slot10 or slot2_0, slot8, slot1, slot6)
		slot12 = getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetItemById(1)
		slot13 = slot12 and slot12:GetCount()
		slot13 = slot13 or 0
		slot14 = slot2 <= slot13
		slot15 = slot14 and slot3_0
		slot5 = string.format("<color=%s>%d</color>/%d", slot15 or slot2_0, slot2, slot13)
		slot0.cheackEnough = slot9 and slot14
	end

	table.insert(slot0.costTipList, slot4)
	table.insert(slot0.costTipList, slot5)
end

slot0_0.OnGetCollctionDone = function(slot0, slot1)
	local slot2
	slot2 = slot1.selectType

	if slot2 == IslandAutoCollectHelper.SelectType.Gather or slot2 == IslandAutoCollectHelper.SelectType.Both then
		slot0.gatherDataList = {}
	end

	slot0.curType = IslandAutoCollectHelper.SelectType.None

	slot0:Flush()
end

slot0_0.AfterSelectType = function(slot0, slot1)
	slot0.curType = slot1

	slot0:Flush()
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.ConfigDataHandle = function(slot0)
	local slot8
	slot0.buildCostDic = {}

	for slot5, slot6 in ipairs(pg.island_set.mining_auto_parameters.key_value_varchar) do
		slot7 = slot6[1]
		slot0.buildCostDic[slot7] = {
			coinCost = slot6[2],
			energyCost = slot6[3],
			expCost = slot6[4]
		}
	end

	slot0.buildDefaultList = {}

	for slot6, slot7 in ipairs(pg.island_set.mining_default_slot.key_value_varchar) do
		slot8 = slot7[1]
		slot0.buildDefaultList[slot8] = {}

		for slot12, slot13 in ipairs(slot7[2]) do
			table.insert(slot0.buildDefaultList[slot8], slot13)
		end
	end
end

slot0_0.CheckIsDefauotSlot = function(slot0, slot1, slot2)
	slot3 = slot0.buildDefaultList[slot1] or {}

	for slot7, slot8 in ipairs(slot3) do
		if slot8 == slot2 then
			return true
		end
	end

	return false
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:ConfigDataHandle()

	slot0.gatherDataList = {}

	for slot5, slot6 in ipairs(slot1.gather_list) do
		table.insert(slot0.gatherDataList, IslandWildGatherData.New(slot6))
	end

	slot0.curType = IslandAutoCollectHelper.SelectType.None
	slot0.selectShips = {}
	slot0.uiItemTipList = {}

	slot0:Flush()
end

return slot0_0
