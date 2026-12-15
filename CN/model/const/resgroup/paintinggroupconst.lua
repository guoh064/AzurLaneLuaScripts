local slot0_0
slot0_0 = {
	PaintingGroupName = "PAINTING",
	PaintingMgr = nil
}

slot0_0.GetPaintingMgr = function()
	if not slot0_0.PaintingMgr then
		slot0_0.PaintingMgr = BundleWizard.Inst:GetGroupMgr(slot0_0.PaintingGroupName)
	end

	return slot0_0.PaintingMgr
end

slot0_0.NotifyPaintingDownloadFinish = "PaintingGroupConst.NotifyPaintingDownloadFinish"

slot0_0.VerifyPaintingFileName = function(slot0)
	return GroupHelper.VerifyFile(slot0_0.PaintingGroupName, slot0)
end

slot0_0.CalcPaintingListSize = function(slot0)
	local slot2
	slot2 = GroupHelper.CalcSizeWithFileArr(slot0_0.PaintingGroupName, GroupHelper.CreateArrByLuaFileList(slot0_0.PaintingGroupName, slot0))

	return slot2, HashUtil.BytesToString(slot2)
end

slot0_0.IsPaintingNeedCheck = function()
	return DownloadConst.IsNeedCheck()
end

slot0_0.FiltePaintingRes = function(slot0)
	local slot1, slot6
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		slot6 = string.lower(slot6)

		if string.match(slot6, "^painting/") then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.AddPaintingNameWithFilteMap = function(slot0, slot1)
	slot1 = string.lower(slot1)

	if not pg.painting_filte_map then
		warning("painting_filte_map not exist")

		return
	end

	if not pg.painting_filte_map[slot1] then
		warning("painting_filte_map not exist key: " .. slot1)

		return
	end

	for slot6, slot7 in ipairs(pg.painting_filte_map[slot1].res_list) do
		if not table.contains(slot0, slot7) and slot0_0.VerifyPaintingFileName(slot7) then
			table.insert(slot0, slot7)
		end
	end
end

slot0_0.AddPaintingNameByShipGroupID = function(slot0, slot1)
	if slot0_0.IsPaintingNeedCheck() then
		slot0_0.AddPaintingNameWithFilteMap(slot0, ShipGroup.getDefaultSkin(slot1).painting)
	end
end

slot0_0.AddPaintingNameByShipConfigID = function(slot0, slot1)
	if slot0_0.IsPaintingNeedCheck() then
		slot0_0.AddPaintingNameByShipGroupID(slot0, Ship.getGroupId({
			configId = slot1
		}))
	end
end

slot0_0.AddPaintingNameBySkinID = function(slot0, slot1)
	local slot2, slot8
	if slot0_0.IsPaintingNeedCheck() then
		slot2 = {
			slot1
		}

		if ShipSkin.IsChangeSkin(slot1) then
			for slot7, slot8 in ipairs(ShipSkin.GetAllChangeSkinIds(slot1)) do
				if not table.contains(slot2, slot8) then
					table.insert(slot2, slot8)
				end
			end
		end

		for slot6, slot7 in ipairs(slot2) do
			slot8 = pg.ship_skin_template[slot7].painting

			if #slot8 > 0 then
				slot0_0.AddPaintingNameWithFilteMap(slot0, slot8)
			end
		end
	end
end

slot0_0.GetPaintingNameListInLogin = function()
	local slot0, slot1, slot2, slot3, slot4
	slot0 = {}
	slot1 = slot0_0.GetPaintingMgr()
	slot2 = getProxy(ShipSkinProxy)

	if slot2 then
		for slot7, slot8 in pairs(slot2:GetOwnAndShareSkins()) do
			slot0_0.AddPaintingNameBySkinID(slot0, slot8.id)
		end
	end

	slot3 = getProxy(CollectionProxy)

	if slot3 then
		for slot8, slot9 in pairs(slot3:getGroups()) do
			slot0_0.AddPaintingNameByShipGroupID(slot0, slot9.id)
		end
	end

	slot4 = getProxy(BayProxy)

	if slot4 then
		for slot9, slot10 in ipairs(slot4.activityNPCShipIds) do
			slot0_0.AddPaintingNameByShipGroupID(slot0, slot4:getShipById(slot10).groupId)
		end
	end

	return slot0
end

slot0_0.GetPaintingNameListForTec = function()
	local slot0
	slot0 = {}

	for slot4, slot5 in ipairs(pg.ship_data_blueprint.all) do
		slot0_0.AddPaintingNameByShipGroupID(slot0, slot5)
	end

	return slot0
end

slot0_0.GetPaintingNameListForAwardList = function(slot0)
	local slot1, slot6, slot7
	slot1 = {}

	for slot5 = 1, #slot0 do
		slot6 = slot0[slot5]
		slot7 = slot6.type

		if slot7 == DROP_TYPE_SHIP then
			slot0_0.AddPaintingNameByShipConfigID(slot1, slot6.id)
		elseif slot7 == DROP_TYPE_NPC_SHIP then
			slot0_0.AddPaintingNameByShipConfigID(slot1, getProxy(BayProxy):getShipById(slot6.id).configId)
		elseif slot7 == DROP_TYPE_SKIN then
			slot0_0.AddPaintingNameBySkinID(slot1, slot6.id)
		end
	end

	return slot1
end

slot0_0.GetPaintingNameListByShipVO = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = getProxy(ShipSkinProxy)

	for slot7, slot8 in ipairs(slot2:GetAllSkinForShip(slot0)) do
		slot0_0.AddPaintingNameBySkinID(slot1, slot8.id)
	end

	for slot8, slot9 in ipairs(slot2:GetShareSkinsForShip(slot0)) do
		slot0_0.AddPaintingNameBySkinID(slot1, slot9.id)
	end

	return slot1
end

slot0_0.GetPaintingNameListForMallAct = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(pg.activity_mall_custom_order.all) do
		slot0_0.AddPaintingNameBySkinID(slot1, pg.activity_mall_custom_order[slot6].char)
	end

	return slot1
end

slot0_0.PaintingDownload = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot7
	slot1 = {}

	if slot0_0.IsPaintingNeedCheck() then
		local slot6_1
		slot3 = pg.FileDownloadMgr.GetInstance():IsNeedRemind()
		slot4 = IsUsingWifi()
		slot5 = slot0_1.isShowBox and slot3
		slot6_1 = slot0_1.paintingNameList

		if #slot6_1 > 0 then
			if not slot4 and slot5 then
				local slot8_1
				slot7, slot8_1 = slot0_0.CalcPaintingListSize(slot6_1)

				if slot7 > 0 then
					table.insert(slot1, function (slot0)
						local slot1
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							modal = true,
							locked = true,
							type = MSGBOX_TYPE_FILE_DOWNLOAD,
							content = string.format(i18n("file_down_msgbox", slot8_1)),
							onYes = slot0,
							onNo = slot0_1.onNo,
							onClose = slot0_1.onClose
						})
					end)
				end
			end

			table.insert(slot1, function (slot0)
				pg.FileDownloadMgr.GetInstance():Main({
					dataList = {
						{
							groupName = slot0_0.PaintingGroupName,
							fileNameList = slot6_1
						}
					},
					onFinish = slot0,
					showMask = slot0_1.showMask == true
				})
			end)
			table.insert(slot1, function (slot0)
				pg.m02:sendNotification(slot0_0.NotifyPaintingDownloadFinish)
				slot0()
			end)
		end
	end

	seriesAsync(slot1, slot0_1.finishFunc)
end

return slot0_0
