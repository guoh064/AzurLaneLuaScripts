slot0 = class("Dorm3dSkinSelectLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "Dorm3dSkinSelectLayer"
end

slot0.init = function(slot0)
	slot0.btnChange = slot0._tf:Find("BG/bottom/btn_change")
	slot0.btnBuy = slot0._tf:Find("BG/bottom/btn_buy")
	slot0.priceText = slot0._tf:Find("BG/bottom/btn_buy/Price")
	slot0.line = slot0._tf:Find("BG/bottom/Line")
	slot0.desc = slot0._tf:Find("BG/bottom/desc")
	slot0.loader = AutoLoader.New()
end

slot0.SetApartment = function(slot0, slot1)
	slot0.apartment = slot1
end

slot0.didEnter = function(slot0_1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0_1._tf

	setText(slot2:Find("BG/Scroll/Content/Unlock/Title/Text"), i18n("word_unlock"))

	slot2 = slot0_1._tf

	setText(slot2:Find("BG/Scroll/Content/Lock/Title/Text"), i18n("word_lock"))

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("btn_back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("BG/Close"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnChange, function ()
		local slot0
		if slot0_1.contextData.isPublicRoom then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_skin_unlock"))

			return
		end

		if slot0_1:IsSameSkin() then
			return
		end

		slot0_1:emit(Dorm3dSkinSelectMediator.CHANGE_SKIN, slot0_1.contextData.groupId, slot0_1.selectedSkinId, slot0_1.hiddenList)

		if not slot0_1.contextData.onSwitchSkin then
			slot0 = pg.dorm3d_resource[slot0_1.selectedSkinId].wear_anim

			if slot0 and slot0 ~= "" then
				slot0_1.contextData.ladyEnv:PlaySingleAction(slot0)
			end
		end

		slot0_1.sortSkinId = slot0_1.selectedSkinId

		slot0_1:FlushSkinList()
	end, SFX_PANEL)

	slot4 = function()
		local slot0, slot1, slot3, slot4, slot5, slot6, slot7, slot2_2
		slot0 = slot0_1.skinDic[slot0_1.selectedSkinId]
		slot1 = slot0:GetType()

		if slot1 == 2 then
			slot2_2 = slot0:GetPublicRoomId()

			if getProxy(ApartmentProxy):getRoom(slot2_2) then
				slot0_1:emit(Dorm3dSkinSelectMediator.OPEN_ROOM_UNLOCK_WINDOW, slot2_2, slot0_1.contextData.groupId)
			else
				slot0_1:emit(Dorm3dSkinSelectMediator.OPEN_ROOM_UNLOCK_WINDOW, slot2_2)
			end
		elseif slot1 == 3 then
			slot2_2 = slot0:GetShopId()
			slot3 = CommonCommodity.New({
				id = slot2_2
			}, Goods.TYPE_SHOPSTREET)
			slot4, slot5, slot6 = slot3:GetPrice()
			slot7 = Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = slot3:GetResType(),
				count = slot4
			})

			slot0_1:emit(Dorm3dSkinSelectMediator.OPEN_SHOP_WINDOW, {
				content = {
					icon = "<icon name=" .. slot3:GetResIcon() .. " w=1.1 h=1.1/>",
					off = slot5,
					cost = slot7.count,
					old = slot6,
					name = slot0:GetName()
				},
				tip = i18n("dorm3d_shop_gift_tip"),
				drop = slot0,
				onYes = function ()
					slot0_1:emit(GAME.SHOPPING, {
						silentTip = true,
						count = 1,
						id = slot2_2
					})
				end
			})
		end
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.btnBuy, slot4, slot5)

	slot0_1.selectedSkinId = slot0_1.contextData.ladyEnv.skinId
	slot0_1.sortSkinId = slot0_1.selectedSkinId
	slot0_1.skinDic = {}

	for slot4, slot5 in ipairs(slot0_1.contextData.ladyEnv.skinIdList) do
		slot0_1.skinDic[slot5] = Dorm3dSkin.New({
			configId = slot5
		})
	end

	slot0_1:FlushSkinList()
end

slot0.FlushSkinList = function(slot0_1)
	local slot4, slot5, slot2_1, slot3_1
	slot2_1 = {}
	slot3_1 = {}

	_.each(slot0_1.contextData.ladyEnv.skinIdList, function (slot0)
		if slot0_1.skinDic[slot0]:IsShow() then
			if ApartmentProxy.CheckUnlockConfig(slot0_1.skinDic[slot0]:GetUnlock()) then
				table.insert(slot2_1, slot0)
			else
				table.insert(slot3_1, slot0)
			end
		end
	end)

	slot4 = function(slot0, slot1)
		return (slot0 == slot0_1.sortSkinId and 1 or 0) > (slot1 == slot0_1.sortSkinId and 1 or 0)
	end

	table.sort(slot2_1, slot4)
	table.sort(slot3_1, slot4)

	slot5 = function(slot0, slot1_2)
		local slot2_2
		if slot1_2 then
			slot2_2 = slot2_1

			if not slot2_2 then
				slot2_2 = slot3_1
			end
		end

		UIItemList.StaticAlign(slot0, slot0:GetChild(0), #slot2_2, function (slot0, slot1, slot2)
			local slot3_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3_3 = slot2_2[slot1 + 1]

			setActive(slot2:Find("Selected"), slot3_3 == slot0_1.selectedSkinId)
			setActive(slot2:Find("Lock"), not slot1_2)

			if not slot1_2 then
				setText(slot2:Find("Lock/Bar/Text"), slot0_1.skinDic[slot3_3]:GetUnlockText())
			end

			slot0_1.loader:GetSpriteQuiet(string.format("dorm3dselect/apartment_skin_%d", slot3_3), "", slot2:Find("Icon"))
			onButton(slot0_1, slot2, function ()
				slot0_1:OnclickSkin(slot3_3, slot1_2)
			end, SFX_PANEL)
		end)
	end

	slot5(slot0_1._tf:Find("BG/Scroll/Content/Unlock/List"), true)
	slot5(slot0_1._tf:Find("BG/Scroll/Content/Lock/List"), false)
	slot0_1:FlushSkinPartOptions()
	slot0_1:FlushBtns()
end

slot0.OnclickSkin = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0_1.contextData.ladyEnv
	slot4 = slot0_1.contextData.groupId
	slot0_1.selectedSkinId = slot1

	slot0_1:FlushBtns()
	slot0_1:FlushSkinPartOptions()

	if slot1 ~= slot3_1.skinId then
		if slot0_1.contextData.onSwitchSkin then
			slot0_1.contextData.onSwitchSkin(slot3_1, slot4, slot0_1.selectedSkinId)
		else
			slot3_1:SwitchCharacterSkin(slot4, slot0_1.selectedSkinId, function ()
				local slot0
				Dorm3dHxHelper.HideCharacterPart(slot3_1.lady, slot0_1.hiddenList)

				slot0 = slot0_1.skinDic[slot0_1.selectedSkinId]:GetSwitchAnim()

				if slot0 and slot0 ~= "" then
					slot3_1:PlaySingleAction(slot0)
				end
			end)
		end
	end

	slot0_1:FlushSkinList()
end

slot0.FlushBtns = function(slot0)
	local slot1, slot3, slot7
	slot1 = slot0.skinDic[slot0.selectedSkinId]
	slot2 = ApartmentProxy.CheckUnlockConfig(slot1:GetUnlock())

	setActive(slot0.btnChange, slot2)
	setActive(slot0.btnBuy, not slot2)

	if not slot2 then
		slot3 = slot1:GetShopId()

		if not slot3 then
			return
		end

		slot4 = CommonCommodity.New({
			id = slot3
		}, Goods.TYPE_SHOPSTREET)

		setText(slot0.priceText, "<icon name=" .. slot4:GetResIcon() .. " w=1.1 h=1.1/> " .. slot4:GetPrice())

		slot6 = slot1:GetUnlock()[1]
		slot7 = slot1:GetRemarks()

		if slot7 and slot7 ~= "" then
			setActive(slot0.line, false)
			setActive(slot0.desc, true)
			setText(slot0.desc, slot7)
		else
			setActive(slot0.line, true)
			setActive(slot0.desc, false)
		end
	else
		setActive(slot0.desc, false)

		if slot0:IsSameSkin() then
			setText(slot0.btnChange:Find("text"), i18n("dorm3d_skin_already"))
		else
			setText(slot0.btnChange:Find("text"), i18n("dorm3d_skin_confirm"))
		end
	end
end

slot0.FlushSkinPartOptions = function(slot0_1)
	local slot3, slot4, slot1_1
	slot1_1 = pg.dorm3d_resource[slot0_1.selectedSkinId].hidden_part
	slot3 = slot0_1.apartment
	slot0_1.hiddenList = Clone(slot3:GetHiddenParts(slot0_1.selectedSkinId))
	slot3 = slot0_1._tf
	slot4 = slot0_1._tf

	UIItemList.StaticAlign(slot3:Find("BG/parts"), slot4:Find("BG/parts/tpl"), #slot1_1, function (slot0, slot1, slot2_2)
		local slot4, slot3_2
		slot3_2 = slot1_1[slot1 + 1]

		if slot0 == UIItemList.EventInit then
			slot4 = slot0_1.loader

			slot4:GetSpriteQuiet("dorm3dskinpart/" .. slot3_2[2], "", slot2_2:Find("open"))

			slot4 = slot0_1.loader

			slot4:GetSpriteQuiet("dorm3dskinpart/" .. slot3_2[2] .. "_close", "", slot2_2:Find("close"))

			slot4 = table.contains(slot0_1.hiddenList, slot3_2[1])

			setActive(slot2_2:Find("open"), not slot4)
			setActive(slot2_2:Find("close"), slot4)
			onButton(slot0_1, slot2_2, function ()
				local slot0
				slot0 = table.contains(slot0_1.hiddenList, slot3_2[1])

				if slot0 then
					table.removebyvalue(slot0_1.hiddenList, slot3_2[1])
				else
					table.insert(slot0_1.hiddenList, slot3_2[1])
				end

				slot0 = not slot0

				setActive(slot2_2:Find("open"), not slot0)
				setActive(slot2_2:Find("close"), slot0)
				Dorm3dHxHelper.HideCharacterPart(slot0_1.contextData.ladyEnv.lady, slot0_1.hiddenList)
				slot0_1:FlushBtns()
			end, SFX_PANEL)
		end
	end)
end

slot0.IsSameSkin = function(slot0)
	if slot0.selectedSkinId ~= slot0.apartment:GetCurSkinId() then
		return false
	end

	slot2, slot3, slot4 = table.Diff(slot0.hiddenList, slot0.apartment:GetHiddenParts(slot0.selectedSkinId))

	return #slot3 == 0 and #slot4 == 0
end

slot0.ConfirmCurrentSkin = function(slot0)
	slot0:OnclickSkin(slot0.selectedSkinId, true)
end

slot0.CancelCurrentSkin = function(slot0)
	slot0:OnclickSkin(slot0.contextData.ladyEnv.skinId, true)
end

slot0.willExit = function(slot0_1)
	local slot2, slot1_1
	slot0_1.loader:Clear()

	if slot0_1.contextData.isPublicRoom then
		return
	end

	slot1_1 = slot0_1.apartment:GetCurSkinId()

	if slot0_1.contextData.ladyEnv.skinId ~= slot1_1 then
		slot2 = slot0_1.contextData.ladyEnv

		slot2:SwitchCharacterSkin(slot0_1.contextData.groupId, slot1_1, function ()
			Dorm3dHxHelper.HideCharacterPart(slot0_1.contextData.ladyEnv.lady, slot0_1.apartment:GetHiddenParts(slot1_1))
		end)
	else
		Dorm3dHxHelper.HideCharacterPart(slot0_1.contextData.ladyEnv.lady, slot0_1.apartment:GetHiddenParts(slot1_1))
	end
end

return slot0
