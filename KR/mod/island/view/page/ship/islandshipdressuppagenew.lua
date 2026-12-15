local slot0_0, slot1_0
slot0_0 = class("IslandShipDressUpPageNew", import("...base.IslandBasePage"))
slot0_0.CHANGE_SKIN = "IslandShipDressUpPage:CHANGE_SKIN"

slot0_0.getUIName = function(slot0)
	return "IslandShipDressUI"
end

slot1_0 = {
	IslandShipDressHelperNew.DressType.Hair,
	IslandShipDressHelperNew.DressType.Face,
	IslandShipDressHelperNew.DressType.Body,
	[5] = IslandShipDressHelperNew.DressType.BackDecorate,
	[6] = IslandShipDressHelperNew.DressType.Flotage,
	[7] = IslandShipDressHelperNew.DressType.Footprint
}
slot0_0.SORT_DEFAULT = 1
slot0_0.SORT_RARITY = 2
slot0_0.SORT_CANSEND = 3
slot0_0.SORT_LIST = {
	slot0_0.SORT_DEFAULT,
	slot0_0.SORT_RARITY,
	slot0_0.SORT_CANSEND
}
slot0_0.SORTCN = {
	[slot0_0.SORT_DEFAULT] = i18n("word_default"),
	[slot0_0.SORT_RARITY] = i18n("word_rarity"),
	[slot0_0.SORT_CANSEND] = i18n("island_word_give")
}

slot0_0.Sort2CN = function(slot0)
	return slot0_0.SORTCN[slot0]
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.rightPanel = slot0_1._tf:Find("adapt/right_panel")
	slot0_1.togglePanel = slot0_1.rightPanel:Find("toggles/select_toggles")
	slot0_1.saveBtn = slot0_1._tf:Find("adapt/save")
	slot0_1.restBtn = slot0_1._tf:Find("adapt/reset")

	setText(slot0_1.saveBtn:Find("Text"), i18n("word_save"))
	setText(slot0_1.restBtn:Find("Text"), i18n("island_word_reset"))

	slot0_1.toggles = {
		slot0_1.togglePanel:Find("hair"),
		slot0_1.togglePanel:Find("face"),
		slot0_1.togglePanel:Find("body"),
		slot0_1.togglePanel:Find("skin"),
		slot0_1.togglePanel:Find("wing"),
		slot0_1.togglePanel:Find("trailing"),
		slot0_1.togglePanel:Find("footprint")
	}
	slot0_1.dressCards = {}
	slot0_1.skinCards = {}
	slot0_1.dressTF = slot0_1.rightPanel:Find("dress")
	slot0_1.skinTF = slot0_1.rightPanel:Find("skin")
	slot0_1.dressRectTF = slot0_1.dressTF:Find("dress_container")
	slot0_1.dressRect = slot0_1.dressTF:Find("dress_container/dress"):GetComponent("LScrollRect")
	slot0_1.dressEmpty = slot0_1.dressTF:Find("dressEmpty")
	slot0_1.dressEmptyTips = slot0_1.dressEmpty:Find("layout/empty_tips")
	slot0_1.dressList = {}

	slot0_1.dressRect.onInitItem = function(slot0)
		slot0_1:OnDressInitItem(slot0)
	end

	slot0_1.dressRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnDressUpdateItem(slot0, slot1)
	end

	slot0_1.skinRect = slot0_1.skinTF:Find("dress_container/dress"):GetComponent("LScrollRect")
	slot0_1.skinRectTF = slot0_1.skinTF:Find("dress_container")
	slot0_1.skinEmpty = slot0_1.skinTF:Find("skinEmpty")
	slot0_1.skinEmptyTips = slot0_1.skinEmpty:Find("layout/empty_tips")

	slot0_1.skinRect.onInitItem = function(slot0)
		slot0_1:OnSkinInitItem(slot0)
	end

	slot0_1.skinRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnSkinUpdateItem(slot0, slot1)
	end

	slot0_1.sortBtn = slot0_1.dressTF:Find("order")
	slot0_1.orderBtn = slot0_1.sortBtn:Find("icon")
	slot0_1.orderTxt = slot0_1.sortBtn:Find("Text_1"):GetComponent(typeof(Text))
	slot0_1.sortPage = IslandShipDressUpSortPage.New(slot0_1._tf)
	slot0_1.dressUpConfireBtn = slot0_1._tf:Find("adapt/confire")
	slot0_1.dressUpConfireText = slot0_1._tf:Find("adapt/confire/Text")

	setText(slot0_1.dressUpConfireText, i18n("island_dress_initial_makesure"))

	slot0_1.colorList = slot0_1._tf:Find("adapt/left_color_panel/colorList")
	slot0_1.colorItem = slot0_1._tf:Find("adapt/left_color_panel/colorList/item")
	slot0_1.color_listPanel = slot0_1._tf:Find("adapt/left_color_panel")
	slot0_1.color_bg_unlock = slot0_1._tf:Find("adapt/left_color_panel/bg1")
	slot0_1.color_bg_locked = slot0_1._tf:Find("adapt/left_color_panel/bglocked")
	slot0_1.color_lockedBtn = slot0_1.color_bg_locked:Find("unlockedBtn")
	slot0_1.color_cost_item_icon = slot0_1.color_bg_locked:Find("itemcost")
	slot0_1.color_cost_item_count = slot0_1.color_bg_locked:Find("cost_num")

	setActive(slot0_1.sortBtn, false)
	setText(slot0_1.color_bg_locked:Find("tips"), i18n("island_dresscolorunlock_tips"))
	setText(slot0_1.color_lockedBtn:Find("Text"), i18n("island_dresscolorunlock"))

	slot0_1.colorItemUIList = UIItemList.New(slot0_1.colorList, slot0_1.colorItem)
	slot0_1.hatTF = slot0_1._tf:Find("adapt/btns/hat")
	slot0_1.hatOn = slot0_1.hatTF:Find("hatOn")
	slot0_1.hatOff = slot0_1.hatTF:Find("hatOff")
	slot0_1.morphTF = slot0_1._tf:Find("adapt/btns/morph")

	setActive(slot0_1.morphTF, false)

	slot0_1.morphBtn = slot0_1.morphTF and slot0_1.morphTF:Find("morphBtn")
	slot0_1.morphBlocker = slot0_1._tf:Find("adapt/morph_blocker")

	setActive(slot0_1.morphBlocker, false)

	slot0_1.dressDetailPopup = IslandShipDressDescBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
end

slot0_0.CheckDressIsExclusive = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = pg.island_dress_template[slot1]
	slot3 = slot2.exclusive_skin

	if slot3 ~= "" then
		for slot7, slot8 in ipairs(slot3) do
			if slot8 == slot0.curSkinId then
				return false, true
			end
		end
	end

	slot4 = slot2.exclusive_default_skin
	slot5 = slot0.curSkinId == nil or slot0.curSkinId == 0

	if slot4 ~= "" and slot5 then
		for slot9, slot10 in ipairs(slot4) do
			if slot10 == slot0.shipId then
				return true, false
			end
		end
	end

	return false, false
end

slot0_0.ClickDressCardItem = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot2_1
	if slot0_1.shipId ~= 0 then
		if slot1.needRedDot then
			slot2_1 = {}

			table.insert(slot2_1, slot1.id)
			pg.m02:sendNotification(GAME.ISLAND_SEND_ROLE_DRESS_READ, {
				dress_List = slot2_1
			})
		end

		slot2_1, slot3 = slot0_1:CheckDressIsExclusive(slot1.id)

		if slot3 or slot2_1 then
			slot4 = pg.island_dress_template[slot1.id]

			if slot2_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_mutually_exclusive1", slot4.name))

				return
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_mutually_exclusive1", slot4.name))

				return
			end
		end

		slot4 = slot0_1.curShipDressTypeDataDic[slot0_1.dressType]

		if slot4:CheckIsEqualByShipIdAndDressId(slot1.holdedShipId or 0, slot1.id) then
			slot4:SetShipAndDressId(nil, nil)
		else
			slot4:SetShipAndDressId(slot1.holdedShipId or 0, slot1.id)
		end

		slot0_1.shipDressHelper:ChangeDressByType(slot0_1.dressType, {
			colorId = 0,
			id = slot4.dress_id or 0
		})
		slot0_1.dressRect:SetTotalCount(#slot0_1.dressList)

		return
	end

	if slot1.needRedDot then
		slot2_1 = {}

		table.insert(slot2_1, slot1.id)
		pg.m02:sendNotification(GAME.ISLAND_SEND_COMMANDER_DRESS_READ, {
			dress_List = slot2_1
		})
	end

	slot2_1 = slot1.id
	slot3 = table.contains(IslandShipDressHelperNew.CommanderCustom, slot0_1.dressType)

	if slot0_1.curDressTypeDataDic[slot0_1.dressType] == slot2_1 then
		if slot3 then
			return
		else
			slot2_1 = 0
		end
	end

	if slot0_1.dressType == IslandShipDressHelperNew.DressType.Body then
		slot4 = slot0_1.dressUpAgency:GetTwinCurId(slot2_1)

		if slot4 and slot4 ~= 0 then
			slot2_1 = slot4
		end
	end

	slot0_1.curDressTypeDataDic[slot0_1.dressType] = slot2_1
	slot5 = (function ()
		local slot0
		slot0 = 0

		if slot2_1 ~= 0 and slot0_1.shipId == 0 then
			slot0 = slot0_1.dressUpAgency:GetCurrentColorByDressId(slot2_1)
			slot0_1.dressColorDic[slot2_1] = slot0
		end

		return slot0
	end)()

	slot0_1.shipDressHelper:ChangeDressByType(slot0_1.dressType, {
		id = slot2_1,
		colorId = slot5
	})
	slot0_1.dressRect:SetTotalCount(#slot0_1.dressList)
	slot0_1:CheckHatAutoTakeOff(slot2_1)
	slot0_1:UpdateHatDisplay()
	slot0_1:UpdateMorphDisplay()
	slot0_1:UpdateColorList(true)
end

slot0_0.CheckHatAutoTakeOff = function(slot0, slot1)
	local slot2
	if slot0.dressType == IslandShipDressHelperNew.DressType.Body then
		slot2 = slot0.dressUpAgency:GetBodyHatDressId(slot1)

		if not slot2 or slot2 == 0 then
			slot0.curDressTypeDataDic[IslandShipDressHelperNew.DressType.Hat] = 0

			slot0.shipDressHelper:ChangeDressByType(IslandShipDressHelperNew.DressType.Hat, {
				id = 0,
				colorId = 0
			})
		end
	end
end

slot0_0.UpdateHatToggleDisplay = function(slot0, slot1)
	setActive(slot0.hatOn, not slot1)
	setActive(slot0.hatOff, slot1)
end

slot0_0.UpdateHatDisplay = function(slot0_1)
	local slot1, slot5, slot3_1, slot4_1
	if slot0_1.dressType ~= IslandShipDressHelperNew.DressType.Body then
		setActive(slot0_1.hatTF, false)

		return
	end

	slot1 = slot0_1.curDressTypeDataDic[slot0_1.dressType]

	if not slot1 or slot1 == 0 then
		setActive(slot0_1.hatTF, false)

		return
	end

	slot3_1 = (pg.island_dress_template.get_id_list_by_related_dress[slot1] or {})[1]

	if not slot3_1 then
		setActive(slot0_1.hatTF, false)

		return
	end

	setActive(slot0_1.hatTF, true)

	slot4_1 = pg.island_dress_template[slot3_1].type
	slot5 = slot0_1.dressUpAgency:GetBodyHatIsOn(slot1, slot3_1)

	slot0_1.shipDressHelper:ChangeDressByType(slot4_1, {
		id = slot5 and slot3_1 or 0
	})

	slot0_1.curDressTypeDataDic[slot4_1] = slot5 and slot3_1 or 0

	slot0_1:UpdateHatToggleDisplay(slot5)

	if pg.island_dress_template[slot3_1].takeoff_btn_is_hide == 1 then
		setActive(slot0_1.hatTF, false)
	end

	onButton(slot0_1, slot0_1.hatOn, function ()
		if slot0_1.curDressTypeDataDic[slot4_1] ~= slot3_1 then
			slot0_1.curDressTypeDataDic[slot4_1] = slot3_1

			slot0_1.shipDressHelper:ChangeDressByType(slot4_1, {
				id = slot3_1
			})
			slot0_1:UpdateHatToggleDisplay(true)
		end
	end)
	onButton(slot0_1, slot0_1.hatOff, function ()
		if slot0_1.curDressTypeDataDic[slot4_1] ~= 0 then
			slot0_1.curDressTypeDataDic[slot4_1] = 0

			slot0_1.shipDressHelper:ChangeDressByType(slot4_1, {
				id = 0
			})
			slot0_1:UpdateHatToggleDisplay(false)
		end
	end)
end

slot0_0.OnDressInitItem = function(slot0, slot1)
	slot0.dressCards[slot1] = IslandDressCard.New(slot1)
end

slot0_0.UpdateMorphDisplay = function(slot0_1)
	local slot3, slot1_1, slot2_1
	if slot0_1.dressType ~= IslandShipDressHelperNew.DressType.Body then
		setActive(slot0_1.morphTF, false)

		return
	end

	slot1_1 = slot0_1.curDressTypeDataDic[slot0_1.dressType]

	if not slot1_1 or slot1_1 == 0 then
		setActive(slot0_1.morphTF, false)

		return
	end

	slot2_1 = 0
	slot3 = pg.island_dress_template[slot1_1].cloth_related

	if slot3 and slot3 ~= 0 then
		slot2_1 = slot3
	end

	if slot2_1 == 0 then
		setActive(slot0_1.morphTF, false)

		return
	end

	setActive(slot0_1.morphTF, true)
	onButton(slot0_1, slot0_1.morphBtn, function ()
		slot0_1:DoMorphSwitch(slot1_1, slot2_1)
	end)
end

slot0_0.DoMorphSwitch = function(slot0_1, slot1, slot2_1)
	local slot3
	if slot0_1.morphing then
		return
	end

	slot0_1:SetMorphBlock(true)

	if not slot0_1.shipDressHelper then
		slot0_1:DoSwitch(slot2_1, function ()
			slot0_1:SetMorphBlock(false)
		end)

		return
	end

	slot3 = slot0_1.shipDressHelper

	slot3:DoMorphSwitch(slot1, slot2_1, function ()
		local slot0
		slot0 = slot0_1

		slot0:DoSwitch(slot2_1, function ()
			slot0_1:SetMorphBlock(false)
		end)
	end)
end

slot0_0.SetMorphBlock = function(slot0, slot1)
	slot0.morphing = slot1

	setActive(slot0.morphBlocker, slot1)
end

slot0_0.CanEsc = function(slot0)
	if slot0.morphing then
		return false
	end

	return true
end

slot0_0.DoSwitch = function(slot0, slot1, slot2)
	slot3 = IslandShipDressHelperNew.DressType.Body
	slot0.curDressTypeDataDic[slot3] = slot1

	slot0.shipDressHelper:ChangeDressByType(slot3, {
		colorId = 0,
		id = slot1
	}, slot2)
	slot0:CheckHatAutoTakeOff(slot1)
	slot0:UpdateHatDisplay()
	slot0:UpdateMorphDisplay()
end

slot0_0.AddLongPressListeners = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot6, slot5_1
	slot0_1.isLongPress = false

	slot5_1 = function()
		if slot0_1.isLongPress then
			slot0_1.dressDetailPopup:ExecuteAction("Hide")

			slot0_1.isLongPress = false
		end
	end

	slot6 = GetOrAddComponent(slot2_1, typeof(LongPressTrigger))

	slot6.onClick:RemoveAllListeners()
	slot6.onClick:AddListener(function ()
		if slot0_1.isLongPress then
			slot5_1()

			return
		end

		slot4_1()
	end)
	slot6.onLongPressed:RemoveAllListeners()
	slot6.onLongPressed:AddListener(function ()
		local slot0
		slot0_1.isLongPress = true
		slot0 = slot0_1._tf:InverseTransformPoint(tf(slot2_1).position)

		slot0_1.dressDetailPopup:ExecuteAction("Show", slot1_1, slot3_1, Vector2(slot0.x - tf(slot2_1).sizeDelta.x / 2, slot0.y + tf(slot2_1).sizeDelta.y / 2))
	end)
	slot6.onReleased:RemoveAllListeners()
	slot6.onReleased:AddListener(slot5_1)
end

slot0_0.OnDressUpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot4_1
	slot3 = slot0_1.dressCards[slot2]

	if not slot3 then
		slot0_1:OnDressInitItem(slot2)

		slot3 = slot0_1.dressCards[slot2]
	end

	slot4_1 = slot0_1.dressList[slot1 + 1]

	setActive(slot3.canSendTF, false)

	slot5 = slot4_1.ownCount ~= nil

	setActive(slot3.ownNumTF, slot5)

	if slot5 then
		setText(slot3.ownNumText, "×" .. slot4_1.ownCount)
	end

	slot6 = slot4_1.holdedShipId ~= nil

	setActive(slot3.shipHoldTF, slot6)

	if slot6 then
		GetImageSpriteFromAtlasAsync("island/IslandShipIcon/" .. IslandShip.StaticGetPrefab(slot4_1.holdedShipId), "", slot3.shipIcon)
	end

	setActive(slot3.redDot, slot4_1.needRedDot)

	slot7 = nil
	slot8 = slot4_1.id
	slot9 = tf(slot2)

	slot0_1:AddLongPressListeners(IslandShipDressDescBox.TYPE.DRESS, slot2, slot8, function ()
		slot0_1:ClickDressCardItem(slot4_1)
	end)

	slot10 = false

	if slot0_1.shipId == 0 then
		slot12 = slot0_1.dressType
		slot11 = slot0_1.curDressTypeDataDic[slot12]
		slot12 = slot11 ~= 0 and slot11 or nil
		slot10 = slot12 == slot4_1.id or slot12 == slot4_1:getConfig("cloth_related")

		setActive(slot3.exclusionTF, false)
	else
		slot11, slot12 = slot0_1:CheckDressIsExclusive(slot4_1.id)

		setActive(slot3.exclusionTF, slot11 or slot12)

		slot10 = slot0_1.curShipDressTypeDataDic[slot0_1.dressType]:CheckIsEqualByShipIdAndDressId(slot4_1.holdedShipId or 0, slot4_1.id)
	end

	slot3:Update(slot8, slot10)
end

slot0_0.OnSkinInitItem = function(slot0, slot1)
	slot0.skinCards[slot1] = IslandSkinCard.New(slot1)
end

slot0_0.OnSkinUpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot4_1
	slot3 = slot0_1.skinCards[slot2]

	if not slot3 then
		slot0_1:OnSkinInitItem(slot2)

		slot3 = slot0_1.skinCards[slot2]
	end

	slot4_1 = slot0_1.skinList[slot1 + 1]

	setActive(tf(slot2):Find("changeColor"), true)

	slot6 = slot0_1.curSkinId

	slot3:Update(slot4_1, slot6 ~= 0 and slot6 or nil)
	slot0_1:AddLongPressListeners(IslandShipDressDescBox.TYPE.SKIN, slot2, slot4_1, function ()
		slot0_1:ClickSkinCardItem(slot4_1)
	end)
end

slot0_0.ChangeModelBySkinAndSkinColor = function(slot0)
	local slot2, slot4, slot9, slot10, slot11
	slot1 = slot0.characterAgency:GetShipById(slot0.shipId)
	slot2 = {}

	for slot7, slot8 in ipairs({
		IslandShipDressHelperNew.DressType.BackDecorate,
		IslandShipDressHelperNew.DressType.Flotage,
		IslandShipDressHelperNew.DressType.Footprint
	}) do
		slot9 = slot0.curShipDressTypeDataDic[slot8]

		if slot9 and slot9.dress_id and slot9.dress_id ~= 0 then
			if slot0.curSkinId ~= 0 then
				slot10 = pg.island_dress_template[slot9.dress_id].exclusive_skin
				slot11 = slot10 == "" and {}
				slot11 = slot11 or slot10

				for slot15, slot16 in ipairs(slot11) do
					if slot16 == slot0.curSkinId then
						table.insert(slot2, slot9.dress_id)
						slot9:SetShipAndDressId(nil, nil)
					end
				end
			else
				slot10 = pg.island_dress_template[slot9.dress_id].exclusive_default_skin
				slot11 = slot10 == "" and {}
				slot11 = slot11 or slot10

				for slot15, slot16 in ipairs(slot11) do
					if slot16 == slot0.shipId then
						table.insert(slot2, slot9.dress_id)
						slot9:SetShipAndDressId(nil, nil)
					end
				end
			end
		end
	end

	if #slot2 > 0 then
		slot4 = ""

		for slot8, slot9 in ipairs(slot2) do
			slot10 = pg.island_dress_template[slot9].name

			if slot8 > 1 then
				slot10 = "," .. slot10
			end

			slot4 = slot4 .. slot10
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_mutually_exclusive", slot4))
	end

	slot0:emit(IslandShipMainPage.CLEAR_ITEM_ANIMATOR)

	slot4 = slot1:GetModelBySkinAndColorId(slot0.curSkinId, slot0.curskinColorId)

	if #slot2 > 0 then
		slot0.shipDressHelper:ChangeModelTransfromByUnitIdAndChangeDress(slot4, slot2, nil, nil, true)
	else
		slot0.shipDressHelper:ChangeModelTransfromByUnitId(slot4, nil, true)
	end
end

slot0_0.ClickSkinCardItem = function(slot0, slot1)
	if slot1 == slot0.curSkinId then
		slot0.curSkinId = 0
	else
		slot0.curSkinId = slot1
	end

	slot0:UpdateSkinList()

	if slot0.curSkinId ~= 0 then
		slot0.curskinColorId = slot0.characterAgency:GetCurrentSkinColorByShipId(slot0.shipId, slot0.curSkinId)
	end

	slot0:ChangeModelBySkinAndSkinColor()
	slot0:UpdateColorList()
	slot0:UpdateHatDisplay()
end

slot0_0.ClearSkinSelected = function(slot0, slot1)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_CHANGE_ROLE_DRESS_DONE, slot0.OnChangeRoleDressDone)
	slot0:AddListener(GAME.ISLAND_SEND_ROLE_DRESS_READ_DONE, slot0.OnSendRoleDressReadDone)
	slot0:AddListener(GAME.ISLAND_SEND_COMMANDER_DRESS_READ_DONE, slot0.OnSendRoleDressReadDone)
	slot0:AddListener(GAME.ISLAND_BUY_ROLE_SKIN_COLOR_DONE, slot0.OnBuyRoleSkinColorDone)
	slot0:AddListener(GAME.ISLAND_BUY_ROLE_DRESS_COLOR_DONE, slot0.OnBuyRoleDressColorDone)
	slot0:AddListener(GAME.ISLAND_SHOP_OP_DONE, slot0.GetBuySkindDone)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_CHANGE_ROLE_DRESS_DONE, slot0.OnChangeRoleDressDone)
	slot0:RemoveListener(GAME.ISLAND_SEND_ROLE_DRESS_READ_DONE, slot0.OnSendRoleDressReadDone)
	slot0:RemoveListener(GAME.ISLAND_SEND_COMMANDER_DRESS_READ_DONE, slot0.OnSendRoleDressReadDone)
	slot0:RemoveListener(GAME.ISLAND_BUY_ROLE_SKIN_COLOR_DONE, slot0.OnBuyRoleSkinColorDone)
	slot0:RemoveListener(GAME.ISLAND_BUY_ROLE_DRESS_COLOR_DONE, slot0.OnBuyRoleDressColorDone)
	slot0:RemoveListener(GAME.ISLAND_SHOP_OP_DONE, slot0.GetBuySkindDone)
end

slot0_0.OnClosePage = function(slot0, slot1)
end

slot0_0.OnInit = function(slot0_1)
	local slot5, slot4_1
	onButton(slot0_1, slot0_1.saveBtn, function ()
		if not slot0_1:CheckDressIsDirty() then
			if slot0_1.changeDressType then
				pg.m02:sendNotification(GAME.ISLAND_CHEATER_CHANGE_VIEW_DRESSID, {
					type = slot0_1.changeDressType,
					game_type = PlayRoomTools.GetGameTypeID(),
					ship_id = slot0_1.shipId
				})
				pg.m02:sendNotification(GAME.PLAY_ROOM_REFRESH_ROOM_INFO)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_save1"))

			return
		end

		slot0_1:SaveDressUpDataHandle()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.dressUpConfireBtn, function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_COMMON,
			content = i18n("island_dressup_tip"),
			onYes = function ()
				slot0_1:SaveDressUpDataHandle()
			end,
			onNo = function ()
			end
		})
	end, SFX_PANEL)

	slot4_1 = function()
		slot0_1:ResetDressUp()
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.restBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.sortBtn, function ()
		local slot0
		slot0 = slot0_1.sortPage

		slot0:ExecuteAction("Show", slot0_1.indexData, function (slot0)
			slot0_1:OnSort(slot0)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.orderBtn, function ()
		slot0_1:OnOrder(1 - slot0_1.indexData.order)
	end, SFX_PANEL)
end

slot0_0.OnSort = function(slot0, slot1)
	slot0.indexData.sortKey = slot1

	slot0:UpdateOrderTxt()
	slot0:UpdateDressUpList()
end

slot0_0.OnOrder = function(slot0, slot1)
	slot0.indexData.order = slot1
	slot0.orderBtn.localScale = Vector3(1, slot1 == 1 and 1 or -1, 1)

	slot0:UpdateDressUpList()
end

slot0_0.UpdateOrderTxt = function(slot0)
	slot0.orderTxt.text = slot0_0.SORTCN[slot0.indexData.sortKey]
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot0.currentToggleIndex = slot1

	if slot0.currentToggleIndex == 4 then
		setActive(slot0.dressTF, false)
		setActive(slot0.skinTF, true)
		setActive(slot0.hatTF, false)
		slot0:GetSkinList()
		slot0:UpdateSkinList()
		slot0:UpdateColorList()
	else
		slot0.dressType = slot1_0[slot0.currentToggleIndex]

		if slot0.SmoothFunc then
			if slot0.dressType == IslandShipDressHelperNew.DressType.BackDecorate then
				slot0.SmoothFunc(Quaternion.Euler(0, 0, 0))
			else
				slot0.SmoothFunc(Quaternion.Euler(0, 180, 0))
			end
		end

		setActive(slot0.dressTF, true)
		setActive(slot0.skinTF, false)
		slot0:GetDressUpList()
		slot0:UpdateDressUpList()
		slot0:UpdateHatDisplay()
		slot0:UpdateMorphDisplay()
		slot0:UpdateOrderTxt()
		slot0:UpdateColorList(true)
	end
end

slot0_0.GetDressUpList = function(slot0)
	local slot1, slot4, slot6
	slot0.dressList = {}

	if slot0.shipId == 0 then
		slot4 = slot0.dressType

		for slot4, slot5 in ipairs(slot0.dressUpAgency:GetHasDressByType(slot4)) do
			slot6 = pg.island_dress_template[slot5.id]

			if slot6.is_hide ~= 1 then
				table.insert(slot0.dressList, IslandDressItem.New({
					id = slot5.id,
					quality = slot6.quality,
					needRedDot = slot5.state == 0
				}))
			end
		end
	else
		for slot4, slot5 in pairs(slot0.characterAgency:GetAllOwnDressDic()) do
			if slot5:getConfigTable().type == slot0.dressType and slot5.num > 0 and slot5:getConfigTable().is_hide ~= 1 then
				table.insert(slot0.dressList, IslandDressItem.New({
					id = slot5.id,
					ownCount = slot5.num,
					needRedDot = slot5.read == 0,
					quality = pg.island_dress_template[slot5.id].quality
				}))
			end
		end

		for slot4, slot5 in pairs(slot0.characterAgency:GetShipHoldedDressDic()) do
			for slot9, slot10 in ipairs(slot5) do
				if slot10:getConfigTable().type == slot0.dressType and slot10:getConfigTable().is_hide ~= 1 then
					table.insert(slot0.dressList, IslandDressItem.New({
						id = slot10.dress_id,
						holdedShipId = slot10.ship_id,
						quality = pg.island_dress_template[slot10.dress_id].quality
					}))
				end
			end
		end
	end

	slot1 = nil

	if slot0.indexData.sortKey == slot0_0.SORT_DEFAULT then
		slot1 = {
			function (slot0)
				return slot0.holdedShipId and 0 or 1
			end,
			function (slot0)
				return slot0.needRedDot and 0 or 1
			end,
			function (slot0)
				return -slot0.quality
			end,
			function (slot0)
				return -slot0.id
			end
		}
	end

	table.sort(slot0.dressList, CompareFuncs(slot1))
end

slot0_0.GetSkinList = function(slot0)
	if slot0.shipId ~= 0 then
		slot0.skinList = {}
		slot1 = ipairs
		slot2 = pg.island_skin_template.get_id_list_by_ship_group[slot0.shipId] or {}

		for slot4, slot5 in slot1(slot2) do
			if slot0.characterAgency:CheckSkinIsOwned(slot5) then
				table.insert(slot0.skinList, slot5)
			end
		end
	end
end

slot0_0.UpdateSkinList = function(slot0)
	local slot1
	slot1 = #slot0.skinList

	setActive(slot0.skinRectTF, slot1 ~= 0)
	setActive(slot0.skinEmpty, slot1 == 0)
	slot0.skinRect:SetTotalCount(slot1)
	setText(slot0.skinEmptyTips, i18n("island_dress_no_item"))
end

slot0_0.UpdateDressUpList = function(slot0)
	local slot1
	if slot0.currentToggleIndex == 4 then
		return
	end

	slot1 = #slot0.dressList

	setActive(slot0.dressRectTF, slot1 ~= 0)
	setActive(slot0.dressEmpty, slot1 == 0)
	setText(slot0.dressEmptyTips, i18n("island_dress_no_item"))
	setActive(slot0.sortBtn, false)

	if slot1 ~= 0 then
		slot0.dressRect:SetTotalCount(slot1)
	end
end

slot0_0.OnShow = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	slot0.changeDressType = slot5
	slot0.SmoothFunc = slot4
	slot0.isFirstDressUp = slot2

	setActive(slot0.color_listPanel, false)
	setActive(slot0.saveBtn, not slot2)
	setActive(slot0.restBtn, not slot2)

	slot0.shipDressHelper = slot3
	slot0.island = getProxy(IslandProxy):GetIsland()
	slot0.characterAgency = slot0.island:GetCharacterAgency()
	slot6 = slot0.island
	slot0.dressUpAgency = slot6:GetDressUpAgency()
	slot0.shipId = slot1
	slot0.indexData = {
		order = 1,
		sortKey = slot0_0.SORT_DEFAULT
	}
	slot0.smothObj = smothObj

	slot0:InitCurDressData()
	setActive(slot0.dressUpConfireBtn, slot2)

	if slot1 == 0 then
		setActive(slot0.toggles[4], false)
		setActive(slot0.toggles[5], not slot2)
		setActive(slot0.toggles[6], not slot2)
		setActive(slot0.toggles[7], not slot2)
		triggerToggle(slot0.toggles[1], true)
	else
		setActive(slot0.toggles[4], true)
		triggerToggle(slot0.toggles[4], true)
	end

	if slot0.changeDressType then
		for slot9, slot10 in ipairs(pg.gameset.bar_not_display_dress_type.description) do
			for slot14, slot15 in pairs(slot1_0) do
				if slot15 == slot10 then
					setActive(slot0.toggles[slot14], false)
				end
			end
		end
	end

	setActive(slot0.toggles[1], slot1 == 0)
	setActive(slot0.toggles[2], slot1 == 0)
	setActive(slot0.toggles[3], slot1 == 0)
	slot0:UpdateRightReddot()
end

slot0_0.InitCurDressData = function(slot0)
	local slot7
	slot0.curDressTypeDataDic = {}
	slot0.curShipDressTypeDataDic = {}
	slot0.dressColorDic = {}

	if slot0.shipId == 0 then
		slot1 = slot0.isFirstDressUp and IslandShipDressHelperNew.CommanderCustom or IslandShipDressHelperNew.DressType

		for slot5, slot6 in pairs(slot1) do
			slot7 = slot0.isFirstDressUp and IslandShipDressHelperNew.GetInitDressByType(slot6)
			slot7 = slot7 or slot0.dressUpAgency:GetDressByType(slot6)
			slot0.curDressTypeDataDic[slot6] = slot7

			if slot7 then
				slot0.dressColorDic[slot7] = slot0.dressUpAgency:GetCurrentColorByDressId(slot7)
			end
		end
	else
		slot0.curSkinId = slot0.characterAgency:GetShipById(slot0.shipId):GetCurSkinId()

		if slot0.curSkinId == 0 then
			slot0.curskinColorId = 0
		else
			slot0.curskinColorId = slot0.characterAgency:GetCurrentSkinColorByShipId(slot0.shipId, slot0.curSkinId)
		end

		for slot5, slot6 in pairs(IslandShipDressHelperNew.ExtraDressType) do
			slot0.curShipDressTypeDataDic[slot6] = IslandShipDressItem.New(slot0.characterAgency:GetCurDressIdByShipId(slot0.shipId, slot6) or {})
		end
	end
end

slot0_0.CheckDressIsDirty = function(slot0)
	if slot0.shipId == 0 then
		for slot4, slot5 in pairs(slot0.curDressTypeDataDic) do
			if (slot0.dressUpAgency:GetDressByType(slot4) or 0) ~= slot5 then
				return true
			end

			if slot5 ~= 0 and slot0.dressUpAgency:GetCurrentColorByDressId(slot5) ~= (slot0.dressColorDic[slot5] or 0) then
				return true
			end
		end

		return false
	else
		slot2 = slot0.characterAgency:GetShipById(slot0.shipId):GetCurSkinId()
		slot3 = slot0.characterAgency:GetCurrentSkinColorByShipId(slot0.shipId, slot2)

		if slot2 ~= slot0.curSkinId or slot3 ~= slot0.curskinColorId then
			return true
		end

		for slot7, slot8 in pairs(slot0.curShipDressTypeDataDic) do
			if not slot8:CheckIsEqualByShipDressItem(slot0.characterAgency:GetCurDressIdByShipId(slot0.shipId, slot7) or {}) then
				return true
			end
		end

		return false
	end
end

slot0_0.ResetDressUp = function(slot0_1)
	local slot6, slot7, slot8, slot9
	if slot0_1.shipId == 0 then
		for slot4, slot5 in pairs(IslandShipDressHelperNew.DressType) do
			slot6 = slot0_1.dressUpAgency:GetDressByType(slot5)
			slot6 = slot6 or 0
			slot7 = slot0_1.dressUpAgency:GetCurrentColorByDressId(slot6)
			slot8 = slot0_1.curDressTypeDataDic[slot5]
			slot9 = slot0_1.dressColorDic[slot8]

			if slot6 == slot8 and slot9 ~= slot7 then
				slot0_1.shipDressHelper:ChangeCommanderPartColor(slot5, slot7)

				return
			end

			slot0_1.shipDressHelper:ChangeDressByType(slot5, {
				id = slot6,
				colorId = slot7
			})

			slot0_1.curDressTypeDataDic[slot5] = slot6
			slot0_1.dressColorDic[slot6] = slot7
		end

		slot0_1:UpdateDressUpList()
		slot0_1:UpdateHatDisplay()
		slot0_1:UpdateMorphDisplay()
	else
		local slot1_1
		slot1_1 = slot0_1.characterAgency
		slot1_1 = slot1_1:GetShipById(slot0_1.shipId)

		if (function ()
			local slot0, slot1
			slot0 = slot1_1:GetCurSkinId()
			slot1 = slot0_1.characterAgency:GetCurrentSkinColorByShipId(slot0_1.shipId, slot0)

			if slot0 ~= slot0_1.curSkinId or slot1 ~= slot0_1.curskinColorId then
				slot0_1.curSkinId = slot0
				slot0_1.curskinColorId = slot1

				return true
			end

			return false
		end)() then
			slot0_1.shipDressHelper:ChangeModelTransfromByUnitId(slot1_1:GetModelBySkinAndColorId(slot0_1.curSkinId, slot0_1.curskinColorId))
			slot0_1:UpdateSkinList()
			slot0_1:UpdateColorList()
		end

		for slot7, slot8 in ipairs({
			IslandShipDressHelperNew.DressType.BackDecorate,
			IslandShipDressHelperNew.DressType.Flotage,
			IslandShipDressHelperNew.DressType.Footprint
		}) do
			slot9 = slot0_1.characterAgency:GetCurDressIdByShipId(slot0_1.shipId, slot8)
			slot9 = slot9 or {}

			slot0_1.shipDressHelper:ChangeDressByType(slot8, {
				colorId = 0,
				id = slot9.dress_id or 0
			})

			slot0_1.curShipDressTypeDataDic[slot8] = IslandShipDressItem.New(slot9)
		end

		slot0_1:UpdateDressUpList()
	end
end

slot0_0.CheckShipCanSave = function(slot0)
	slot1 = true

	if not slot0.characterAgency:CheckSkinIsOwned(slot0.curSkinId) then
		slot0.curSkinId = slot0.characterAgency:GetShipById(slot0.shipId):GetCurSkinId()
		slot1 = false
	end

	if slot0.curSkinId ~= 0 and not slot0.characterAgency:CheckSkinColorIsOwned(slot0.curSkinId, slot0.curskinColorId) then
		slot0.curskinColorId = slot0.characterAgency:GetCurrentSkinColorByShipId(slot0.shipId, slot0.curSkinId)
		slot1 = false
	end

	return slot1
end

slot0_0.SaveDressUpDataHandle = function(slot0, slot1)
	if slot0.shipId == 0 then
		slot0:SaveDressUpData(slot1)
	else
		if not slot0:CheckShipCanSave() then
			slot0.shipDressHelper:ChangeModelTransfromByUnitId(slot0.characterAgency:GetShipById(slot0.shipId):GetModelBySkinAndColorId(slot0.curSkinId, slot0.curskinColorId))
			slot0:UpdateSkinList()
			slot0:UpdateColorList()
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_save2"))
			existCall(slot1)

			return
		end

		slot0:SaveDressUpData(slot1)
	end
end

slot0_0.SaveDressUpData = function(slot0_1, slot1_1)
	local slot11, slot3_1, slot4_1
	if slot0_1.shipId == 0 then
		slot3_1, slot4_1 = (function ()
			local slot0, slot1, slot8, slot9
			slot0 = {}
			slot1 = {}

			for slot5, slot6 in pairs(slot0_1.curDressTypeDataDic) do
				slot8 = false

				if slot6 ~= slot0_1.dressUpAgency:GetDressByType(slot5) then
					slot8 = true
				end

				if slot5 == IslandShipDressHelperNew.DressType.Hat and slot6 == 0 then
					slot8 = true
				end

				if slot8 then
					table.insert(slot0, {
						type = slot5,
						id = slot6
					})
				end

				slot9 = slot0_1.dressColorDic[slot6]
				slot9 = slot9 or 0

				if slot0_1.dressUpAgency:GetCurrentColorByDressId(slot6) ~= slot9 then
					table.insert(slot1, {
						id = slot6,
						color = slot9
					})
				end
			end

			return slot0, slot1
		end)()

		pg.m02:sendNotification(GAME.ISLAND_CHANGE_COMMANDER_DRESS, {
			dress_List = slot3_1,
			color_list = slot4_1,
			island_id = slot0_1.island.id
		})
		existCall(slot1_1)
	else
		local slot2_1, slot5_1, slot6_1
		slot2_1 = {}
		slot3_1 = {}
		slot4_1 = {}
		slot5_1 = {}

		for slot9, slot10 in pairs(slot0_1.curShipDressTypeDataDic) do
			slot11 = slot0_1.characterAgency:GetCurDressIdByShipId(slot0_1.shipId, slot9)
			slot11 = slot11 or {}

			if not slot10:CheckIsEqualByShipDressItem(slot11) then
				if not slot10.dress_id then
					table.insert(slot3_1, slot11.dress_id)
				elseif slot10.ship_id ~= 0 then
					if slot11.dress_id then
						table.insert(slot5_1, slot11.dress_id)
					end

					table.insert(slot4_1, {
						ship_id = slot10.ship_id,
						dress_id = slot10.dress_id
					})
				else
					if slot11.dress_id then
						table.insert(slot3_1, slot11.dress_id)
					end

					table.insert(slot2_1, {
						ship_id = slot10.ship_id,
						dress_id = slot10.dress_id
					})
				end
			end
		end

		slot6_1 = function()
			pg.m02:sendNotification(GAME.ISLAND_CHANGE_DRESS, {
				dress_List = slot2_1,
				unload_dress = slot3_1,
				ship_id = slot0_1.shipId,
				skin_id = slot0_1.curSkinId,
				color_id = slot0_1.curskinColorId
			})

			if slot0_1.changeDressType then
				pg.m02:sendNotification(GAME.ISLAND_CHEATER_CHANGE_VIEW_DRESSID, {
					type = slot0_1.changeDressType,
					game_type = PlayRoomTools.GetGameTypeID(),
					ship_id = slot0_1.shipId
				})
			end
		end

		if #slot4_1 == 0 then
			slot6_1()
			existCall(slot1_1)

			return
		end

		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_DRESS_WEAR_CONFIRE,
			content = i18n("island_dress_replace_tip"),
			needconfirmDressList = slot4_1,
			onYes = function ()
				for slot3, slot4 in ipairs(slot4_1) do
					table.insert(slot2_1, slot4)
				end

				for slot3, slot4 in ipairs(slot5_1) do
					table.insert(slot3_1, slot4)
				end

				slot6_1()
				existCall(slot1_1)
			end,
			onNo = function ()
				existCall(slot1_1)
			end
		})
	end
end

slot0_0.CheckInReturn = function(slot0_1, slot1_1)
	if slot0_1.morphing then
		return
	end

	if not slot0_1:CheckDressIsDirty() then
		existCall(slot1_1)

		return
	end

	if not slot0_1:CheckShipCanSave() then
		existCall(slot1_1)
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_exit2"))

		return
	end

	slot0_1:ShowMsgBox({
		type = IslandMsgBox.TYPE_COMMON,
		content = i18n("island_dressup_tip_1"),
		onYes = function ()
			slot0_1:SaveDressUpDataHandle(slot1_1)
		end,
		onNo = function ()
			existCall(slot1_1)
		end
	})
end

slot0_0.OnChangeRoleDressDone = function(slot0)
	for slot4, slot5 in pairs(slot0.curShipDressTypeDataDic) do
		slot0.curShipDressTypeDataDic[slot4] = IslandShipDressItem.New(slot0.characterAgency:GetCurDressIdByShipId(slot0.shipId, slot4) or {})
	end

	slot0:GetDressUpList()
	slot0:UpdateDressUpList()
end

slot0_0.OnSendRoleDressReadDone = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		for slot10, slot11 in ipairs(slot0.dressList) do
			if slot11.id == slot6 and slot11.needRedDot then
				slot11.needRedDot = false
			end
		end
	end

	slot0:UpdateDressUpList()
	slot0:UpdateRightReddot()
end

slot0_0.OnBuyRoleSkinColorDone = function(slot0)
	slot0:UpdateColorList()
end

slot0_0.OnBuyRoleDressColorDone = function(slot0)
	slot0:UpdateColorList(true)
end

slot0_0.GetBuySkindDone = function(slot0)
	slot0:UpdateSkinList()
end

slot0_0.UpdateRightReddot = function(slot0)
	local slot1, slot9, slot10
	slot1 = slot0.shipId == 0 and {
		1,
		2,
		3,
		5,
		6,
		7
	}
	slot1 = slot1 or {
		5,
		6,
		7
	}

	for slot5, slot6 in ipairs(slot1) do
		slot9 = false
		slot10 = slot1_0[slot6]

		setActive(slot0.toggles[slot6]:Find("red_dot"), (slot0.shipId ~= 0 or slot0.dressUpAgency:CheckRedDotByDressType(slot10)) and slot0.characterAgency:CheckRedDotByDressType(slot10))
	end
end

slot0_0.UpdateColorPanel = function(slot0_1)
	if not (function ()
		local slot0
		if slot0_1.isDressColor then
			slot0 = slot0_1.curDressTypeDataDic[slot0_1.dressType]

			if not slot0 or slot0 == 0 then
				return false
			end

			return #(pg.island_dress_colordiff_template.get_id_list_by_belongto_dress[slot0] or {}) > 0
		end

		if not (slot0_1.curSkinId ~= 0 and slot0_1.curSkinId or nil) then
			return false
		end

		return true
	end)() then
		setActive(slot0_1.color_listPanel, false)

		return
	end

	setActive(slot0_1.color_listPanel, true)
end

slot0_0.UpdateColorUnlockState = function(slot0_1)
	local slot5, slot6, slot1_1, slot2_1, slot3_1
	slot1_1, slot2_1, slot3_1 = nil

	if slot0_1.isDressColor then
		slot3_1 = slot0_1.curDressTypeDataDic[slot0_1.dressType]

		if not slot3_1 or slot3_1 == 0 then
			return true
		end

		slot2_1 = slot0_1.dressColorDic[slot3_1] or 0
		slot1_1 = pg.island_dress_colordiff_template[slot2_1]
	else
		slot1_1 = pg.island_skin_colordiff_template[slot0_1.curskinColorId]
	end

	slot5, slot6 = (function ()
		if slot0_1.isDressColor then
			if slot0_1.shipId == 0 then
				if slot0_1.dressUpAgency:CheckDressColorIsOwned(slot3_1, slot2_1) then
					return true
				end
			else
				return true
			end

			return false, true
		else
			if not slot0_1.curskinColorId or slot0_1.curskinColorId == 0 then
				return true
			end

			if slot0_1.characterAgency:CheckSkinColorIsOwned(slot0_1.curSkinId, slot0_1.curskinColorId) then
				return true
			end

			return false, slot0_1.characterAgency:CheckSkinIsOwned(slot0_1.curSkinId)
		end
	end)()

	if slot5 then
		setActive(slot0_1.color_bg_unlock, true)
		setActive(slot0_1.color_bg_locked, false)
	else
		setActive(slot0_1.color_bg_unlock, false)
		setActive(slot0_1.color_bg_locked, true)
		GetImageSpriteFromAtlasAsync("island/" .. pg.island_item_data_template[slot1_1.cost[1][1]].icon, "", slot0_1.color_cost_item_icon)
		setText(slot0_1.color_cost_item_count, "×" .. slot1_1.cost[1][2])
		setActive(slot0_1.color_lockedBtn, slot6)
	end

	onButton(slot0_1, slot0_1.color_lockedBtn, function ()
		local slot2, slot0_2
		slot0_2 = function()
			if slot0_1.isDressColor then
				pg.m02:sendNotification(GAME.ISLAND_BUY_ROLE_DRESS_COLOR, {
					id = slot0_1.shipId,
					dress_id = slot3_1,
					color_id = slot2_1
				})
			else
				pg.m02:sendNotification(GAME.ISLAND_BUY_ROLE_SKIN_COLOR, {
					ship_id = slot0_1.shipId,
					skin_id = slot0_1.curSkinId,
					color_id = slot0_1.curskinColorId
				})
			end
		end

		slot2 = i18n("island_dress_color_buy", pg.island_item_data_template[slot1_1.cost[1][1]].name .. "x" .. slot1_1.cost[1][2])

		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_COMMON,
			content = slot2,
			onYes = function ()
				if not (function (slot0)
					slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()

					for slot5, slot6 in ipairs(slot0) do
						if slot1:GetOwnCount(slot6[1]) < slot6[2] then
							return false
						end
					end

					return true
				end)(slot1_1.cost) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

					return
				end

				slot0_2()
			end,
			onNo = function ()
			end
		})
	end)
end

slot0_0.UpdateColorItemList = function(slot0_1)
	(function ()
		local slot0, slot1, slot2, slot9, slot11
		slot0_1.colorItemList = {}

		if slot0_1.isDressColor then
			slot0 = slot0_1.curDressTypeDataDic[slot0_1.dressType]
			slot1 = slot0_1.dressColorDic[slot0]
			slot2 = pg.island_dress_colordiff_template.get_id_list_by_belongto_dress[slot0]
			slot2 = slot2 or {}

			if #slot2 > 0 then
				table.insert(slot0_1.colorItemList, {
					itemId = 0,
					selected = slot1 == 0,
					owned = true
				})

				for slot8, slot9 in ipairs(slot2) do
					slot11 = slot0_1.dressUpAgency:CheckDressColorIsOwned(slot0, slot9)

					table.insert(slot0_1.colorItemList, {
						itemId = slot9,
						selected = slot1 == slot9,
						owned = slot11,
						costItemIcon = pg.island_dress_colordiff_template[slot9].color_icon
					})
				end
			end
		else
			slot0 = pg.island_skin_colordiff_template.get_id_list_by_skin_group[slot0_1.curSkinId] or {}
			slot2 = slot0_1.characterAgency:CheckSkinIsOwned(slot0_1.curSkinId)

			table.insert(slot0_1.colorItemList, {
				itemId = 0,
				selected = slot0_1.curskinColorId == 0,
				owned = slot2
			})

			for slot6, slot7 in ipairs(slot0) do
				slot9 = slot0_1.characterAgency:CheckSkinColorIsOwned(slot0_1.curSkinId, slot7)

				table.insert(slot0_1.colorItemList, {
					itemId = slot7,
					selected = slot0_1.curskinColorId == slot7,
					owned = slot9,
					costItemIcon = pg.island_skin_colordiff_template[slot7].color_icon
				})
			end
		end
	end)()
	slot0_1.colorItemUIList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot0_1.colorItemList[slot1 + 1]

			setActive(slot2:Find("select"), slot3.selected)

			slot4_2 = slot3.itemId

			setActive(slot2:Find("orginName"), slot4_2 == 0)
			setActive(slot2:Find("locked"), slot4_2 == 0)
			setActive(slot2:Find("icon"), false)

			if slot3.costItemIcon then
				setActive(slot2:Find("icon"), true)
				GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. slot3.costItemIcon, "", slot2:Find("icon"))
			end

			setActive(slot2:Find("locked"), not slot3.owned)
			onButton(slot0_1, slot2, function ()
				local slot0
				if slot0_1.isDressColor then
					slot0 = slot0_1.curDressTypeDataDic[slot0_1.dressType]

					if slot4_2 == slot0_1.dressColorDic[slot0] then
						return
					end

					slot0_1.dressColorDic[slot0] = slot4_2

					slot0_1.shipDressHelper:ChangeCommanderPartColor(slot0_1.dressType, slot4_2)
				else
					if slot4_2 == slot0_1.curskinColorId then
						return
					end

					slot0_1.curskinColorId = slot4_2

					slot0_1:ChangeModelBySkinAndSkinColor()
				end

				slot0_1:UpdateColorList(slot0_1.isDressColor)
			end)
		end
	end)
	slot0_1.colorItemUIList:align(#slot0_1.colorItemList)
end

slot0_0.UpdateColorList = function(slot0, slot1)
	slot0.isDressColor = slot1

	slot0:UpdateColorPanel()
	slot0:UpdateColorUnlockState()
	slot0:UpdateColorItemList()
end

slot0_0.OnHide = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.shipDressHelper then
		slot0.shipDressHelper:StopMorphSwitch()
	end

	slot0:SetMorphBlock(false)
	ClearLScrollrect(slot0.dressRect)
	ClearLScrollrect(slot0.skinRect)

	slot1 = pairs
	slot2 = slot0.dressCards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.dressCards = nil
	slot1 = pairs
	slot2 = slot0.skinCards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.skinCards = nil

	if slot0.dressDetailPopup then
		slot0.dressDetailPopup:Destroy()

		slot0.dressDetailPopup = nil
	end
end

return slot0_0
