local slot0_0
slot0_0 = class("ShipDestroyPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "DestoryInfoUI"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"energy",
		"shipstatus",
		"shipframe",
		"shiptype",
		"ui/proposeshipcard",
		"ui/heartshipcard",
		"shipyardicon/unknown",
		"ui/iconcolorful"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getRefreshResList = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot9, slot3_1
	slot3_1 = {}
	slot4 = ipairs
	slot5 = slot1 or {}

	for slot7, slot8 in slot4(slot5) do
		slot9 = slot2[slot8]

		if slot9 then
			slot0:insertDockyardShipItemRes(slot3_1, slot9)
		end
	end

	slot4, slot5, slot6 = slot0_0.CalcShipsReturnRes(slot1, slot2)

	table.insert(slot6, 1, Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = PlayerConst.ResOil,
		count = slot5
	}))
	table.insert(slot6, 1, Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = PlayerConst.ResGold,
		count = slot4
	}))
	_.each(slot6, function (slot0)
		if slot0.count > 0 then
			table.insert(slot3_1, slot0:getIcon())
		end
	end)

	return slot3_1
end

slot0_0.insertDockyardShipItemRes = function(slot0, slot1, slot2)
	table.insert(slot1, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot2:rarity2bgPrint()))
	table.insertto(slot1, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot2:getPainting()))

	slot5, slot6 = slot2:GetFrameAndEffect()

	table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Effect, slot6))
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame/sliders/content")
	slot0_1.cardScrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.cardScrollRect.onInitItem = function(slot0)
	end

	slot0_1.cardScrollRect.onUpdateItem = function(slot0, slot1)
		local slot3_2
		slot3_2 = DockyardShipItem.New(slot1, ShipStatus.TAG_HIDE_DESTROY)

		slot3_2:update(slot0_1.shipVOs[slot0_1.shipIds[slot0 + 1]])
		onButton(slot0_1, slot3_2.tr, function ()
			existCall(slot0_1.OnCardClick, slot3_2)
			slot0_1:DisplayShipList()
		end, SFX_PANEL)
	end

	slot0_1.cardScrollRect.onReturnItem = function(slot0, slot1)
		removeOnButton(slot1)
	end

	slot1 = slot0_1._tf
	slot0_1.cancelBtn = slot1:Find("frame/cancel_button")
	slot1 = slot0_1._tf
	slot0_1.backBtn = slot1:Find("frame/top/btnBack")
	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("frame/confirm_button")
	slot2 = slot0_1._tf

	setText(slot2:Find("frame/bg_award/label"), i18n("disassemble_available") .. ":")

	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame/bg_award/res_list")
	slot0_1.resList = UIItemList.New(slot1, slot1:Find("res"))
	slot2 = slot0_1.resList

	slot2:make(function (slot0, slot1, slot2)
		local slot3
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.showList[slot1]

			GetImageSpriteFromAtlasAsync(slot3:getIcon(), "", slot2:Find("icon"))
			setText(slot2:Find("Text"), "X" .. slot3.count)
		end
	end)
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.OnConfirm then
			slot0_1.OnConfirm()
		end
	end, SFX_PANEL)
end

slot0_0.SetConfirmCallBack = function(slot0, slot1)
	slot0.OnConfirm = slot1
end

slot0_0.SetCardClickCallBack = function(slot0, slot1)
	slot0.OnCardClick = slot1
end

slot0_0.Refresh = function(slot0_1, slot1, slot2)
	slot0_1.shipIds = slot1
	slot0_1.shipVOs = slot2

	SplitPackConst.DownloadByLuaArr(slot0_1:getRefreshResList(slot1, slot2), function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot0_1:DisplayShipList()
		slot0_1:RefreshRes()
		slot0_1:Show()
	end)
end

slot0_0.DisplayShipList = function(slot0)
	slot0.cardScrollRect:SetTotalCount(#slot0.shipIds)

	if #slot0.shipIds == 0 then
		slot0:Hide()
	end
end

slot0_0.CalcShipsReturnRes = function(slot0, slot1_1)
	return ShipCalcHelper.CalcDestoryRes(_.map(slot0, function (slot0)
		return slot1_1[slot0]
	end))
end

slot0_0.RefreshRes = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2, slot3 = slot0_0.CalcShipsReturnRes(slot0.shipIds, slot0.shipVOs)

	table.insert(slot3, 1, Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = PlayerConst.ResOil,
		count = slot2
	}))
	table.insert(slot3, 1, Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = PlayerConst.ResGold,
		count = slot1
	}))

	slot0.showList = underscore.filter(slot3, function (slot0)
		return slot0.count > 0
	end)

	slot0.resList:align(#slot0.showList)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0.OnCardClick = nil

	ClearLScrollrect(slot0.cardScrollRect)
	slot0:Hide()
end

return slot0_0
