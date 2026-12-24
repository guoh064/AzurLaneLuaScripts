local slot0_0
slot0_0 = class("Dorm3dFurnitureSelectLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dFurnitureSelectUI"
end

slot0_0.init = function(slot0)
	slot0.zoneList = slot0._tf:Find("ZoneList")

	setActive(slot0.zoneList, false)

	slot1 = slot0._tf:Find("Right/Panel/Container/Furnitures")
	slot0.furnitureScroll = slot1:Find("Scroll/Content"):GetComponent("LScrollRect")
	slot0.furnitureEmpty = slot1:Find("Empty")
	slot0.lableTrans = slot0._tf:Find("Main/Label")

	setActive(slot0.lableTrans, false)

	slot2 = slot0.furnitureScroll.prefabItem.transform

	setText(slot2:Find("Unfit/Icon/Text"), i18n("dorm3d_furniture_unfit"))
	setText(slot2:Find("Lack/Icon/Text"), i18n("ryza_tip_control_buff_not_obtain"))
end

slot0_0.SetSceneRoot = function(slot0, slot1)
	slot0.scene = slot1
end

slot0_0.SetRoom = function(slot0, slot1)
	slot0.room = slot1:clone()
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot3_1, slot4_1
	slot0_1.allZones = slot0_1.room:GetFurnitureZones()
	slot0_1.globalZones = _.select(slot0_1.allZones, function (slot0)
		return slot0:IsGlobal()
	end)
	slot0_1.normalZones = _.select(slot0_1.allZones, function (slot0)
		return not slot0:IsGlobal()
	end)
	slot2 = slot0_1.normalZones
	slot0_1.zoneIndex = 1
	slot3_1 = slot0_1.scene:GetCurrentZoneNodeName()

	if slot3_1 then
		table.Ipairs(slot2, function (slot0, slot1)
			if slot1:GetWatchCameraName() == slot3_1 then
				slot0_1.zoneIndex = slot0
			end
		end)
	end

	onButton(slot0_1, slot0_1._tf:Find("Right/Panel/Container/Zone/ZoneContainer/Switch"), function ()
		setActive(slot0_1.zoneList, true)
	end, SFX_PANEL)
	setActive(slot0_1._tf:Find("Right/Panel/Container/Zone/ZoneContainer/Switch/New"), false)
	onButton(slot0_1, slot0_1.zoneList:Find("Mask"), function ()
		setActive(slot0_1.zoneList, false)
	end)
	onButton(slot0_1, slot0_1._tf:Find("Top/Back"), function ()
		slot0_1:onBackPressed()
	end)
	onButton(slot0_1, slot0_1._tf:Find("Right/Save"), function ()
		slot0_1:ShowReplaceWindow()
	end, SFX_PANEL)

	slot4_1 = function(slot0)
		slot0_1._tf:Find("Right/Popup"):GetComponent(typeof(Image)).raycastTarget = not slot0
		slot0_1._tf:Find("Right/Collapse"):GetComponent(typeof(Image)).raycastTarget = slot0

		if slot0 then
			quickPlayAnimation(slot0_1._tf, "anim_dorm3d_furniture_in")
		else
			quickPlayAnimation(slot0_1._tf, "anim_dorm3d_furniture_hide")
		end
	end

	slot0_1._tf:Find("Right/Popup"):GetComponent(typeof(Image)).raycastTarget = false
	slot0_1._tf:Find("Right/Collapse"):GetComponent(typeof(Image)).raycastTarget = true

	onButton(slot0_1, slot0_1._tf:Find("Right/Popup"), function ()
		slot4_1(true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Right/Collapse"), function ()
		slot4_1(false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Right/Auto"), function ()
		slot0_1:AutoReplaceFurniture()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.lableTrans, function ()
		slot0_1:CleanSlot()
	end, "ui-dorm_furniture_removal")

	slot0_1.furnitureItems = {}

	slot0_1.furnitureScroll.onUpdateItem = function(slot0, slot1)
		slot0 = slot0 + 1
		slot0_1.furnitureItems[slot0] = slot1

		slot0_1:UpdateViewFurnitureItem(slot0)
	end

	slot0_1.furnitureScroll.onReturnItem = function(slot0, slot1)
		if slot0_1.exited then
			return
		end

		slot0_1.furnitureItems[slot0 + 1] = nil
	end

	slot0_1.replaceFurnitures = {}

	slot0_1:UpdateDataZone()
	slot0_1:InitViewZoneList()
	slot0_1:InitViewTypeList()
	slot0_1.scene:EnterFurnitureWatchMode()
	slot0_1.scene:SwitchFurnitureZone(slot0_1.normalZones[slot0_1.zoneIndex])
	onNextTick(function ()
		slot0_1.furnitureScroll.enabled = true

		slot0_1:UpdateView()
	end)

	slot0_1.updateHandler = UpdateBeat:CreateListener(function ()
		xpcall(function ()
			slot0_1:Update()
		end, function (...)
			errorMsg(debug.traceback(...))
		end)
	end)

	UpdateBeat:AddListener(slot0_1.updateHandler)
end

slot0_0.Update = function(slot0)
	if slot0.labelSettings then
		setLocalPosition(slot0.lableTrans, slot0.scene:GetLocalPosition(slot0.scene:GetScreenPosition(slot0.scene:GetSlotByID(slot0.labelSettings.slotId).position), slot0.lableTrans.parent))
	end
end

slot0_0.UpdateDataZone = function(slot0)
	local slot1, slot4_1
	slot1 = slot0.normalZones[slot0.zoneIndex]
	slot4_1 = {}

	_.each(_.reduce({
		slot1,
		unpack(slot0.globalZones)
	}, {}, function (slot0, slot1)
		table.insertto(slot0, slot1:GetSlots())

		return slot0
	end), function (slot0)
		slot4_1[slot0:GetType()] = true
	end)

	slot4_1[Dorm3dFurniture.TYPE.SPECIAL] = nil
	slot0.activeFurnitureTypes = _.keys(slot4_1)

	if _.any(slot0:GetDisplayFurnitures(nil), function (slot0)
		return slot0.template:IsSpecial()
	end) then
		table.insert(slot0.activeFurnitureTypes, Dorm3dFurniture.TYPE.SPECIAL)
	end

	slot1:SortTypes(slot0.activeFurnitureTypes)

	slot0.furnitureType = slot0.activeFurnitureTypes[1]

	slot0:ResetSelectSetting()
	slot0:UpdateDataDisplayFurnitures()
	slot0:FilterDataFurnitures()
end

slot0_0.ResetSelectSetting = function(slot0)
	slot0.selectFurnitureId = nil
	slot0.selectSlotId = nil
end

slot0_0.GetDisplayFurnitures = function(slot0, slot1_1)
	local slot2, slot7, slot5_1, slot8_1, slot9_1
	slot2 = slot0.room
	slot5_1 = _.reduce({
		slot0.normalZones[slot0.zoneIndex],
		unpack(slot0.globalZones)
	}, {}, function (slot0, slot1)
		table.insertto(slot0, slot1:GetSlots())

		return slot0
	end)
	slot7 = slot2:GetFurnitures()
	slot8_1 = {}
	slot9_1 = {}

	_.each(slot2:GetFurnitureIDList(), function (slot0)
		local slot1_2
		slot1_2 = Dorm3dFurniture.New({
			configId = slot0
		})

		if slot1_1 and slot1_2:GetType() ~= slot1_1 then
			return
		end

		if not _.any(slot5_1, function (slot0)
			return slot0:CanUseFurniture(slot1_2)
		end) then
			return
		end

		table.insert(slot9_1, {
			useable = 0,
			count = 0,
			id = slot0,
			template = slot1_2
		})

		slot8_1[slot0] = #slot9_1
	end)
	_.each(slot7, function (slot0_2)
		local slot1, slot2
		if slot1_1 and slot0_2:GetType() ~= slot1_1 then
			return
		end

		if not _.any(slot5_1, function (slot0)
			return slot0:CanUseFurniture(slot0_2)
		end) then
			return
		end

		slot1 = slot0_2:GetConfigID()
		slot2 = slot9_1[slot8_1[slot1]]
		slot2.count = slot2.count + 1

		if slot0_2:GetSlotID() == 0 then
			slot2.useable = slot2.useable + 1
		end

		slot2.viewedFlag = Dorm3dFurniture.GetViewedFlag(slot1) ~= 0
	end)

	slot9_1 = _.filter(slot9_1, function (slot0)
		return slot0.count > 0 or slot0.template:InShopTime()
	end)

	return slot9_1
end

slot0_0.UpdateDataDisplayFurnitures = function(slot0)
	if slot0.furnitureType == Dorm3dFurniture.TYPE.SPECIAL then
		slot0.displayFurnitures = _.filter(slot0:GetDisplayFurnitures(nil), function (slot0)
			return slot0.template:IsSpecial()
		end)
	else
		slot0.displayFurnitures = slot0:GetDisplayFurnitures(slot0.furnitureType)
	end
end

slot0_0.FilterDataFurnitures = function(slot0)
	table.sort(slot0.displayFurnitures, CompareFuncs({
		function (slot0)
			return slot0.useable > 0 and 0 or 1
		end,
		function (slot0)
			return -slot0.template:GetRarity()
		end,
		function (slot0)
			return -slot0.template:GetTargetSlotID()
		end,
		function (slot0)
			return -slot0.id
		end
	}))
end

slot0_0.InitViewZoneList = function(slot0_1)
	local slot3, slot4, slot1_1
	slot1_1 = slot0_1.normalZones
	slot3 = slot0_1.zoneList
	slot4 = slot0_1.zoneList
	slot4 = slot4:Find("List")

	UIItemList.StaticAlign(slot3:Find("List"), slot4:GetChild(0), #slot1_1, function (slot0, slot1_2, slot2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1_2 = slot1_2 + 1
		slot3_2 = slot1_1[slot1_2]
		slot2.name = slot3_2:GetWatchCameraName()

		setText(slot2:Find("Name"), slot3_2:GetName())
		onButton(slot0_1, slot2, function ()
			slot0_1.zoneIndex = slot1_2

			slot0_1:UpdateDataZone()
			slot0_1.scene:SwitchFurnitureZone(slot3_2)
			slot0_1:InitViewTypeList()
			slot0_1:UpdateView()
			quickPlayAnimation(slot0_1._tf, "anim_dorm3d_furniture_change")
			setActive(slot0_1.zoneList, false)
		end, SFX_PANEL)
		setActive(slot2:Find("Line"), slot1_2 < #slot1_1)
		setActive(slot2:Find("New"), false)
	end)
end

slot0_0.InitViewTypeList = function(slot0_1)
	local slot2, slot3
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot3:Find("Right/Panel/Container/Types")

	UIItemList.StaticAlign(slot2:Find("Right/Panel/Container/Types"), slot3:GetChild(0), #slot0_1.activeFurnitureTypes, function (slot0, slot1, slot2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot0_1.activeFurnitureTypes[slot1 + 1]

		setText(slot2:Find("Name"), i18n(Dorm3dFurniture.TYPE2NAME[slot3_2]))
		onButton(slot0_1, slot2, function ()
			if slot0_1.furnitureType == slot3_2 then
				return
			end

			slot0_1.furnitureType = slot3_2

			slot0_1:ResetSelectSetting()
			slot0_1:UpdateDataDisplayFurnitures()
			slot0_1:FilterDataFurnitures()
			slot0_1:UpdateView()
			quickPlayAnimation(slot0_1._tf, "anim_dorm3d_furniture_change")
			setActive(slot0_1.zoneList, false)
		end, SFX_PANEL)
	end)
end

slot0_0.UpdateView = function(slot0_1)
	local slot1, slot8, slot9, slot11, slot12, slot2_1, slot3_1, slot5_1, slot6_1
	slot1 = slot0_1.normalZones
	slot2_1 = slot1[slot0_1.zoneIndex]

	setText(slot0_1._tf:Find("Right/Panel/Container/Zone/ZoneContainer/Name"), slot2_1:GetName())
	UIItemList.StaticAlign(slot0_1.zoneList:Find("List"), slot0_1.zoneList:Find("List"):GetChild(0), #slot1, function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot2:Find("Name"):GetComponent(typeof(Text)).color
		slot4 = slot0_1.zoneIndex == slot1 + 1 and Color.NewHex("39bfff")
		slot4 = slot4 or Color.white
		slot4.a = slot3.a

		setTextColor(slot2:Find("Name"), slot4)
		setActive(slot2:Find("New"), false)
	end)

	slot3_1 = slot0_1.room:GetFurnitures();

	(function ()
		local slot0_2
		slot0_2 = false

		table.Ipairs(slot0_1.normalZones, function (slot0, slot1)
			local slot2, slot3
			slot2 = false

			if slot1 ~= slot2_1 then
				slot2 = _.any(slot1:GetSlots(), function (slot0_4)
					return _.any(slot3_1, function (slot0)
						if not slot0_4:CanUseFurniture(slot0) then
							return
						end

						return Dorm3dFurniture.GetViewedFlag(slot0:GetConfigID()) == 0
					end)
				end)
			end

			setActive(slot0_1.zoneList:Find("List"):GetChild(slot0 - 1):Find("New"), slot2)

			slot3 = slot0_2
			slot0_2 = slot3 or slot2
		end)
		setActive(slot0_1._tf:Find("Right/Panel/Container/Zone/ZoneContainer/Switch/New"), slot0_2)
	end)()
	setActive(slot0_1._tf:Find("Right/Panel/Container/Types"), #slot0_1.activeFurnitureTypes > 1)
	UIItemList.StaticAlign(slot0_1._tf:Find("Right/Panel/Container/Types"), slot0_1._tf:Find("Right/Panel/Container/Types"):GetChild(0), #slot0_1.activeFurnitureTypes, function (slot0, slot1, slot2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot0_1.activeFurnitureTypes[slot1 + 1]

		setActive(slot2:Find("Selected"), slot0_1.furnitureType == slot3_2)
		setActive(slot2:Find("New"), _.any(slot2_1:GetSlots(), function (slot0_3)
			return _.any(slot3_1, function (slot0)
				if slot0:GetType() ~= slot3_2 then
					return
				end

				if not slot0_3:CanUseFurniture(slot0) then
					return
				end

				return Dorm3dFurniture.GetViewedFlag(slot0:GetConfigID()) == 0
			end)
		end))
	end)

	slot0_1.furnitureItems = {}

	slot0_1.furnitureScroll:SetTotalCount(#slot0_1.displayFurnitures)
	setActive(slot0_1.furnitureEmpty, #slot0_1.displayFurnitures == 0)

	if slot0_1.timerRefreshShop then
		slot0_1.timerRefreshShop:Stop()
	end

	slot0_1.timerRefreshShop = Timer.New(function ()
		table.Foreach(slot0_1.furnitureItems, function (slot0, slot1)
			slot0_1:UpdateViewFurnitureItem(slot0)
		end)
	end, 1, -1)
	slot5_1 = slot0_1.timerRefreshShop

	slot5_1:Start()

	slot5_1 = {}
	slot6_1 = slot0_1.furnitureType
	slot8 = _.select(_.reduce({
		slot2_1,
		unpack(slot0_1.globalZones)
	}, {}, function (slot0, slot1)
		table.insertto(slot0, slot1:GetSlots())

		return slot0
	end), function (slot0)
		return slot0:GetType() == slot6_1
	end)

	_.each(slot8, function (slot0)
		slot5_1[slot0:GetConfigID()] = 0
	end)

	slot9 = false

	if slot0_1.selectSlotId then
		local slot10_1
		slot10_1 = Dorm3dFurnitureSlot.New({
			configId = slot0_1.selectSlotId
		})
		slot11 = slot0_1.room
		slot12 = _.detect(slot11:GetFurnitures(), function (slot0)
			return slot0:GetSlotID() == slot10_1:GetConfigID()
		end)

		if slot12 and (slot10_1:GetType() == Dorm3dFurniture.TYPE.DECORATION or slot10_1:GetType() == Dorm3dFurniture.TYPE.SPECIAL or slot12:CanRemove()) then
			slot0_1:CleanSlot()
		end
	end

	if not slot9 then
		slot0_1.labelSettings = nil
	end

	setActive(slot0_1.lableTrans, slot9)
	slot0_1.scene:DisplayFurnitureSlots(_.map(slot8, function (slot0)
		return slot0:GetConfigID()
	end))
	slot0_1.scene:UpdateDisplaySlots(slot5_1)
	slot0_1.scene:RefreshSlots(slot0_1.room)
end

slot0_0.UpdateViewFurnitureItem = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot8, slot9, slot10, slot11, slot14, slot18, slot3_1, slot4_1, slot12_1
	slot2 = slot0_1.furnitureItems[slot1]
	slot3_1 = slot0_1.displayFurnitures[slot1]

	if not slot2 then
		return
	end

	slot4_1 = tf(slot2)
	slot4_1.name = slot3_1.id
	slot6 = slot4_1:Find("Item/Dorm3dIconTpl")

	updateCustomDrop(slot6, Drop.New({
		type = DROP_TYPE_DORM3D_FURNITURE,
		id = slot3_1.id,
		count = slot3_1.count
	}))
	setText(slot4_1:Find("Item/Name"), slot3_1.template:GetName())

	slot5 = i18n("dorm3d_furniture_count", slot3_1.useable .. "/" .. slot3_1.count)

	if slot3_1.useable < slot3_1.count then
		slot5 = i18n("dorm3d_furniture_used") .. slot5
	elseif slot3_1.count == 0 then
		slot5 = i18n("dorm3d_furniture_lack") .. slot5
	end

	setText(slot4_1:Find("Item/Count"), slot5)
	setActive(slot4_1:Find("Selected"), slot0_1.selectFurnitureId == slot3_1.id)
	setCanvasGroupAlpha(slot4_1:Find("Item"), 1)

	slot6 = slot3_1.template:IsValuable()
	slot8 = 0

	if slot3_1.template:IsSpecial() then
		slot8 = 2
	elseif slot6 then
		slot8 = 1
	end

	setActive(slot4_1:Find("Item/BG/Pro"), slot8 == 1)
	setActive(slot4_1:Find("Item/LabelPro"), slot8 == 1)
	setActive(slot4_1:Find("Item/BG/SP"), slot8 == 2)
	setActive(slot4_1:Find("Item/LabelSP"), slot8 == 2)
	setActive(slot4_1:Find("Item/Action"), false)

	slot9 = slot3_1.template:GetEndTime()
	slot10 = slot3_1.count == 0 and slot9 > 0 and pg.TimeMgr.GetInstance():GetServerTime() < slot9

	setActive(slot4_1:Find("TimeLimit"), slot10)

	if slot10 then
		setText(slot4_1:Find("TimeLimit/Text"), skinCommdityTimeStamp(slot9))
	end

	onButton(slot0_1, slot4_1:Find("Item/Tip"), function ()
		slot0_1:emit(Dorm3dFurnitureSelectMediator.SHOW_FURNITURE_ACESSES, {
			showGOBtn = true,
			title = i18n("courtyard_label_detail"),
			drop = {
				type = DROP_TYPE_DORM3D_FURNITURE,
				id = slot3_1.id,
				count = slot3_1.count
			},
			list = slot3_1.template:GetAcesses()
		})
	end, SFX_PANEL)

	slot11 = slot3_1.count > 0 and not slot3_1.viewedFlag

	setActive(slot4_1:Find("Item/New"), slot11)

	if slot11 then
		Dorm3dFurniture.SetViewedFlag(slot3_1.id)
	end

	onButton(slot0_1, slot4_1, function ()
		local slot0, slot1
		if slot3_1.count > 0 then
			setActive(slot4_1:Find("Item/New"), false)

			slot3_1.viewedFlag = true
		end

		slot0 = slot3_1.template:GetTargetSlotID()
		slot0_1.selectSlotId = nil

		if slot3_1.useable > 0 then
			slot0_1.room:ReplaceFurniture(slot0, slot3_1.id)
			table.insert(slot0_1.replaceFurnitures, {
				slotId = slot0,
				furnitureId = slot3_1.id
			})
			slot0_1:UpdateDataDisplayFurnitures()
			slot0_1:UpdateView()
			pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_furniture_placement")
		elseif slot3_1.useable < slot3_1.count then
			slot0_1.selectSlotId = slot0

			slot0_1:UpdateView()
		end

		slot1 = slot3_1.template:getConfig("camera")

		if slot1 and slot1 ~= "" then
			slot0_1.scene:SwitchFurnitureCamera(slot1)
		elseif slot0_1.normalZones[slot0_1.zoneIndex] then
			slot0_1.scene:SwitchFurnitureZone(slot0_1.normalZones[slot0_1.zoneIndex])
		end
	end)

	if slot3_1.count == 0 then
		slot12_1 = slot3_1.template:GetShopID()

		if not slot12_1 then
			slot12_1 = 0
		end
	end

	setActive(slot4_1:Find("GO"), slot12_1 ~= 0)

	if slot12_1 ~= 0 then
		local slot13_1, slot15_1, slot16_1, slot17_1
		slot13_1 = CommonCommodity.New({
			id = slot12_1
		}, Goods.TYPE_SHOPSTREET)
		slot14, slot15_1, slot16_1 = slot13_1:GetPrice()
		slot17_1 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot13_1:GetResType(),
			count = slot14
		})
		slot18 = ShopConst.GetShopConfig(slot12_1)

		onButton(slot0_1, slot4_1:Find("GO"), function ()
			local slot0
			slot0 = slot3_1.template:GetEndTime()

			slot0_1:emit(Dorm3dFurnitureSelectMediator.SHOW_SHOPPING_CONFIRM_WINDOW, {
				content = {
					icon = "<icon name=" .. slot13_1:GetResIcon() .. " w=1.1 h=1.1/>",
					off = slot15_1,
					cost = slot17_1.count,
					old = slot16_1,
					name = slot3_1.template:GetName()
				},
				tip = i18n("dorm3d_shop_gift_tip"),
				drop = slot3_1.template,
				endTime = slot0,
				onYes = function ()
					if not slot3_1.template:InShopTime() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_purchase_outtime"))

						return
					end

					slot0_1:emit(GAME.SHOPPING, {
						silentTip = true,
						count = 1,
						shopId = slot12_1
					})
				end
			})
		end, SFX_PANEL)
	end
end

slot0_0.CleanSlot = function(slot0)
	if not slot0.selectSlotId then
		return
	end

	slot1 = slot0.selectSlotId

	slot0.room:ReplaceFurniture(slot1, 0)
	table.insert(slot0.replaceFurnitures, {
		furnitureId = 0,
		slotId = slot1
	})
	slot0:ResetSelectSetting()
	slot0:UpdateDataDisplayFurnitures()
	slot0:UpdateView()
end

slot0_0.OnReplaceFurnitureDone = function(slot0)
	slot0.replaceFurnitures = {}

	existCall(slot0.replaceFurnitureCallback)

	slot0.replaceFurnitureCallback = nil
end

slot0_0.OnReplaceFurnitureError = function(slot0)
	slot0.replaceFurnitureCallback = nil
end

slot0_0.AutoReplaceFurniture = function(slot0_1)
	_.each(slot0_1.normalZones[slot0_1.zoneIndex]:GetSlots(), function (slot0_2)
		local slot1, slot2, slot4
		if slot0_2:GetType() == Dorm3dFurniture.TYPE.FLOOR or slot0_2:GetType() == Dorm3dFurniture.TYPE.WALLPAPER then
			return
		end

		slot1 = slot0_1.room:GetFurnitures()
		slot2 = _.detect(slot1, function (slot0)
			return slot0:GetSlotID() == slot0_2:GetConfigID()
		end)

		if slot2 and slot2:GetConfigID() ~= slot0_2:GetDefaultFurniture() then
			return
		end

		slot1 = table.shallowCopy(slot1)

		table.sort(slot1, CompareFuncs({
			function (slot0)
				return slot0:GetSlotID() == 0 and slot0_2:CanUseFurniture(slot0) and 0 or 1
			end,
			function (slot0)
				return -slot0:GetRarity()
			end,
			function (slot0)
				return -slot0:GetConfigID()
			end
		}))

		slot4 = slot1[1]

		if not slot4 or slot4:GetSlotID() ~= 0 or not slot0_2:CanUseFurniture(slot4) then
			return
		end

		slot0_1.room:ReplaceFurniture(slot0_2:GetConfigID(), slot4:GetConfigID())
		table.insert(slot0_1.replaceFurnitures, {
			slotId = slot0_2:GetConfigID(),
			furnitureId = slot4:GetConfigID()
		})
	end)
	slot0_1:ResetSelectSetting()
	slot0_1:UpdateDataDisplayFurnitures()
	slot0_1:UpdateView()
end

slot0_0.ShowReplaceWindow = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = slot0_1.replaceFurnitures

	if #slot3_1 == 0 then
		return existCall(slot1_1)
	end

	slot0_1:emit(Dorm3dFurnitureSelectMediator.SHOW_CONFIRM_WINDOW, {
		title = i18n("title_info"),
		content = i18n("dorm3d_furniture_sure_save"),
		onYes = function ()
			slot0_1:emit(GAME.APARTMENT_REPLACE_FURNITURE, {
				roomId = slot0_1.room:GetConfigID(),
				furnitures = slot3_1
			})

			slot0_1.replaceFurnitureCallback = slot1_1
		end,
		onNo = slot2
	})
end

slot0_0.onBackPressed = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:ShowReplaceWindow(slot0, slot0)
		end,
		function (slot0)
			local slot1
			GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).alpha = 0
			slot1 = slot0_1.scene

			slot1:ExitFurnitureWatchMode(function ()
				slot0_0.super.onBackPressed(slot0_1)
			end)
		end
	})
end

slot0_0.willExit = function(slot0)
	slot0.furnitureScroll.enabled = false

	if slot0.timerRefreshShop then
		slot0.timerRefreshShop:Stop()
	end

	UpdateBeat:RemoveListener(slot0.updateHandler)
end

return slot0_0
