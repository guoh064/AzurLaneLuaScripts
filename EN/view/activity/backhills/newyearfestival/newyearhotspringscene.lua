local slot0, slot1_0
slot0 = class("NewYearHotSpringScene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "NewYearHotSpringUI"
end

slot1_0 = 0.85

slot0.init = function(slot0_1)
	local slot3
	slot0_1.scrollRect = slot0_1._tf:Find("ScrollRect")
	slot0_1.scrollContent = slot0_1.scrollRect:GetComponent(typeof(ScrollRect)).content
	slot0_1.slotTFs = _.map(_.range(4, 13), function (slot0)
		return slot0_1.scrollRect:Find("Pool"):GetChild(slot0 - 1)
	end)
	slot0_1.slotOriginalPos = _.map(slot0_1.slotTFs, function (slot0)
		return slot0.anchoredPosition
	end)
	slot0_1.slotShipPos = Clone(slot0_1.slotOriginalPos)

	table.Foreach(slot0_1:GetRecordPos(), function (slot0, slot1)
		slot0_1.slotShipPos[slot0] = slot1
	end)

	slot3 = slot0_1.scrollRect
	slot0_1.poolItems = _.map(_.range(slot3:Find("Pool").childCount), function (slot0)
		return slot0_1.scrollRect:Find("Pool"):GetChild(slot0 - 1)
	end)

	Canvas.ForceUpdateCanvases()

	slot0_1.scrollBGs = _.map({
		{
			"1",
			0.5
		},
		{
			"2",
			0.6
		},
		{
			"3",
			slot1_0
		},
		{
			"Pool",
			slot1_0
		},
		{
			"4",
			1
		},
		{
			"5",
			1
		}
	}, function (slot0)
		local slot1
		slot1 = {
			slot0_1.scrollRect:Find(slot0[1]),
			slot0[2]
		}
		slot1[3] = slot1[1].anchoredPosition.x

		slot0_1:UpdateScrollContent(0, unpack(slot1))

		return slot1
	end)
	slot0_1.top = slot0_1._tf:Find("Top")

	pg.ViewUtils.SetSortingOrder(slot0_1._tf, -1001)

	slot0_1.spineRoles = {}
	slot0_1.washMaterial = Material.New(pg.ShaderMgr.GetInstance():GetShader("M02/Unlit_Colored_Semitransparent"))

	slot0_1.washMaterial:SetFloat("_Height", 0.5)
end

slot0.SetActivity = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.activity
	slot0_1.activity = slot1_1

	if not slot2 then
		return
	end

	table.Foreach(slot2:GetShipIds(), function (slot0, slot1)
		if slot1 > 0 and (slot1_1:GetShipIds()[slot0] or 0) == 0 then
			slot0_1.slotShipPos[slot0] = Clone(slot0_1.slotOriginalPos[slot0])
		end
	end)
end

slot0.didEnter = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1._tf:Find("Top/Back"), function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1._tf:Find("Top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.hotspring_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Manage"), function ()
		slot0_1:emit(NewYearHotSpringMediator.OPEN_INFO)
	end, SFX_PANEL)

	slot1_1 = string.split(i18n("hotspring_buff"), "|")

	assert(slot1_1)
	onButton(slot0_1, slot0_1._tf:Find("Top/Buff"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideIconBG = true,
			type = MSGBOX_TYPE_DROP_ITEM,
			iconPath = {
				"UI/NewYearHotSpringUI_atlas",
				"buff_hotspring"
			},
			name = slot1_1[1],
			content = slot1_1[2]
		})
	end, SFX_PANEL)
	onScroll(slot0_1, slot0_1.scrollRect, function (slot0)
		_.each(slot0_1.scrollBGs, function (slot0)
			slot0_1:UpdateScrollContent(slot0_1.scrollContent.anchoredPosition.x, unpack(slot0))
		end)
	end)
	slot0_1:InitSlots()
	slot0_1:UpdateView()

	slot0_1.timer = FrameTimer.New(function ()
		local slot0
		slot0 = _.map(_.range(slot0_1.scrollRect:Find("Pool").childCount), function (slot0)
			return slot0_1.scrollRect:Find("Pool"):GetChild(slot0 - 1)
		end)

		mergeSort(slot0, function (slot0, slot1)
			return slot1.anchoredPosition.y <= slot0.anchoredPosition.y
		end)
		table.Foreach(slot0, function (slot0, slot1)
			slot1:SetSiblingIndex(slot0 - 1)
		end)
	end, 1, -1)

	slot0_1.timer:Start()
	onNextTick(function ()
		local slot0, slot1, slot3
		slot0 = slot0_1.activity:GetSlotCount() + 1

		if slot0 <= #slot0_1.slotTFs then
			local slot6_2
			slot1 = slot0_1.scrollRect.rect.width
			slot3 = slot0_1.scrollRect:Find("Pool")
			slot6_2 = math.clamp((slot3.anchoredPosition.x + slot0_1.slotTFs[slot0].anchoredPosition.x + slot3.rect.width * 0.5 - slot1 * 0.5) / slot1_0, 0, slot0_1.scrollContent.rect.width - slot1)

			setAnchoredPosition(slot0_1.scrollContent, {
				x = slot6_2
			})
			_.each(slot0_1.scrollBGs, function (slot0)
				slot0_1:UpdateScrollContent(-slot6_2, unpack(slot0))
			end)
		end
	end)
	slot0_1:OverlayPanel(slot0_1.top)
end

slot0.UpdateScrollContent = function(slot0, slot1, slot2, slot3, slot4)
	setAnchoredPosition(slot2, {
		x = slot1 * slot3 + slot4
	})
end

slot0.InitSlots = function(slot0_1)
	slot0_1:CleanSpines()
	table.Foreach(slot0_1.slotTFs, function (slot0_2, slot1_2)
		local slot2_2, slot3_2, slot4_2, slot5_2
		onButton(slot0_1, slot1_2:Find("Usable"), function ()
			slot0_1:emit(NewYearHotSpringMediator.UNLOCK_SLOT, slot0_1.activity.id)
		end, SFX_PANEL)

		slot2_2 = function()
			local slot0
			slot0 = slot0_1.activity:GetShipIds()[slot0_2]
			slot0 = slot0 or 0

			slot0_1:emit(NewYearHotSpringMediator.OPEN_CHUANWU, slot0_2, slot0 > 0 and getProxy(BayProxy):RawGetShipById(slot0))
		end

		onButton(slot0_1, slot1_2:Find("Enter"), slot2_2, SFX_PANEL)
		onButton(slot0_1, slot1_2:Find("Ship/Click"), function ()
			if slot0_1._modelDrag then
				return
			end

			slot2_2()
		end, SFX_PANEL)

		slot3_2 = pg.UIMgr.GetInstance().uiCamera
		slot3_2 = slot3_2:GetComponent(typeof(Camera))
		slot4_2 = slot0_1.scrollRect
		slot4_2 = slot4_2:Find("Pool")
		slot5_2 = GetComponent(slot1_2:Find("Ship/Click"), "EventTriggerListener")

		slot5_2:AddBeginDragFunc(function ()
			local slot0
			if slot0_1._modelDrag then
				return
			end

			slot0_1._modelDrag = slot1_2
			slot0_1._currentDragDelegate = slot5_2
			slot0_1._lastDragBeginPosition = slot1_2.anchoredPosition

			setParent(slot1_2, slot0_1._tf)

			slot0 = slot0_1.spineRoles[slot0_2]

			slot0:RevertMaterial()
			slot0:SetAction("tuozhuai")
			setActive(slot1_2:Find("wenquan_bowen"), false)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_HOME_DRAG)
		end)
		slot5_2:AddDragFunc(function (slot0, slot1)
			if slot0_1._modelDrag ~= slot1_2 then
				return
			end

			slot1_2.anchoredPosition = LuaHelper.ScreenToLocal(slot0_1._tf, slot1.position, slot3_2)
		end)
		slot5_2:AddDragEndFunc(function (slot0, slot1)
			local slot3, slot4, slot5, slot6
			if slot0_1._modelDrag ~= slot1_2 then
				return
			end

			slot0_1._modelDrag = false
			slot0_1._forceDropCharacter = nil
			slot0_1._currentDragDelegate = nil
			slot3 = slot0_1.spineRoles[slot0_2]

			setParent(slot1_2, slot4_2, true)

			slot4 = function()
				if slot0_1._lastDragBeginPosition ~= nil then
					slot1_2.anchoredPosition = slot0_1._lastDragBeginPosition
				end
			end

			if slot0_1._forceDropCharacter then
				slot4()

				return
			end

			slot5 = slot4_2.rect
			slot5.center = slot5.center + Vector2.New(-slot5.size.x * 0.5)
			slot6 = slot1_2.anchoredPosition

			if not slot5:Contains(slot6) then
				slot6 = Vector2.Min(Vector2.Max(slot6, slot5.min), slot5.max)
				slot1_2.anchoredPosition = slot6
			end

			slot0_1.slotShipPos[slot0_2] = slot6

			slot0_1:SetSpineWash(slot3)
			setActive(slot1_2:Find("wenquan_bowen"), true)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_HOME_PUT)
		end)
	end)
end

slot0.UpdateView = function(slot0)
	slot0:UpdateSlots()
	setText(slot0.top:Find("Ticket/Text"), slot0.activity:GetCoins())
end

slot0.UpdateSlots = function(slot0_1)
	slot0_1:CleanSpines()
	table.Foreach(slot0_1.slotTFs, function (slot0, slot1)
		slot0_1:UpdateSlot(slot0, slot1)
	end)
end

slot0.RectContainsRect = function(slot0, slot1)
	return slot0:Contains(slot1.min) and slot0:Contains(slot1.max)
end

slot0.UpdateSlot = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot10, slot7_1
	slot3 = math.clamp(slot1 - slot0_1.activity:GetSlotCount(), 0, 2)

	setActive(slot2:Find("Lock"), slot3 == 2)
	setActive(slot2:Find("Usable"), slot3 == 1)

	slot4 = slot0_1.activity:GetShipIds()[slot1]
	slot4 = slot4 or 0
	slot5 = slot3 == 0
	slot6 = slot4 > 0 and getProxy(BayProxy):RawGetShipById(slot4)
	slot7_1 = slot2:Find("Ship")
	slot10 = slot2
	slot10 = slot5 and not slot6

	setActive(slot2.Find(slot10, "Enter"), slot10)
	setActive(slot7_1, slot5 and slot6 and true)
	setAnchoredPosition(slot2, (slot6 and slot0_1.slotShipPos or slot0_1.slotOriginalPos)[slot1])

	if slot6 then
		local slot9_1
		slot9_1 = SpineRole.New()

		slot9_1:SetData(slot6:getPrefab())
		slot0_1:LoadingOn()
		slot9_1:Load(function ()
			slot9_1:SetParent(slot7_1:Find("Model"))
			slot0_1:SetSpineWash(slot9_1)
			slot0_1:LoadingOff()
		end, true)

		slot0_1.spineRoles[slot1] = slot9_1
	end
end

slot0.SetSpineWash = function(slot0, slot1)
	slot1:SetAction("wash")
	slot1:ChangeMaterial(Object.Instantiate(slot0.washMaterial))
	slot1:GetSkeletonGraphic().material:SetFloat("_PositionY", slot1:GetRoleModel().transform.position.y + 1.5)
end

slot0.CleanSpines = function(slot0)
	slot0:ForceDropChar()
	table.Foreach(slot0.spineRoles, function (slot0, slot1)
		slot1:Dispose()
	end)

	slot0.spineRoles = {}
end

slot0.ForceDropChar = function(slot0)
	if slot0._currentDragDelegate then
		slot0._forceDropCharacter = true

		LuaHelper.triggerEndDrag(slot0._currentDragDelegate)
	end
end

slot0.GetRecordPos = function(slot0)
	local slot2, slot3
	slot2 = _.map(string.split(PlayerPrefs.GetString("hotspring_ship_pos", ""), ";"), function (slot0)
		return tonumber(slot0)
	end)
	slot3 = {}

	for slot7 = 1, #slot2, 2 do
		table.insert(slot3, Vector2.New(slot2[slot7], slot2[slot7 + 1]))
	end

	return slot3
end

slot0.RecordPos = function(slot0, slot1)
	if not slot1 then
		return
	end

	PlayerPrefs.SetString("hotspring_ship_pos", table.concat(_.reduce(slot1, {}, function (slot0, slot1)
		table.insert(slot0, slot1.x)
		table.insert(slot0, slot1.y)

		return slot0
	end), ";"))
end

slot0.LoadingOn = function(slot0)
	if slot0.animating then
		return
	end

	slot0.animating = true

	pg.UIMgr.GetInstance():LoadingOn(false)
end

slot0.LoadingOff = function(slot0)
	if not slot0.animating then
		return
	end

	pg.UIMgr.GetInstance():LoadingOff()

	slot0.animating = false
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.top, slot0._tf)
	Object.Destroy(slot0.washMaterial)
	slot0:RecordPos(slot0.slotShipPos)
	slot0:CleanSpines()
	slot0.timer:Stop()
	slot0:LoadingOff()
end

return slot0
