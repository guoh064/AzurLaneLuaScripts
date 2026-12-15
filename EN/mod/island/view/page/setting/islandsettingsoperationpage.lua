local slot0_0, slot1_0
slot0_0 = class("IslandSettingsOperationPage", import("view.base.BaseSubView"))
slot0_0.CLD_RED = Color.New(0.6, 0.05, 0.05, 0.5)
slot0_0.DEFAULT_GREY = Color.New(0.5, 0.5, 0.5, 0.5)

slot0_0.getUIName = function(slot0)
	return "IslandSettingsOperatePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.editPanel = slot0._tf:Find("editor")
	slot1 = findTF(slot0._tf, "editor/buttons")
	slot0.normalBtns = findTF(slot1, "normal")
	slot0.editBtns = findTF(slot1, "editing")
	slot0.saveBtn = findTF(slot0.editBtns, "save")
	slot0.cancelBtn = findTF(slot0.editBtns, "cancel")
	slot0.editBtn = findTF(slot0.normalBtns, "edit")
	slot0.revertBtn = findTF(slot0.normalBtns, "reset")
	slot0.interface = findTF(slot0._tf, "editor/editing_region")
	slot0.stick = findTF(slot0.interface, "move")
	slot0.opTFList = {}

	table.insert(slot0.opTFList, findTF(slot0.interface, "op_btn"))
	table.insert(slot0.opTFList, findTF(slot0.interface, "jump"))
	table.insert(slot0.opTFList, findTF(slot0.interface, "scope"))

	slot5 = slot0.interface
	slot6 = "seed"

	table.insert(slot0.opTFList, findTF(slot5, slot6))

	slot0.eventStick = slot0.stick:GetComponent("EventTriggerListener")
	slot0.eventStickList = {}

	for slot5, slot6 in ipairs(slot0.opTFList) do
		table.insert(slot0.eventStickList, slot6:GetComponent("EventTriggerListener"))
	end

	slot0.mask = findTF(slot0.interface, "mask")
	slot0.topArea = findTF(slot0.interface, "top")
	slot0.cg = slot0._tf:GetComponent(typeof(CanvasGroup))
	slot0.topLayerCg = slot0._parentTf.parent:Find("adapt"):GetComponent(typeof(CanvasGroup))

	setActive(slot0._tf, true)
	setText(slot0._tf:Find("editor/editing_region/mask/middle/Text"), i18n("settings_battle_tip"))
	setText(slot0._tf:Find("editor/buttons/normal/edit/Image"), i18n("settings_battle_Btn_edit"))
	setText(slot0._tf:Find("editor/buttons/normal/reset/Image"), i18n("settings_battle_Btn_reset"))
	setText(slot0._tf:Find("editor/title/title_name"), i18n("settings_battle_title"))
	setText(slot0._tf:Find("editor/buttons/editing/save/Image"), i18n("settings_battle_Btn_save"))
	setText(slot0._tf:Find("editor/buttons/editing/cancel/Image"), i18n("settings_battle_Btn_cancel"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.editBtn, function ()
		slot0_1:EditModeEnabled(true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.revertBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideNo = false,
			content = i18n("setting_interface_revert_check"),
			onYes = function ()
				slot0_1:RevertInterfaceSetting(true)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		local slot0
		if slot0_1._currentDrag then
			LuaHelper.triggerEndDrag(slot0_1._currentDrag)
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideNo = false,
			content = i18n("setting_interface_cancel_check"),
			onYes = function ()
				slot0_1:EditModeEnabled(false)
				slot0_1:RevertInterfaceSetting(false)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.saveBtn, function ()
		if slot0_1._currentDrag then
			LuaHelper.triggerEndDrag(slot0_1._currentDrag)
		end

		slot0_1:EditModeEnabled(false)
		slot0_1:SaveInterfaceSetting()
		pg.TipsMgr.GetInstance():ShowTips(i18n("setting_interface_save_success"))
	end, SFX_PANEL)
	slot0_1:InitInterfaceComponents()
end

slot0_0.InitInterfaceComponents = function(slot0)
	slot5 = slot0.eventStick
	slot6 = IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORX

	slot0:InitInterfaceComponent(slot0.stick, slot5, slot6, IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORY, IslandSettingsConst.ISLAND_JOY_STICK_DEFAULT_PREFERENCE)

	for slot5, slot6 in ipairs(slot0.opTFList) do
		slot0:InitInterfaceComponent(slot6, slot0.eventStickList[slot5], IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORX[slot5], IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORY[slot5], IslandSettingsConst.OPERATION_DEFAULT_PREFERENCE[slot5])
	end

	slot2 = slot0:GetScale()
	slot0.components = {
		slot0.topArea,
		slot0.stick
	}

	for slot6, slot7 in ipairs(slot0.opTFList) do
		table.insert(slot0.components, slot7)
	end

	for slot6 = 2, #slot0.components do
		setLocalScale(slot0.components[slot6], slot2)
	end

	slot0:EditModeEnabled(false)
end

slot0_0.GetScale = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = rtf(slot0.interface).rect.width
	slot2 = rtf(slot0.interface).rect.height
	slot3 = rtf(slot0._parentTf).rect.width
	slot4 = rtf(slot0._parentTf).rect.height
	slot5 = nil
	slot5 = slot1 / slot2 > slot3 / slot4 and slot2 / slot4 or slot1 / slot3

	return Vector3.New(slot5, slot5, 1)
end

slot0_0.InitInterfaceComponent = function(slot0_1, slot1_1, slot2_1, slot3, slot4, slot5)
	local slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1
	slot6_1 = rtf(slot0_1._parentTf).rect.width
	slot7_1 = rtf(slot0_1._parentTf).rect.height
	slot8_1 = slot6_1 * 0.5 + slot0_1.interface.localPosition.x + slot0_1.interface.parent.localPosition.x + slot0_1.interface.parent.parent.localPosition.x
	slot9_1 = slot7_1 * 0.5 + slot0_1.interface.localPosition.y + slot0_1.interface.parent.localPosition.y + slot0_1.interface.parent.parent.localPosition.y
	slot10_1, slot11_1, slot12_1, slot13_1 = nil

	slot2_1:AddBeginDragFunc(function (slot0, slot1)
		slot0_1._currentDrag = slot2_1
		slot12_1 = slot6_1 / UnityEngine.Screen.width
		slot13_1 = slot7_1 / UnityEngine.Screen.height
		slot10_1 = slot1_1.localPosition.x
		slot11_1 = slot1_1.localPosition.y
	end)
	slot2_1:AddDragFunc(function (slot0, slot1)
		slot1_1.localPosition = Vector3(slot1.position.x * slot12_1 - slot8_1, slot1.position.y * slot13_1 - slot9_1, 0)

		slot0_1:CheckInterfaceIntersect()
	end)
	slot2_1:AddDragEndFunc(function (slot0, slot1)
		slot0_1._currentDrag = nil

		if slot0_1:CheckInterfaceIntersect() then
			slot1_1.localPosition = Vector3(slot10_1, slot11_1, 0)
		end

		slot0_1:CheckInterfaceIntersect()
	end)
	slot0_1:SetInterfaceAnchor(slot1_1, slot3, slot4, slot5)
end

slot0_0.EditModeEnabled = function(slot0, slot1)
	setActive(slot0.normalBtns, not slot1)
	setActive(slot0.mask, not slot1)
	setActive(slot0.editBtns, slot1)

	for slot5, slot6 in ipairs(slot0.components) do
		setActive(findTF(slot6, "rect"), slot1)

		if slot5 > 1 then
			GetOrAddComponent(slot6, "EventTriggerListener").enabled = slot1
		end
	end

	Input.multiTouchEnabled = not slot1
	slot0.topLayerCg.blocksRaycasts = not slot1
end

slot0_0.SetInterfaceAnchor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot6, slot7 = nil

	if slot5 then
		slot6 = slot4.x
		slot7 = slot4.y
	else
		slot6 = PlayerPrefs.GetFloat(slot2, slot4.x)
		slot7 = PlayerPrefs.GetFloat(slot3, slot4.y)
	end

	slot1.anchoredPosition = Vector3(slot6, slot7, 0)
end

slot1_0 = function(slot0)
	slot1 = rtf(slot0)
	slot2 = slot1.rect
	slot3 = slot2.width * slot1.lossyScale.x
	slot4 = slot2.height * slot1.lossyScale.y
	slot5 = slot1.position

	return UnityEngine.Rect.New(slot5.x - slot3 / 2, slot5.y - slot4 / 2, slot3, slot4)
end

slot0_0.CheckInterfaceIntersect = function(slot0)
	local slot1, slot2, slot3, slot4, slot10, slot11
	slot1 = {}
	slot2 = false
	slot3 = {}
	slot4 = slot1_0(slot0.interface)

	for slot8, slot9 in ipairs(slot0.components) do
		slot3[slot9] = slot1_0(slot9:Find("rect"))
	end

	for slot8, slot9 in ipairs(slot0.components) do
		for slot13, slot14 in ipairs(slot0.components) do
			if slot9 ~= slot14 and slot3[slot9]:Overlaps(slot3[slot14]) then
				slot1[slot14] = true
			end
		end

		if slot8 > 1 then
			slot11 = Vector2.New(slot3[slot9].xMax, slot3[slot9].yMax)

			if not slot4:Contains(Vector2.New(slot3[slot9].xMin, slot3[slot9].yMin)) or not slot4:Contains(slot11) then
				slot1[slot9] = true
			end
		end
	end

	for slot8, slot9 in ipairs(slot0.components) do
		slot10 = findTF(slot9, "rect"):GetComponent(typeof(Image))

		if slot1[slot9] then
			slot10.color = slot0_0.CLD_RED
			slot2 = true
		else
			slot10.color = slot0_0.DEFAULT_GREY
		end
	end

	return slot2
end

slot0_0.RevertInterfaceSetting = function(slot0, slot1)
	slot6 = IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORX
	slot7 = IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORY

	slot0:SetInterfaceAnchor(slot0.stick, slot6, slot7, IslandSettingsConst.ISLAND_JOY_STICK_DEFAULT_PREFERENCE, slot1)

	for slot6, slot7 in ipairs(slot0.opTFList) do
		slot0:SetInterfaceAnchor(slot7, IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORX[slot6], IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORY[slot6], IslandSettingsConst.OPERATION_DEFAULT_PREFERENCE[slot6], slot1)
	end

	slot0:SaveInterfaceSetting()
end

slot0_0.SaveInterfaceSetting = function(slot0)
	slot4 = IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORX
	slot5 = IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORY

	slot0:OverrideInterfaceSetting(slot0.stick, slot4, slot5)

	for slot4, slot5 in ipairs(slot0.opTFList) do
		slot0:OverrideInterfaceSetting(slot5, IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORX[slot4], IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORY[slot4])
	end
end

slot0_0.OverrideInterfaceSetting = function(slot0, slot1, slot2, slot3)
	PlayerPrefs.SetFloat(slot2, slot1.anchoredPosition.x)
	PlayerPrefs.SetFloat(slot3, slot1.anchoredPosition.y)
end

slot0_0.OnDestroy = function(slot0)
	ClearEventTrigger(slot0.eventStick)

	for slot4, slot5 in ipairs(slot0.eventStickList) do
		ClearEventTrigger(slot5)
	end

	Input.multiTouchEnabled = true
end

slot0_0.Show = function(slot0)
	slot0.cg.blocksRaycasts = true
	slot0.cg.alpha = 1
end

slot0_0.Hide = function(slot0)
	slot0.cg.blocksRaycasts = false
	slot0.cg.alpha = 0
end

return slot0_0
